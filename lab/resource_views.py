# -*- coding: utf-8 -*-
"""实验室文件资源库：分类、版本、在线预览。"""
import csv
import mimetypes
import os
from io import StringIO

from django.conf import settings
from django.db.models import Count, Q
from django.http import HttpResponseForbidden
from django.shortcuts import get_object_or_404, redirect, render
from django.utils.html import escape
from django.views.decorators.http import require_http_methods

from job import models
from job.lab_views import _current_user, _is_lab_leader, _is_lab_member, _login_redirect

# 按资源类型限制扩展名（小写含点）
_EXT_BY_KIND = {
    models.LabResource.KIND_MATERIAL: {
        '.pdf', '.doc', '.docx', '.zip', '.png', '.jpg', '.jpeg', '.gif', '.webp',
        '.txt', '.md',
    },
    models.LabResource.KIND_PAPER: {'.pdf'},
    models.LabResource.KIND_CODE: {
        '.py', '.js', '.ts', '.jsx', '.tsx', '.java', '.cpp', '.cc', '.c', '.h', '.hpp',
        '.go', '.rs', '.sh', '.bat', '.md', '.txt', '.json', '.yml', '.yaml', '.html',
        '.css', '.sql', '.vue', '.xml',
    },
    models.LabResource.KIND_DATASET: {
        '.csv', '.tsv', '.json', '.txt', '.zip', '.xlsx', '.parquet',
    },
    # 杂项：允许共享资料 / 代码 / 数据集类扩展名的并集，便于不便归类的文件
    models.LabResource.KIND_OTHER: (
        {
            '.pdf', '.doc', '.docx', '.zip', '.png', '.jpg', '.jpeg', '.gif', '.webp',
            '.txt', '.md',
        }
        | {
            '.py', '.js', '.ts', '.jsx', '.tsx', '.java', '.cpp', '.cc', '.c', '.h', '.hpp',
            '.go', '.rs', '.sh', '.bat', '.json', '.yml', '.yaml', '.html',
            '.css', '.sql', '.vue', '.xml',
        }
        | {
            '.csv', '.tsv', '.json', '.txt', '.zip', '.xlsx', '.parquet',
        }
    ),
}

_PREVIEW_TEXT_EXT = _EXT_BY_KIND[models.LabResource.KIND_CODE] | {
    '.txt', '.md', '.json', '.yml', '.yaml', '.sql', '.css', '.html', '.xml',
}
_PREVIEW_IMAGE_EXT = {'.png', '.jpg', '.jpeg', '.gif', '.webp'}


def _resource_max_bytes():
    return getattr(settings, 'LAB_RESOURCE_MAX_MB', 80) * 1024 * 1024


def _preview_max_bytes():
    return getattr(settings, 'LAB_RESOURCE_PREVIEW_MAX_BYTES', 524288)


def _safe_ext(filename):
    base = os.path.basename(filename or '')
    return os.path.splitext(base)[1].lower()


def _tasks_for_lab(lab):
    return models.LabTask.objects.filter(lab=lab).order_by('-created_at')


@require_http_methods(['GET', 'POST'])
def library_list(request, lab_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('您不是该课题组成员或尚未通过审核')

    tasks = _tasks_for_lab(lab)
    max_b = _resource_max_bytes()

    if request.method == 'POST':
        title = (request.POST.get('title') or '').strip()
        kind = request.POST.get('kind') or models.LabResource.KIND_MATERIAL
        description = (request.POST.get('description') or '').strip()
        project_name = (request.POST.get('project_name') or '').strip()[:128]
        task_id = (request.POST.get('lab_task_id') or '').strip()
        change_note = (request.POST.get('change_note') or '').strip()[:500]
        f = request.FILES.get('file')

        if kind not in dict(models.LabResource.KIND_CHOICES):
            kind = models.LabResource.KIND_MATERIAL
        if not title:
            return _library_list_response(
                request, lab, user, tasks, error='请填写资源标题', open_new_panel=True,
            )
        if not f:
            return _library_list_response(
                request, lab, user, tasks, error='请选择要上传的文件', open_new_panel=True,
            )

        ext = _safe_ext(f.name)
        allowed = _EXT_BY_KIND.get(kind, _EXT_BY_KIND[models.LabResource.KIND_MATERIAL])
        if ext not in allowed:
            return _library_list_response(
                request, lab, user, tasks, error=f'当前类型不允许该扩展名：{ext}', open_new_panel=True,
            )

        if f.size > max_b:
            return _library_list_response(
                request, lab, user, tasks,
                error=f'文件超过 {getattr(settings, "LAB_RESOURCE_MAX_MB", 80)} MB 限制',
                open_new_panel=True,
            )

        lab_task = None
        if task_id:
            lab_task = models.LabTask.objects.filter(lab=lab, task_id=int(task_id)).first()
            if not lab_task:
                return HttpResponseForbidden('任务不属于本实验室')

        res = models.LabResource.objects.create(
            lab=lab,
            title=title,
            kind=kind,
            description=description,
            lab_task=lab_task,
            project_name=project_name,
            created_by=user,
        )
        models.LabResourceVersion.objects.create(
            resource=res,
            version_no=1,
            file=f,
            change_note=change_note,
            uploader=user,
        )
        return redirect('library_detail', lab_id=lab.lab_id, resource_id=res.resource_id)

    return _library_list_response(request, lab, user, tasks)


def _library_list_response(request, lab, user, tasks, error=None, open_new_panel=False):
    qs = models.LabResource.objects.filter(lab=lab).select_related(
        'created_by', 'lab_task',
    ).annotate(version_count=Count('versions'))

    kind = request.GET.get('kind')
    if kind in dict(models.LabResource.KIND_CHOICES):
        qs = qs.filter(kind=kind)

    tid = request.GET.get('task')
    if tid:
        try:
            qs = qs.filter(lab_task_id=int(tid))
        except ValueError:
            pass

    proj = (request.GET.get('project') or '').strip()
    if proj:
        qs = qs.filter(project_name__icontains=proj)

    q = (request.GET.get('q') or '').strip()
    if q:
        qs = qs.filter(Q(title__icontains=q) | Q(description__icontains=q))

    resources = qs.order_by('-created_at')
    project_tags = (
        models.LabResource.objects.filter(lab=lab)
        .exclude(project_name='')
        .values_list('project_name', flat=True)
        .distinct()[:40]
    )

    return render(request, 'lab/library_list.html', {
        'user': user,
        'lab': lab,
        'resources': resources,
        'tasks': tasks,
        'tasks_for_filter': tasks,
        'error': error,
        'open_new_panel': open_new_panel,
        'max_mb': getattr(settings, 'LAB_RESOURCE_MAX_MB', 80),
        'filter_kind': kind or '',
        'filter_task': tid or '',
        'filter_project': proj,
        'filter_q': q,
        'project_tags': project_tags,
        'is_leader': _is_lab_leader(user, lab),
        'kind_choices': models.LabResource.KIND_CHOICES,
    })


@require_http_methods(['GET', 'POST'])
def library_detail(request, lab_id, resource_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('您不是该课题组成员或尚未通过审核')

    res = get_object_or_404(models.LabResource, resource_id=resource_id, lab=lab)
    versions = list(res.versions.select_related('uploader').order_by('-version_no'))

    vid = request.GET.get('v')
    current = versions[0] if versions else None
    if vid:
        try:
            pick = next((v for v in versions if v.version_id == int(vid)), None)
            if pick:
                current = pick
        except ValueError:
            pass

    preview = None
    if current:
        preview = _build_preview_context(current)

    if request.method == 'POST':
        if request.POST.get('action') == 'new_version':
            f = request.FILES.get('file')
            note = (request.POST.get('change_note') or '').strip()[:500]
            if not f:
                return render(request, 'lab/library_detail.html', _detail_ctx(
                    lab, user, res, versions, current, preview,
                    error='请选择文件',
                ))
            ext = _safe_ext(f.name)
            allowed = _EXT_BY_KIND.get(res.kind, _EXT_BY_KIND[models.LabResource.KIND_MATERIAL])
            if ext not in allowed:
                return render(request, 'lab/library_detail.html', _detail_ctx(
                    lab, user, res, versions, current, preview,
                    error=f'该资源类型不允许扩展名 {ext}',
                ))
            if f.size > _resource_max_bytes():
                return render(request, 'lab/library_detail.html', _detail_ctx(
                    lab, user, res, versions, current, preview,
                    error=f'文件超过 {getattr(settings, "LAB_RESOURCE_MAX_MB", 80)} MB',
                ))
            next_no = (versions[0].version_no + 1) if versions else 1
            new_v = models.LabResourceVersion.objects.create(
                resource=res,
                version_no=next_no,
                file=f,
                change_note=note,
                uploader=user,
            )
            return redirect(f"{request.path}?v={new_v.version_id}")

        if request.POST.get('action') == 'delete_version':
            if not versions:
                return redirect('library_list', lab_id=lab.lab_id)
            try:
                del_id = int(request.POST.get('version_id'))
            except (TypeError, ValueError):
                return redirect(request.path)
            ver = get_object_or_404(models.LabResourceVersion, version_id=del_id, resource=res)
            if len(versions) <= 1:
                return render(request, 'lab/library_detail.html', _detail_ctx(
                    lab, user, res, versions, current, preview,
                    error='至少保留一个版本，请删除整条资源或使用「删除资源」',
                ))
            if ver.uploader_id != user.user_id and not _is_lab_leader(user, lab):
                return HttpResponseForbidden('仅上传者或导师可删除版本')
            ver.delete()
            return redirect('library_detail', lab_id=lab.lab_id, resource_id=res.resource_id)

        if request.POST.get('action') == 'delete_resource':
            if res.created_by_id != user.user_id and not _is_lab_leader(user, lab):
                return HttpResponseForbidden('仅创建人或导师可删除资源')
            res.delete()
            return redirect('library_list', lab_id=lab.lab_id)

    return render(request, 'lab/library_detail.html', _detail_ctx(
        lab, user, res, versions, current, preview,
    ))


def _detail_ctx(lab, user, res, versions, current, preview, error=None):
    from job.resource_ai_views import merge_ai_context
    ctx = {
        'user': user,
        'lab': lab,
        'resource': res,
        'versions': versions,
        'current_version': current,
        'preview': preview,
        'error': error,
        'max_mb': getattr(settings, 'LAB_RESOURCE_MAX_MB', 80),
        'is_leader': _is_lab_leader(user, lab),
    }
    return merge_ai_context(ctx, res, current)


def _build_preview_context(version):
    """返回模板用的预览类型与数据（不做原始字节输出）。"""
    path = getattr(version.file, 'path', None)
    name = version.file.name or ''
    ext = _safe_ext(name)
    url = version.file.url

    if ext == '.pdf':
        return {'mode': 'pdf', 'url': url}

    if ext in _PREVIEW_IMAGE_EXT:
        return {'mode': 'image', 'url': url}

    if ext in {'.csv', '.tsv'}:
        if path and os.path.isfile(path):
            try:
                delim = '\t' if ext == '.tsv' else ','
                with open(path, 'r', encoding='utf-8', errors='replace', newline='') as fh:
                    sample = fh.read(_preview_max_bytes())
                rows = []
                for i, row in enumerate(csv.reader(StringIO(sample), delimiter=delim)):
                    if i >= 80:
                        break
                    rows.append(row[:30])
                return {'mode': 'csv', 'rows': rows, 'truncated': len(sample) >= _preview_max_bytes()}
            except OSError:
                pass
        return {'mode': 'none', 'message': '无法读取该表格文件'}

    if ext in _PREVIEW_TEXT_EXT or ext in _EXT_BY_KIND[models.LabResource.KIND_CODE]:
        if path and os.path.isfile(path):
            try:
                with open(path, 'rb') as fh:
                    raw = fh.read(_preview_max_bytes())
                text = raw.decode('utf-8', errors='replace')
                if '\x00' in text[:200]:
                    return {'mode': 'none', 'message': '二进制内容，请下载后查看'}
                return {
                    'mode': 'code',
                    'text': text,
                    'truncated': len(raw) >= _preview_max_bytes(),
                }
            except OSError:
                pass
        return {'mode': 'none', 'message': '无法读取该文件'}

    mime, _ = mimetypes.guess_type(name)
    if mime and mime.startswith('text/'):
        if path and os.path.isfile(path):
            try:
                with open(path, 'rb') as fh:
                    raw = fh.read(_preview_max_bytes())
                text = raw.decode('utf-8', errors='replace')
                return {'mode': 'code', 'text': text, 'truncated': len(raw) >= _preview_max_bytes()}
            except OSError:
                pass

    return {'mode': 'none', 'message': '该格式暂不支持在线预览，请下载文件查看。'}


@require_http_methods(['GET'])
def library_preview_frame(request, lab_id, resource_id, version_id):
    """独立预览页，可供新窗口打开。"""
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('无权限')

    res = get_object_or_404(models.LabResource, resource_id=resource_id, lab=lab)
    ver = get_object_or_404(models.LabResourceVersion, version_id=version_id, resource=res)
    preview = _build_preview_context(ver)
    return render(request, 'lab/library_preview.html', {
        'lab': lab,
        'resource': res,
        'version': ver,
        'preview': preview,
    })

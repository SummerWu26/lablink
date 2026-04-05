# -*- coding: utf-8 -*-
"""站内通知、任务、日程、导出。"""
import csv
from datetime import datetime

from django.conf import settings
from django.contrib import messages
from django.http import HttpResponse, HttpResponseForbidden
from django.shortcuts import get_object_or_404, redirect, render
from django.urls import reverse
from django.utils import timezone
from django.views.decorators.http import require_http_methods

from job import models
from job.lab_views import _current_user, _is_lab_leader, _is_lab_member, _login_redirect


def _parse_datetime_local(s):
    """解析 datetime-local 字符串为 aware datetime。"""
    s = (s or '').strip()
    if not s:
        return None
    try:
        dt = datetime.fromisoformat(s)
    except ValueError:
        return None
    if timezone.is_naive(dt):
        dt = timezone.make_aware(dt, timezone.get_current_timezone())
    return dt


@require_http_methods(['GET', 'POST'])
def notification_list(request):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    if request.method == 'POST':
        models.Notification.objects.filter(user=user, is_read=False).update(is_read=True)
        return redirect(f"{reverse('notification_list')}?parent_reload=1")
    items = models.Notification.objects.filter(user=user)[:80]
    return render(request, 'notifications/list.html', {'user': user, 'items': items})


@require_http_methods(['GET'])
def notification_read_go(request, notification_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    n = get_object_or_404(
        models.Notification, notification_id=notification_id, user_id=user.user_id,
    )
    if not n.is_read:
        n.is_read = True
        n.save(update_fields=['is_read'])
    # 直接重定向到目标页（在 iframe 内打开）。不要在跳转前刷新父页，否则会重置 iframe 为默认「控制台」。
    if n.link_url:
        return redirect(n.link_url)
    return redirect(f"{reverse('notification_list')}?parent_reload=1")


def redirect_lab_files_to_library(request, lab_id):
    """旧「资料区」URL 已废弃，重定向到资源库（保留书签兼容）。"""
    return redirect('library_list', lab_id=lab_id)


@require_http_methods(['GET', 'POST'])
def lab_tasks(request, lab_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('您不是该课题组成员或尚未通过审核')

    members = models.LabMembership.objects.filter(
        lab=lab,
        status=models.LabMembership.STATUS_APPROVED,
    ).select_related('user')

    if request.method == 'POST':
        if not _is_lab_leader(user, lab):
            return HttpResponseForbidden('仅导师可布置任务')
        title = (request.POST.get('title') or '').strip()
        description = (request.POST.get('description') or '').strip()
        assignee_id = (request.POST.get('assignee_id') or '').strip()
        deadline = _parse_datetime_local(request.POST.get('deadline'))
        if not title or not assignee_id or not deadline:
            return render(request, 'lab/tasks.html', {
                'user': user, 'lab': lab, 'tasks': _lab_tasks_qs(lab),
                'members': members,
                'is_leader': True,
                'error': '请填写任务标题、负责人与截止时间',
            })
        if not models.LabMembership.objects.filter(
            lab=lab,
            user_id=assignee_id,
            status=models.LabMembership.STATUS_APPROVED,
        ).exists():
            return HttpResponseForbidden('负责人须为本组已通过成员')
        models.LabTask.objects.create(
            lab=lab,
            created_by=user,
            assignee_id=assignee_id,
            title=title,
            description=description,
            deadline=deadline,
            status=models.LabTask.STATUS_TODO,
        )
        return redirect('lab_tasks', lab_id=lab.lab_id)

    tasks = _lab_tasks_qs(lab)
    return render(request, 'lab/tasks.html', {
        'user': user,
        'lab': lab,
        'tasks': tasks,
        'members': members,
        'is_leader': _is_lab_leader(user, lab),
    })


def _lab_tasks_qs(lab):
    return models.LabTask.objects.filter(lab=lab).select_related(
        'created_by', 'assignee',
    ).prefetch_related('attachments').order_by('deadline')


@require_http_methods(['POST'])
def lab_task_action(request, lab_id, task_id):
    """负责人：接取（待办→进行中）、完成（进行中→已完成）"""
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('无权限')
    task = get_object_or_404(models.LabTask, task_id=task_id, lab=lab)
    if task.assignee_id != user.user_id:
        messages.error(request, '仅任务负责人可操作')
        return redirect('lab_tasks', lab_id=lab.lab_id)
    action = (request.POST.get('action') or '').strip()
    if action == 'claim':
        if task.status != models.LabTask.STATUS_TODO:
            messages.warning(request, '当前不是「待办」，无法接取')
        else:
            task.status = models.LabTask.STATUS_PROGRESS
            task.save(update_fields=['status', 'updated_at'])
            messages.success(request, '已接取，任务进入「进行中」')
    elif action == 'complete':
        if task.status != models.LabTask.STATUS_PROGRESS:
            messages.warning(request, '请先将任务接取为「进行中」后再完成')
        else:
            task.status = models.LabTask.STATUS_DONE
            task.save(update_fields=['status', 'updated_at'])
            messages.success(request, '任务已标记为「已完成」')
    else:
        messages.error(request, '无效操作')
    return redirect('lab_tasks', lab_id=lab.lab_id)


@require_http_methods(['POST'])
def lab_task_attachment_upload(request, lab_id, task_id):
    """负责人提交任务附件"""
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('无权限')
    task = get_object_or_404(models.LabTask, task_id=task_id, lab=lab)
    if task.assignee_id != user.user_id:
        messages.error(request, '仅任务负责人可提交附件')
        return redirect('lab_tasks', lab_id=lab.lab_id)
    f = request.FILES.get('file')
    if not f:
        messages.error(request, '请选择要上传的文件')
        return redirect('lab_tasks', lab_id=lab.lab_id)
    max_b = getattr(settings, 'LAB_FILE_MAX_MB', 10) * 1024 * 1024
    if f.size > max_b:
        messages.error(request, f'单文件不超过 {getattr(settings, "LAB_FILE_MAX_MB", 10)} MB')
        return redirect('lab_tasks', lab_id=lab.lab_id)
    note = (request.POST.get('note') or '').strip()[:500]
    models.LabTaskAttachment.objects.create(
        task=task,
        uploaded_by=user,
        file=f,
        note=note,
    )
    messages.success(request, '附件已提交')
    return redirect('lab_tasks', lab_id=lab.lab_id)


@require_http_methods(['GET', 'POST'])
def lab_meetings(request, lab_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('您不是该课题组成员或尚未通过审核')

    if request.method == 'POST':
        if not _is_lab_leader(user, lab):
            return HttpResponseForbidden('仅导师可维护组会日程')
        topic = (request.POST.get('topic') or '').strip()
        start_at = _parse_datetime_local(request.POST.get('start_at'))
        meeting_url = (request.POST.get('meeting_url') or '').strip()
        if not topic or not start_at:
            return render(request, 'lab/meetings.html', {
                'user': user, 'lab': lab,
                'meetings': _lab_meetings_qs(lab),
                'is_leader': True,
                'error': '请填写主题与时间',
            })
        models.LabMeeting.objects.create(
            lab=lab,
            topic=topic,
            start_at=start_at,
            meeting_url=meeting_url,
            created_by=user,
        )
        return redirect('lab_meetings', lab_id=lab.lab_id)

    return render(request, 'lab/meetings.html', {
        'user': user,
        'lab': lab,
        'meetings': _lab_meetings_qs(lab),
        'is_leader': _is_lab_leader(user, lab),
    })


def _lab_meetings_qs(lab):
    return models.LabMeeting.objects.filter(lab=lab).select_related('created_by').order_by('start_at')


@require_http_methods(['POST'])
def lab_meeting_delete(request, lab_id, meeting_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_leader(user, lab):
        return HttpResponseForbidden('仅导师可删除')
    m = get_object_or_404(models.LabMeeting, meeting_id=meeting_id, lab=lab)
    m.delete()
    return redirect('lab_meetings', lab_id=lab.lab_id)


@require_http_methods(['GET'])
def export_lab_members_csv(request, lab_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_leader(user, lab):
        return HttpResponseForbidden('仅导师可导出')

    rows = models.LabMembership.objects.filter(
        lab=lab,
        status=models.LabMembership.STATUS_APPROVED,
    ).select_related('user').order_by('role_in_lab', 'user_id')

    response = HttpResponse(content_type='text/csv; charset=utf-8')
    response['Content-Disposition'] = f'attachment; filename="lab_{lab_id}_members.csv"'
    response.write('\ufeff')
    w = csv.writer(response)
    w.writerow(['user_id', 'user_name', 'role_in_lab', 'status', 'created_at'])
    for m in rows:
        w.writerow([
            m.user_id,
            m.user.user_name or '',
            m.get_role_in_lab_display(),
            m.get_status_display(),
            m.created_at.strftime('%Y-%m-%d %H:%M:%S') if m.created_at else '',
        ])
    return response


@require_http_methods(['GET'])
def export_lab_applications_csv(request, lab_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_leader(user, lab):
        return HttpResponseForbidden('仅导师可导出')

    rows = models.LabMembership.objects.filter(
        lab=lab,
        role_in_lab=models.LabMembership.ROLE_STUDENT,
    ).select_related('user').order_by('-created_at')

    response = HttpResponse(content_type='text/csv; charset=utf-8')
    response['Content-Disposition'] = f'attachment; filename="lab_{lab_id}_applications.csv"'
    response.write('\ufeff')
    w = csv.writer(response)
    w.writerow([
        'membership_id', 'user_id', 'user_name', 'status',
        'application_message', 'reject_reason', 'created_at', 'updated_at',
    ])
    for m in rows:
        w.writerow([
            m.membership_id,
            m.user_id,
            m.user.user_name or '',
            m.get_status_display(),
            m.application_message.replace('\r\n', ' ').replace('\n', ' '),
            m.reject_reason.replace('\r\n', ' ').replace('\n', ' '),
            m.created_at.strftime('%Y-%m-%d %H:%M:%S') if m.created_at else '',
            m.updated_at.strftime('%Y-%m-%d %H:%M:%S') if m.updated_at else '',
        ])
    return response

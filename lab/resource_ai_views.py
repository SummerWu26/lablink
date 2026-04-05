# -*- coding: utf-8 -*-
"""资源库 AI：手动触发 DeepSeek 分析并落库。"""
from django.conf import settings
from django.contrib import messages
from django.http import HttpResponseForbidden
from django.shortcuts import get_object_or_404, redirect
from django.urls import reverse
from django.views.decorators.http import require_http_methods

from job import models
from job.lab_views import _current_user, _is_lab_member, _login_redirect
from job.resource_ai_service import (
    detail_ai_context,
    run_code_diff,
    run_material_summary,
    run_paper_diff,
)


def _save_failed(lab, resource, version, analysis_type, user, err_msg, base_version=None):
    models.LabResourceAIAnalysis.objects.create(
        lab=lab,
        resource=resource,
        version=version,
        base_version=base_version,
        analysis_type=analysis_type,
        status=models.LabResourceAIAnalysis.STATUS_FAILED,
        error_message=(err_msg or '')[:4000],
        triggered_by=user,
        model_name=getattr(settings, 'DEEPSEEK_MODEL', '') or 'deepseek-chat',
    )


def _save_success(lab, resource, version, analysis_type, user, text, usage, base_version=None):
    pt = usage.get('prompt_tokens') if usage else None
    ct = usage.get('completion_tokens') if usage else None
    if pt is not None:
        try:
            pt = int(pt)
        except (TypeError, ValueError):
            pt = None
    if ct is not None:
        try:
            ct = int(ct)
        except (TypeError, ValueError):
            ct = None
    models.LabResourceAIAnalysis.objects.create(
        lab=lab,
        resource=resource,
        version=version,
        base_version=base_version,
        analysis_type=analysis_type,
        status=models.LabResourceAIAnalysis.STATUS_DONE,
        result_text=text,
        triggered_by=user,
        model_name=getattr(settings, 'DEEPSEEK_MODEL', '') or 'deepseek-chat',
        prompt_tokens=pt,
        completion_tokens=ct,
    )


def _redirect_detail(lab, resource, version):
    url = reverse('library_detail', kwargs={'lab_id': lab.lab_id, 'resource_id': resource.resource_id})
    return redirect(f'{url}?v={version.version_id}')


@require_http_methods(['POST'])
def library_ai_material_summary(request, lab_id, resource_id, version_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('无权限')

    res = get_object_or_404(models.LabResource, resource_id=resource_id, lab=lab)
    ver = get_object_or_404(
        models.LabResourceVersion, version_id=version_id, resource=res,
    )

    if res.kind == models.LabResource.KIND_DATASET:
        messages.warning(request, '数据集不参与 AI 分析。')
        return _redirect_detail(lab, res, ver)

    if res.kind != models.LabResource.KIND_MATERIAL:
        messages.warning(request, '仅「共享资料」可使用资料总结。')
        return _redirect_detail(lab, res, ver)

    try:
        text, usage = run_material_summary(res, ver, user)
        _save_success(
            lab, res, ver,
            models.LabResourceAIAnalysis.TYPE_MATERIAL_SUMMARY,
            user, text, usage,
        )
        messages.success(request, 'AI 资料总结已生成并保存。')
    except ValueError as e:
        _save_failed(
            lab, res, ver,
            models.LabResourceAIAnalysis.TYPE_MATERIAL_SUMMARY,
            user, str(e),
        )
        messages.error(request, str(e))
    except Exception as e:
        _save_failed(
            lab, res, ver,
            models.LabResourceAIAnalysis.TYPE_MATERIAL_SUMMARY,
            user, str(e),
        )
        messages.error(request, f'AI 调用失败：{e}')

    return _redirect_detail(lab, res, ver)


@require_http_methods(['POST'])
def library_ai_paper_diff(request, lab_id, resource_id, version_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('无权限')

    res = get_object_or_404(models.LabResource, resource_id=resource_id, lab=lab)
    ver = get_object_or_404(
        models.LabResourceVersion, version_id=version_id, resource=res,
    )

    if res.kind == models.LabResource.KIND_DATASET:
        messages.warning(request, '数据集不参与 AI 分析。')
        return _redirect_detail(lab, res, ver)

    if res.kind != models.LabResource.KIND_PAPER:
        messages.warning(request, '仅「论文」可使用论文版本对比。')
        return _redirect_detail(lab, res, ver)

    try:
        text, usage, prev = run_paper_diff(res, ver, user)
        _save_success(
            lab, res, ver,
            models.LabResourceAIAnalysis.TYPE_PAPER_DIFF,
            user, text, usage, base_version=prev,
        )
        messages.success(request, 'AI 论文对比分析已保存。')
    except ValueError as e:
        _save_failed(
            lab, res, ver,
            models.LabResourceAIAnalysis.TYPE_PAPER_DIFF,
            user, str(e),
            base_version=None,
        )
        messages.error(request, str(e))
    except Exception as e:
        _save_failed(
            lab, res, ver,
            models.LabResourceAIAnalysis.TYPE_PAPER_DIFF,
            user, str(e),
        )
        messages.error(request, f'AI 调用失败：{e}')

    return _redirect_detail(lab, res, ver)


@require_http_methods(['POST'])
def library_ai_code_diff(request, lab_id, resource_id, version_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('无权限')

    res = get_object_or_404(models.LabResource, resource_id=resource_id, lab=lab)
    ver = get_object_or_404(
        models.LabResourceVersion, version_id=version_id, resource=res,
    )

    if res.kind == models.LabResource.KIND_DATASET:
        messages.warning(request, '数据集不参与 AI 分析。')
        return _redirect_detail(lab, res, ver)

    if res.kind != models.LabResource.KIND_CODE:
        messages.warning(request, '仅「代码」可使用代码版本对比。')
        return _redirect_detail(lab, res, ver)

    try:
        text, usage, prev = run_code_diff(res, ver, user)
        _save_success(
            lab, res, ver,
            models.LabResourceAIAnalysis.TYPE_CODE_DIFF,
            user, text, usage, base_version=prev,
        )
        messages.success(request, 'AI 代码对比分析已保存。')
    except ValueError as e:
        _save_failed(
            lab, res, ver,
            models.LabResourceAIAnalysis.TYPE_CODE_DIFF,
            user, str(e),
        )
        messages.error(request, str(e))
    except Exception as e:
        _save_failed(
            lab, res, ver,
            models.LabResourceAIAnalysis.TYPE_CODE_DIFF,
            user, str(e),
        )
        messages.error(request, f'AI 调用失败：{e}')

    return _redirect_detail(lab, res, ver)

# 供 resource_views 合并上下文
def merge_ai_context(ctx, resource, current_version):
    ctx.update(detail_ai_context(resource, current_version))
    return ctx

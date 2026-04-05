# -*- coding: utf-8 -*-
"""课题组：创建、入组申请、导师审核、留言板。"""
from django.db.models import Q
from django.shortcuts import render, redirect, get_object_or_404
from django.http import HttpResponseForbidden
from django.views.decorators.http import require_http_methods

from job import models
from job.notify_utils import push_notification


def _current_user(request):
    uid = request.session.get('user_id')
    if not uid:
        return None
    try:
        return models.UserList.objects.get(user_id=uid)
    except models.UserList.DoesNotExist:
        return None


def _login_redirect():
    return redirect('login')


def _is_lab_member(user, lab):
    """已通过审核的成员（含导师）。"""
    return models.LabMembership.objects.filter(
        lab=lab,
        user=user,
        status=models.LabMembership.STATUS_APPROVED,
    ).exists()


def _is_lab_leader(user, lab):
    return lab.leader_id == user.user_id


@require_http_methods(['GET', 'POST'])
def lab_create(request):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    if user.role != models.UserList.ROLE_MENTOR:
        return HttpResponseForbidden('仅导师可创建课题组')

    if request.method == 'POST':
        name = (request.POST.get('name') or '').strip()
        description = (request.POST.get('description') or '').strip()
        if not name:
            return render(request, 'lab/create.html', {'error': '请填写课题组名称', 'user': user})
        lab = models.Lab.objects.create(
            name=name,
            description=description,
            leader=user,
        )
        models.LabMembership.objects.create(
            lab=lab,
            user=user,
            role_in_lab=models.LabMembership.ROLE_MENTOR,
            status=models.LabMembership.STATUS_APPROVED,
            application_message='',
        )
        return redirect('lab_my')

    return render(request, 'lab/create.html', {'user': user})


@require_http_methods(['GET', 'POST'])
def lab_join(request):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    if user.role != models.UserList.ROLE_STUDENT:
        return HttpResponseForbidden('仅学生可申请加入课题组')

    if request.method == 'POST':
        lab_id = request.POST.get('lab_id')
        application_message = (request.POST.get('application_message') or '').strip()
        try:
            lab_id = int(lab_id)
        except (TypeError, ValueError):
            return render(request, 'lab/join.html', {'error': '课题组编号无效', 'user': user})
        lab = models.Lab.objects.filter(lab_id=lab_id).first()
        if not lab:
            return render(request, 'lab/join.html', {'error': '课题组不存在', 'user': user})

        m = models.LabMembership.objects.filter(lab=lab, user=user).first()
        if m:
            if m.status == models.LabMembership.STATUS_APPROVED:
                return render(request, 'lab/join.html', {'error': '您已是该课题组成员', 'user': user})
            if m.status == models.LabMembership.STATUS_PENDING:
                return render(request, 'lab/join.html', {'error': '申请已在审核中', 'user': user})
            if m.status == models.LabMembership.STATUS_REJECTED:
                m.status = models.LabMembership.STATUS_PENDING
                m.application_message = application_message
                m.reject_reason = ''
                m.role_in_lab = models.LabMembership.ROLE_STUDENT
                m.save()
                return render(request, 'lab/join.html', {'success': '已重新提交申请', 'user': user})
        else:
            models.LabMembership.objects.create(
                lab=lab,
                user=user,
                role_in_lab=models.LabMembership.ROLE_STUDENT,
                status=models.LabMembership.STATUS_PENDING,
                application_message=application_message,
            )
            return render(request, 'lab/join.html', {'success': '申请已提交', 'user': user})

    return render(request, 'lab/join.html', {'user': user})


@require_http_methods(['GET'])
def lab_my(request):
    user = _current_user(request)
    if not user:
        return _login_redirect()

    approved = models.LabMembership.objects.filter(
        user=user,
        status=models.LabMembership.STATUS_APPROVED,
    ).select_related('lab', 'lab__leader')

    return render(request, 'lab/my.html', {'user': user, 'memberships': approved})


@require_http_methods(['GET'])
def lab_review(request):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    if user.role != models.UserList.ROLE_MENTOR:
        return HttpResponseForbidden('仅导师可审核入组申请')

    labs = models.Lab.objects.filter(leader=user)
    lab_ids = list(labs.values_list('lab_id', flat=True))
    pending = models.LabMembership.objects.filter(
        lab_id__in=lab_ids,
        status=models.LabMembership.STATUS_PENDING,
        role_in_lab=models.LabMembership.ROLE_STUDENT,
    ).select_related('lab', 'user').order_by('created_at')

    return render(request, 'lab/review.html', {'user': user, 'pending_list': pending})


@require_http_methods(['POST'])
def lab_approve(request):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    if user.role != models.UserList.ROLE_MENTOR:
        return HttpResponseForbidden('无权限')

    try:
        mid = int(request.POST.get('membership_id'))
    except (TypeError, ValueError):
        return redirect('lab_review')

    m = get_object_or_404(models.LabMembership, membership_id=mid)
    if not _is_lab_leader(user, m.lab):
        return HttpResponseForbidden('无权限')
    if m.status == models.LabMembership.STATUS_PENDING:
        m.status = models.LabMembership.STATUS_APPROVED
        m.reject_reason = ''
        m.save()
        push_notification(
            m.user_id,
            models.Notification.KIND_JOIN_OK,
            f'已加入课题组「{m.lab.name}」',
            '您的入组申请已通过。',
            f'/lab/{m.lab.lab_id}/board/',
        )

    return redirect('lab_review')


@require_http_methods(['POST'])
def lab_reject(request):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    if user.role != models.UserList.ROLE_MENTOR:
        return HttpResponseForbidden('无权限')

    try:
        mid = int(request.POST.get('membership_id'))
    except (TypeError, ValueError):
        return redirect('lab_review')

    reason = (request.POST.get('reject_reason') or '').strip()
    m = get_object_or_404(models.LabMembership, membership_id=mid)
    if not _is_lab_leader(user, m.lab):
        return HttpResponseForbidden('无权限')
    if m.status == models.LabMembership.STATUS_PENDING:
        m.status = models.LabMembership.STATUS_REJECTED
        m.reject_reason = reason[:500]
        m.save()
        push_notification(
            m.user_id,
            models.Notification.KIND_JOIN_REJECT,
            f'入组申请未通过「{m.lab.name}」',
            (reason or '未填写原因')[:500],
            '/lab/join/',
        )

    return redirect('lab_review')


@require_http_methods(['GET'])
def board_list(request, lab_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('您不是该课题组成员或尚未通过审核')

    threads = models.BoardThread.objects.filter(lab=lab).select_related('author')
    q = (request.GET.get('q') or '').strip()
    if q:
        threads = threads.filter(Q(title__icontains=q) | Q(body__icontains=q))
    return render(request, 'board/list.html', {
        'user': user,
        'lab': lab,
        'threads': threads,
        'is_leader': _is_lab_leader(user, lab),
        'search_q': q,
    })


@require_http_methods(['GET', 'POST'])
def board_new(request, lab_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('您不是该课题组成员或尚未通过审核')

    if request.method == 'POST':
        title = (request.POST.get('title') or '').strip()
        body = (request.POST.get('body') or '').strip()
        if not body:
            return render(request, 'board/new.html', {
                'error': '请填写正文',
                'user': user,
                'lab': lab,
                'title': title,
            })
        models.BoardThread.objects.create(lab=lab, author=user, title=title, body=body)
        return redirect('board_list', lab_id=lab.lab_id)

    return render(request, 'board/new.html', {'user': user, 'lab': lab})


@require_http_methods(['GET', 'POST'])
def board_thread(request, lab_id, thread_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_member(user, lab):
        return HttpResponseForbidden('您不是该课题组成员或尚未通过审核')

    thread = get_object_or_404(models.BoardThread, thread_id=thread_id, lab=lab)

    if request.method == 'POST':
        body = (request.POST.get('body') or '').strip()
        if not body:
            pass
        else:
            models.BoardReply.objects.create(thread=thread, author=user, body=body)
            if thread.author_id != user.user_id:
                push_notification(
                    thread.author_id,
                    models.Notification.KIND_BOARD_REPLY,
                    f'帖子有新回复 · {lab.name}',
                    (body[:120] + '…') if len(body) > 120 else body,
                    f'/lab/{lab.lab_id}/board/{thread.thread_id}/',
                )
        return redirect('board_thread', lab_id=lab.lab_id, thread_id=thread.thread_id)

    replies = thread.replies.select_related('author').all()
    return render(request, 'board/thread.html', {
        'user': user,
        'lab': lab,
        'thread': thread,
        'replies': replies,
        'is_leader': _is_lab_leader(user, lab),
    })


@require_http_methods(['POST'])
def board_pin(request, lab_id, thread_id):
    user = _current_user(request)
    if not user:
        return _login_redirect()
    lab = get_object_or_404(models.Lab, lab_id=lab_id)
    if not _is_lab_leader(user, lab):
        return HttpResponseForbidden('仅导师可置顶')

    thread = get_object_or_404(models.BoardThread, thread_id=thread_id, lab=lab)
    thread.is_pinned = not thread.is_pinned
    thread.save(update_fields=['is_pinned'])
    if thread.is_pinned and thread.author_id != user.user_id:
        push_notification(
            thread.author_id,
            models.Notification.KIND_BOARD_PIN,
            f'您的帖子已被置顶 · {lab.name}',
            thread.title or '（无标题）',
            f'/lab/{lab.lab_id}/board/{thread.thread_id}/',
        )
    return redirect('board_thread', lab_id=lab.lab_id, thread_id=thread.thread_id)

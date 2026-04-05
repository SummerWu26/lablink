# -*- coding: utf-8 -*-
"""为 Lab 助手聚合当前登录用户可见的数据摘要（注入大模型上下文）。"""
from django.utils import timezone

from job import models


def _role_label(user):
    return dict(models.UserList.ROLE_CHOICES).get(user.role, user.role)


def build_user_context_for_ai(user, max_chars=14000):
    """
    生成纯文本摘要，供 system prompt 使用。
    仅包含该用户相关的任务、课题组、留言与通知，避免无关数据。
    """
    lines = []
    lines.append(f'【用户】{user.user_name or ""}（账号 {user.user_id}）')
    lines.append(f'【平台身份】{_role_label(user)}')

    memberships = (
        models.LabMembership.objects.filter(
            user=user,
            status=models.LabMembership.STATUS_APPROVED,
        )
        .select_related('lab', 'lab__leader')
        .order_by('lab__name')
    )
    lines.append('【已加入课题组】')
    if not memberships.exists():
        lines.append('（暂无已通过审核的课题组）')
    for m in memberships:
        leader = m.lab.leader.user_name if m.lab.leader_id else ''
        lines.append(
            f'- 课题组「{m.lab.name}」ID={m.lab.lab_id}；'
            f'组内角色：{m.get_role_in_lab_display()}；'
            f'导师：{leader}',
        )

    lab_ids = [m.lab_id for m in memberships]
    tasks = (
        models.LabTask.objects.filter(assignee=user)
        .select_related('lab', 'created_by')
        .order_by('deadline')[:25]
    )
    lines.append('【与我相关的任务（负责人为我）】')
    if not tasks.exists():
        lines.append('（暂无）')
    for t in tasks:
        desc = (t.description or '').replace('\n', ' ')[:400]
        lines.append(
            f'- {t.title} | 课题组：{t.lab.name} | 截止：{timezone.localtime(t.deadline).strftime("%Y-%m-%d %H:%M")} '
            f'| 状态：{t.get_status_display()} | 布置者：{t.created_by.user_name} '
            f'| 说明：{desc}',
        )

    if lab_ids:
        threads = (
            models.BoardThread.objects.filter(lab_id__in=lab_ids)
            .select_related('lab', 'author')
            .order_by('-created_at')[:18]
        )
        lines.append('【课题组留言板近期主帖（我所在组）】')
        for th in threads:
            body = (th.body or '').replace('\n', ' ')[:300]
            lines.append(
                f'- [{th.lab.name}] {th.title or "（无标题）"} | 作者：{th.author.user_name} '
                f'| {timezone.localtime(th.created_at).strftime("%Y-%m-%d")} | 摘要：{body}',
            )

        replies = (
            models.BoardReply.objects.filter(author=user)
            .select_related('thread', 'thread__lab')
            .order_by('-created_at')[:12]
        )
        lines.append('【我在留言板发表过的回复（节选）】')
        if not replies.exists():
            lines.append('（暂无）')
        for r in replies:
            b = (r.body or '').replace('\n', ' ')[:280]
            lines.append(
                f'- 帖《{r.thread.title or "无标题"}》({r.thread.lab.name})：{b}',
            )

    notes = (
        models.Notification.objects.filter(user=user)
        .order_by('-created_at')[:15]
    )
    lines.append('【近期站内通知摘要】')
    for n in notes:
        body = (n.body or '').replace('\n', ' ')[:200]
        lines.append(
            f'- [{n.get_kind_display()}] {n.title} | {timezone.localtime(n.created_at).strftime("%Y-%m-%d %H:%M")} | {body}',
        )

    text = '\n'.join(lines)
    if len(text) > max_chars:
        text = text[: max_chars - 20] + '\n…（摘要已截断）'
    return text

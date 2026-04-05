# -*- coding: utf-8 -*-
"""创建站内通知。"""
from job import models


def push_notification(user_id, kind, title, body='', link_url=''):
    if not user_id:
        return
    models.Notification.objects.create(
        user_id=user_id,
        kind=kind,
        title=title[:200],
        body=(body or '')[:1000],
        link_url=(link_url or '')[:500],
    )

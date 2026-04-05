# -*- coding: utf-8 -*-
"""LabLink 智能助手：浮窗对话 API。"""
import json

from django.http import JsonResponse
from django.shortcuts import get_object_or_404
from django.views.decorators.http import require_http_methods

from job.ai_assistant_context import build_user_context_for_ai
from job.ai_deepseek import chat_completion
from job import models


@require_http_methods(['POST'])
def lab_assistant_chat(request):
    """POST JSON: {"message": "...", "history": [{"role":"user"|"assistant","content":"..."}]}"""
    uid = request.session.get('user_id')
    if not uid:
        return JsonResponse({'error': '请先登录'}, status=401)

    user = get_object_or_404(models.UserList, user_id=uid)

    try:
        data = json.loads(request.body.decode('utf-8'))
    except (json.JSONDecodeError, UnicodeDecodeError):
        return JsonResponse({'error': '请求格式无效'}, status=400)

    message = (data.get('message') or '').strip()
    history = data.get('history')
    if not isinstance(history, list):
        history = []

    if not message:
        return JsonResponse({'error': '请输入内容'}, status=400)

    context_block = build_user_context_for_ai(user)
    system = (
        '你是 LabLink 课题组协作平台的智能助手，面向中文用户。\n'
        '下面「用户数据摘要」来自该用户在本站可见的真实数据，可能不完整。\n'
        '回答与课题组、任务、留言、通知相关的问题时，请优先依据摘要；若摘要中没有，请如实说明「当前摘要中未包含」，不要编造任务、帖子或对话。\n'
        '你也可以进行一般性学习与方法类对话（与摘要无关时不必强行引用摘要）。\n'
        '回答简洁有条理，使用 Markdown 小标题与列表会更清晰。\n\n'
        '【用户数据摘要】\n'
        f'{context_block}'
    )

    messages = [{'role': 'system', 'content': system}]
    for h in history[-12:]:
        role = h.get('role')
        content = (h.get('content') or '').strip()
        if not content or role not in ('user', 'assistant'):
            continue
        messages.append({'role': role, 'content': content[:12000]})
    messages.append({'role': 'user', 'content': message[:12000]})

    try:
        reply, usage = chat_completion(messages, temperature=0.35, timeout=120)
    except ValueError as e:
        return JsonResponse({'error': str(e)}, status=503)

    return JsonResponse({
        'reply': reply,
        'usage': usage,
    })

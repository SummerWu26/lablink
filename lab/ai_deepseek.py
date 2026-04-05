# -*- coding: utf-8 -*-
"""DeepSeek Chat API（OpenAI 兼容接口）。"""
import json
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

from django.conf import settings


def chat_completion(messages, temperature=0.3, timeout=120):
    """
    messages: [{"role":"system","content":"..."},{"role":"user","content":"..."}]
    返回 (content_str, usage_dict)
    """
    api_key = getattr(settings, 'DEEPSEEK_API_KEY', '') or ''
    if not api_key.strip():
        raise ValueError('未配置 DEEPSEEK_API_KEY，请在环境变量或 settings 中设置。')

    base = (getattr(settings, 'DEEPSEEK_API_BASE', None) or 'https://api.deepseek.com').rstrip('/')
    model = getattr(settings, 'DEEPSEEK_MODEL', None) or 'deepseek-chat'
    url = base + '/v1/chat/completions'
    body = json.dumps({
        'model': model,
        'messages': messages,
        'temperature': temperature,
    }).encode('utf-8')

    req = Request(url, data=body, method='POST')
    req.add_header('Content-Type', 'application/json')
    req.add_header('Authorization', f'Bearer {api_key}')

    try:
        with urlopen(req, timeout=timeout) as resp:
            raw = resp.read().decode('utf-8')
    except HTTPError as e:
        err_body = ''
        try:
            err_body = e.read().decode('utf-8', errors='replace')
        except Exception:
            pass
        raise ValueError(f'DeepSeek HTTP {e.code}: {err_body or e.reason}') from e
    except URLError as e:
        raise ValueError(f'网络错误: {e.reason}') from e

    data = json.loads(raw)
    choice = data.get('choices', [{}])[0]
    msg = choice.get('message') or {}
    content = (msg.get('content') or '').strip()
    usage = data.get('usage') or {}
    return content, usage

# -*- coding: utf-8 -*-
"""资源库：从文件抽取文本、生成 AI 提示词、执行分析。"""
import difflib
import os
from collections import defaultdict

from django.conf import settings

from job import models
from job.ai_deepseek import chat_completion


def _safe_ext(filename):
    base = os.path.basename(filename or '')
    return os.path.splitext(base)[1].lower()


def _resource_max_bytes():
    return getattr(settings, 'LAB_RESOURCE_MAX_MB', 80) * 1024 * 1024


# 与 resource_views 中代码类扩展名一致，用于判断是否按文本读取
_CODE_TEXT_EXTS = {
    '.py', '.js', '.ts', '.jsx', '.tsx', '.java', '.cpp', '.cc', '.c', '.h', '.hpp',
    '.go', '.rs', '.sh', '.bat', '.md', '.txt', '.json', '.yml', '.yaml', '.html',
    '.css', '.sql', '.vue', '.xml',
}


def _max_ai_chars():
    return int(getattr(settings, 'AI_RESOURCE_MAX_CHARS', 80000))


def extract_text_from_version(version):
    """
    从版本文件抽取纯文本。支持：PDF（pdfplumber）、.txt/.md（UTF-8）、代码类按扩展名读文本。
    返回 (text, note) note 为截断说明。
    """
    path = getattr(version.file, 'path', None)
    if not path or not os.path.isfile(path):
        raise ValueError('文件不可用（可能仅远程存储或未落盘）。')

    ext = _safe_ext(version.file.name)
    res = version.resource
    limit = min(_max_ai_chars(), _resource_max_bytes())

    if ext == '.pdf':
        try:
            import pdfplumber
        except ImportError as e:
            raise ValueError('未安装 pdfplumber，请 pip install pdfplumber') from e
        parts = []
        with pdfplumber.open(path) as pdf:
            for i, page in enumerate(pdf.pages):
                if i >= 80:
                    parts.append('\n...（页数过多，仅抽取前 80 页）')
                    break
                t = page.extract_text() or ''
                parts.append(t)
        text = '\n'.join(parts)
    elif ext in ('.txt', '.md', '.markdown', '.csv', '.tsv', '.json', '.yml', '.yaml'):
        with open(path, 'rb') as fh:
            raw = fh.read(limit)
        text = raw.decode('utf-8', errors='replace')
    elif ext in _CODE_TEXT_EXTS or ext in (
        '.html', '.css', '.sql', '.xml', '.vue',
    ):
        with open(path, 'rb') as fh:
            raw = fh.read(limit)
        text = raw.decode('utf-8', errors='replace')
    else:
        raise ValueError(
            f'当前文件类型 {ext or "未知"} 暂不支持 AI 分析，请使用 PDF 或纯文本类代码文件。',
        )

    note = ''
    if len(text) > _max_ai_chars():
        text = text[:_max_ai_chars()]
        note = f'（正文已截断至约 {_max_ai_chars()} 字符）'
    return text, note


def run_material_summary(resource, version, triggered_by):
    if resource.kind != models.LabResource.KIND_MATERIAL:
        raise ValueError('仅「共享资料」可使用资料总结。')

    text, trunc_note = extract_text_from_version(version)
    system = (
        '你是学术与资料整理助手。请根据用户提供的资料正文，用中文 Markdown 输出：'
        '1）内容摘要（分点）；2）关键词；3）可能用途或适用场景。'
        '若正文不完整请说明。'
    )
    user = f'资料标题：{resource.title}\n版本：v{version.version_no}{trunc_note}\n\n---\n{text}'
    content, usage = chat_completion(
        [{'role': 'system', 'content': system}, {'role': 'user', 'content': user}],
    )
    return content, usage


def _previous_version(resource, version):
    return resource.versions.filter(version_no=version.version_no - 1).first()


def run_paper_diff(resource, version, triggered_by):
    if resource.kind != models.LabResource.KIND_PAPER:
        raise ValueError('仅「论文」可使用版本对比。')
    if version.version_no < 2:
        raise ValueError('从 v2 起可与上一版对比：当前为 v1，无上一版。')

    prev = _previous_version(resource, version)
    if not prev:
        raise ValueError('找不到上一版本文件。')

    old_text, n1 = extract_text_from_version(prev)
    new_text, n2 = extract_text_from_version(version)
    diff = '\n'.join(
        difflib.unified_diff(
            old_text.splitlines(),
            new_text.splitlines(),
            fromfile=f'v{prev.version_no}',
            tofile=f'v{version.version_no}',
            lineterm='',
            n=3,
        ),
    )
    cap = min(60000, _max_ai_chars())
    if len(diff) > cap:
        diff = diff[:cap] + '\n...（diff 已截断）'

    system = (
        '你是学术写作助手。用户给出论文两版本的 unified diff（文本层）。'
        '请用中文 Markdown 说明：1）主要变更；2）结构或论证上的改进；3）仍建议改进之处；4）若 diff 不足以判断请说明。'
    )
    user = f'论文标题：{resource.title}\n{n1}{n2}\n\n--- DIFF ---\n{diff}'
    content, usage = chat_completion(
        [{'role': 'system', 'content': system}, {'role': 'user', 'content': user}],
    )
    return content, usage, prev


def run_code_diff(resource, version, triggered_by):
    if resource.kind != models.LabResource.KIND_CODE:
        raise ValueError('仅「代码」可使用版本对比。')
    if version.version_no < 2:
        raise ValueError('从 v2 起可与上一版对比：当前为 v1，无上一版。')

    prev = _previous_version(resource, version)
    if not prev:
        raise ValueError('找不到上一版本文件。')

    old_text, n1 = extract_text_from_version(prev)
    new_text, n2 = extract_text_from_version(version)
    diff = '\n'.join(
        difflib.unified_diff(
            old_text.splitlines(),
            new_text.splitlines(),
            fromfile=f'v{prev.version_no}',
            tofile=f'v{version.version_no}',
            lineterm='',
            n=3,
        ),
    )
    cap = min(60000, _max_ai_chars())
    if len(diff) > cap:
        diff = diff[:cap] + '\n...（diff 已截断）'

    system = (
        '你是资深软件工程师。用户给出代码两版本的 unified diff。'
        '请用中文 Markdown 说明：1）功能与行为变化；2）潜在 bug 或风险；3）可读性与结构改进建议；4）测试建议（若有）。'
    )
    user = f'资源标题：{resource.title}\n{n1}{n2}\n\n--- DIFF ---\n{diff}'
    content, usage = chat_completion(
        [{'role': 'system', 'content': system}, {'role': 'user', 'content': user}],
    )
    return content, usage, prev


def detail_ai_context(resource, current_version):
    qs = models.LabResourceAIAnalysis.objects.filter(resource=resource).select_related(
        'version', 'base_version', 'triggered_by',
    ).order_by('-created_at')
    by_vid = defaultdict(list)
    for a in qs:
        by_vid[a.version_id].append(a)
    cur_list = []
    if current_version:
        cur_list = by_vid.get(current_version.version_id, [])
    return {
        'ai_by_version': dict(by_vid),
        'ai_current_list': cur_list,
    }

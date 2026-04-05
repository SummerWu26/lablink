"""课题组协作平台数据模型。"""
from django.db import models


class UserList(models.Model):
    ROLE_STUDENT = 'student'
    ROLE_MENTOR = 'mentor'
    ROLE_CHOICES = (
        (ROLE_STUDENT, '学生'),
        (ROLE_MENTOR, '导师'),
    )

    user_id = models.CharField('用户ID', primary_key=True, max_length=11)
    user_name = models.CharField('用户名', max_length=255, blank=True, null=True)
    pass_word = models.CharField('密码', max_length=255, blank=True, null=True)
    avatar = models.ImageField(
        '头像', upload_to='user_avatars/%Y/%m/', blank=True, null=True,
    )
    phone = models.CharField('电话', max_length=32, blank=True, default='')
    email = models.EmailField('邮箱', blank=True, default='')
    role = models.CharField(
        '角色', max_length=20, choices=ROLE_CHOICES, default=ROLE_STUDENT,
        help_text='注册时选择导师或学生',
    )

    class Meta:
        managed = True
        db_table = 'user_list'
        verbose_name = '前台用户'
        verbose_name_plural = '前台用户'


class Lab(models.Model):
    """课题组"""
    lab_id = models.AutoField('课题组ID', primary_key=True)
    name = models.CharField('名称', max_length=255)
    description = models.TextField('简介', blank=True, default='')
    leader = models.ForeignKey(
        UserList,
        on_delete=models.PROTECT,
        related_name='led_labs',
        verbose_name='负责人',
    )
    created_at = models.DateTimeField('创建时间', auto_now_add=True)

    class Meta:
        managed = True
        db_table = 'lab'
        verbose_name = '课题组'
        verbose_name_plural = '课题组'

    def __str__(self):
        return self.name


class LabMembership(models.Model):
    """课题组成员 / 入组申请"""
    STATUS_PENDING = 'pending'
    STATUS_APPROVED = 'approved'
    STATUS_REJECTED = 'rejected'
    STATUS_CHOICES = (
        (STATUS_PENDING, '待审核'),
        (STATUS_APPROVED, '已通过'),
        (STATUS_REJECTED, '已拒绝'),
    )

    ROLE_MENTOR = 'mentor'
    ROLE_STUDENT = 'student'
    ROLE_IN_LAB_CHOICES = (
        (ROLE_MENTOR, '导师'),
        (ROLE_STUDENT, '学生'),
    )

    membership_id = models.AutoField(primary_key=True)
    lab = models.ForeignKey(Lab, on_delete=models.CASCADE, related_name='memberships')
    user = models.ForeignKey(UserList, on_delete=models.CASCADE, related_name='lab_memberships')
    role_in_lab = models.CharField(max_length=20, choices=ROLE_IN_LAB_CHOICES, default=ROLE_STUDENT)
    status = models.CharField(max_length=20, choices=STATUS_CHOICES, default=STATUS_PENDING)
    application_message = models.TextField('申请说明', blank=True, default='')
    reject_reason = models.CharField('拒绝原因', max_length=500, blank=True, default='')
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        managed = True
        db_table = 'lab_membership'
        verbose_name = '课题组成员'
        verbose_name_plural = '课题组成员'
        unique_together = (('lab', 'user'),)

    def __str__(self):
        return f'{self.membership_id}:{self.user_id}:{self.status}'


class BoardThread(models.Model):
    """课题组留言板主帖"""
    thread_id = models.AutoField(primary_key=True)
    lab = models.ForeignKey(Lab, on_delete=models.CASCADE, related_name='board_threads')
    author = models.ForeignKey(UserList, on_delete=models.CASCADE, related_name='board_threads')
    title = models.CharField('标题', max_length=255, blank=True, default='')
    body = models.TextField('正文')
    is_pinned = models.BooleanField('置顶', default=False)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        managed = True
        db_table = 'board_thread'
        verbose_name = '留言板主帖'
        verbose_name_plural = '留言板主帖'
        ordering = ['-is_pinned', '-created_at']


class BoardReply(models.Model):
    """留言板回复"""
    reply_id = models.AutoField(primary_key=True)
    thread = models.ForeignKey(BoardThread, on_delete=models.CASCADE, related_name='replies')
    author = models.ForeignKey(UserList, on_delete=models.CASCADE, related_name='board_replies')
    body = models.TextField('内容')
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        managed = True
        db_table = 'board_reply'
        verbose_name = '留言回复'
        verbose_name_plural = '留言回复'
        ordering = ['created_at']


class Notification(models.Model):
    """站内通知"""
    KIND_JOIN_OK = 'join_approved'
    KIND_JOIN_REJECT = 'join_rejected'
    KIND_BOARD_REPLY = 'board_reply'
    KIND_BOARD_PIN = 'board_pinned'
    KIND_CHOICES = (
        (KIND_JOIN_OK, '入组通过'),
        (KIND_JOIN_REJECT, '入组拒绝'),
        (KIND_BOARD_REPLY, '留言回复'),
        (KIND_BOARD_PIN, '帖子置顶'),
    )

    notification_id = models.AutoField(primary_key=True)
    user = models.ForeignKey(
        UserList, on_delete=models.CASCADE, related_name='notifications',
        db_constraint=False,
    )
    kind = models.CharField(max_length=32, choices=KIND_CHOICES)
    title = models.CharField(max_length=200)
    body = models.TextField(blank=True, default='')
    link_url = models.CharField(max_length=500, blank=True, default='')
    is_read = models.BooleanField(default=False)
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        managed = True
        db_table = 'notification'
        ordering = ['-created_at']
        verbose_name = '站内通知'
        verbose_name_plural = '站内通知'


class LabFile(models.Model):
    """课题组文件与链接"""
    CAT_RULE = 'rule'
    CAT_TEMPLATE = 'template'
    CAT_MINUTES = 'minutes'
    CAT_OTHER = 'other'
    CAT_CHOICES = (
        (CAT_RULE, '组规制度'),
        (CAT_TEMPLATE, '论文模板'),
        (CAT_MINUTES, '会议纪要'),
        (CAT_OTHER, '其他'),
    )

    file_id = models.AutoField(primary_key=True)
    lab = models.ForeignKey(Lab, on_delete=models.CASCADE, related_name='lab_files')
    uploader = models.ForeignKey(
        UserList, on_delete=models.CASCADE, related_name='uploaded_lab_files',
        db_constraint=False,
    )
    title = models.CharField(max_length=255)
    category = models.CharField(max_length=32, choices=CAT_CHOICES, default=CAT_OTHER)
    file = models.FileField(upload_to='lab_files/%Y/%m/', blank=True, null=True)
    external_url = models.URLField(blank=True, default='')
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        managed = True
        db_table = 'lab_file'
        verbose_name = '课题组资料'
        verbose_name_plural = '课题组资料'


class LabTask(models.Model):
    """课题组任务"""
    STATUS_TODO = 'todo'
    STATUS_PROGRESS = 'in_progress'
    STATUS_DONE = 'submitted'  # 库内仍用 submitted，展示为「已完成」
    STATUS_CHOICES = (
        (STATUS_TODO, '待办'),
        (STATUS_PROGRESS, '进行中'),
        (STATUS_DONE, '已完成'),
    )

    task_id = models.AutoField(primary_key=True)
    lab = models.ForeignKey(Lab, on_delete=models.CASCADE, related_name='lab_tasks')
    created_by = models.ForeignKey(
        UserList, on_delete=models.CASCADE, related_name='tasks_created',
        db_constraint=False,
    )
    assignee = models.ForeignKey(
        UserList, on_delete=models.CASCADE, related_name='tasks_assigned',
        db_constraint=False,
    )
    title = models.CharField(max_length=255)
    description = models.TextField(blank=True, default='')
    deadline = models.DateTimeField()
    status = models.CharField(max_length=20, choices=STATUS_CHOICES, default=STATUS_TODO)
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        managed = True
        db_table = 'lab_task'
        ordering = ['deadline']
        verbose_name = '课题组任务'
        verbose_name_plural = '课题组任务'


class LabTaskAttachment(models.Model):
    """任务提交附件（由负责人上传）"""
    attachment_id = models.AutoField(primary_key=True)
    task = models.ForeignKey(
        LabTask,
        on_delete=models.CASCADE,
        related_name='attachments',
    )
    uploaded_by = models.ForeignKey(
        UserList,
        on_delete=models.CASCADE,
        related_name='task_attachments',
        db_constraint=False,
    )
    file = models.FileField(upload_to='lab_task_submit/%Y/%m/')
    note = models.CharField(max_length=500, blank=True, default='', verbose_name='说明')
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        managed = True
        db_table = 'lab_task_attachment'
        ordering = ['-created_at']
        verbose_name = '任务提交附件'
        verbose_name_plural = '任务提交附件'

    @property
    def filename(self):
        import os
        return os.path.basename(self.file.name)


class LabResource(models.Model):
    """实验室文件资源库（逻辑资源，多版本文件挂在 LabResourceVersion）"""
    KIND_MATERIAL = 'material'
    KIND_PAPER = 'paper'
    KIND_CODE = 'code'
    KIND_DATASET = 'dataset'
    KIND_OTHER = 'other'
    KIND_CHOICES = (
        (KIND_MATERIAL, '共享资料'),
        (KIND_PAPER, '论文'),
        (KIND_CODE, '代码'),
        (KIND_DATASET, '数据集'),
        (KIND_OTHER, '其他'),
    )

    resource_id = models.AutoField(primary_key=True)
    lab = models.ForeignKey(Lab, on_delete=models.CASCADE, related_name='lab_resources')
    title = models.CharField(max_length=255)
    kind = models.CharField(max_length=32, choices=KIND_CHOICES, default=KIND_MATERIAL)
    description = models.TextField(blank=True, default='')
    lab_task = models.ForeignKey(
        'LabTask',
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        related_name='lab_resources',
        verbose_name='关联任务',
    )
    project_name = models.CharField(
        '项目分类',
        max_length=128,
        blank=True,
        default='',
        help_text='可与任务并列使用，用于按项目归档',
    )
    created_by = models.ForeignKey(
        UserList, on_delete=models.CASCADE, related_name='lab_resources_created',
        db_constraint=False,
    )
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        managed = True
        db_table = 'lab_resource'
        ordering = ['-created_at']
        verbose_name = '实验室资源'
        verbose_name_plural = '实验室资源'


class LabResourceVersion(models.Model):
    """资源版本（版本管理）"""
    version_id = models.AutoField(primary_key=True)
    resource = models.ForeignKey(
        LabResource, on_delete=models.CASCADE, related_name='versions',
    )
    version_no = models.PositiveIntegerField()
    file = models.FileField(upload_to='lab_resources/%Y/%m/')
    change_note = models.CharField('版本说明', max_length=500, blank=True, default='')
    uploader = models.ForeignKey(
        UserList, on_delete=models.CASCADE, related_name='resource_versions',
        db_constraint=False,
    )
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        managed = True
        db_table = 'lab_resource_version'
        ordering = ['-version_no', '-created_at']
        unique_together = (('resource', 'version_no'),)
        verbose_name = '资源版本'
        verbose_name_plural = '资源版本'


class LabResourceAIAnalysis(models.Model):
    """资源库 AI 分析结果（手动触发，结果落库；同版本可多次保留）"""
    TYPE_MATERIAL_SUMMARY = 'material_summary'
    TYPE_PAPER_DIFF = 'paper_diff'
    TYPE_CODE_DIFF = 'code_diff'
    TYPE_CHOICES = (
        (TYPE_MATERIAL_SUMMARY, '共享资料总结'),
        (TYPE_PAPER_DIFF, '论文版本对比'),
        (TYPE_CODE_DIFF, '代码版本对比'),
    )

    STATUS_DONE = 'done'
    STATUS_FAILED = 'failed'
    STATUS_CHOICES = (
        (STATUS_DONE, '成功'),
        (STATUS_FAILED, '失败'),
    )

    analysis_id = models.AutoField(primary_key=True)
    lab = models.ForeignKey(Lab, on_delete=models.CASCADE, related_name='resource_ai_analyses')
    resource = models.ForeignKey(
        'LabResource',
        on_delete=models.CASCADE,
        related_name='ai_analyses',
    )
    version = models.ForeignKey(
        'LabResourceVersion',
        on_delete=models.CASCADE,
        related_name='ai_analyses',
        help_text='分析所针对的版本（资料总结=该版文件；论文/代码对比=新版）',
    )
    base_version = models.ForeignKey(
        'LabResourceVersion',
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        related_name='ai_analyses_as_base',
        help_text='对比时的上一版，仅 paper_diff / code_diff',
    )
    analysis_type = models.CharField(max_length=32, choices=TYPE_CHOICES)
    status = models.CharField(max_length=16, choices=STATUS_CHOICES, default=STATUS_DONE)
    result_text = models.TextField('AI 输出', blank=True, default='')
    result_meta = models.JSONField(null=True, blank=True)
    model_name = models.CharField(max_length=64, blank=True, default='')
    prompt_tokens = models.PositiveIntegerField(null=True, blank=True)
    completion_tokens = models.PositiveIntegerField(null=True, blank=True)
    error_message = models.TextField(blank=True, default='')
    triggered_by = models.ForeignKey(
        UserList,
        on_delete=models.CASCADE,
        related_name='resource_ai_triggers',
        db_constraint=False,
    )
    created_at = models.DateTimeField(auto_now_add=True)
    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        managed = True
        db_table = 'lab_resource_ai_analysis'
        ordering = ['-created_at']
        verbose_name = '资源库AI分析'
        verbose_name_plural = '资源库AI分析'


class LabMeeting(models.Model):
    """组会日程"""
    meeting_id = models.AutoField(primary_key=True)
    lab = models.ForeignKey(Lab, on_delete=models.CASCADE, related_name='meetings')
    topic = models.CharField(max_length=255)
    start_at = models.DateTimeField()
    meeting_url = models.CharField(max_length=500, blank=True, default='', verbose_name='会议链接')
    created_by = models.ForeignKey(
        UserList, on_delete=models.CASCADE, related_name='meetings_created',
        db_constraint=False,
    )
    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        managed = True
        db_table = 'lab_meeting'
        ordering = ['start_at']
        verbose_name = '组会日程'
        verbose_name_plural = '组会日程'

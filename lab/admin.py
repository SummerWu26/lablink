from django.contrib import admin
from django.contrib.auth.models import User, Group

from job.models import (
    UserList,
    Lab,
    LabMembership,
    BoardThread,
    BoardReply,
    Notification,
    LabFile,
    LabTask,
    LabTaskAttachment,
    LabMeeting,
    LabResource,
    LabResourceVersion,
    LabResourceAIAnalysis,
)

admin.site.unregister(User)
admin.site.unregister(Group)

admin.site.site_header = '课题组协作后台'
admin.site.site_title = '课题组协作后台'
admin.site.index_title = '课题组协作后台'


class UserListAdmin(admin.ModelAdmin):
    list_display = ('user_id', 'user_name', 'phone', 'email', 'role', 'pass_word')
    search_fields = ('user_id', 'user_name', 'phone', 'email')
    ordering = ['user_id']


admin.site.register(UserList, UserListAdmin)


@admin.register(Lab)
class LabAdmin(admin.ModelAdmin):
    list_display = ('lab_id', 'name', 'leader', 'created_at')
    search_fields = ('name',)
    list_filter = ('created_at',)


@admin.register(LabMembership)
class LabMembershipAdmin(admin.ModelAdmin):
    list_display = ('membership_id', 'lab', 'user', 'role_in_lab', 'status', 'created_at')
    list_filter = ('status', 'role_in_lab')
    search_fields = ('user__user_id', 'user__user_name', 'lab__name')


@admin.register(BoardThread)
class BoardThreadAdmin(admin.ModelAdmin):
    list_display = ('thread_id', 'lab', 'author', 'title', 'is_pinned', 'created_at')
    list_filter = ('is_pinned',)


@admin.register(BoardReply)
class BoardReplyAdmin(admin.ModelAdmin):
    list_display = ('reply_id', 'thread', 'author', 'created_at')


@admin.register(Notification)
class NotificationAdmin(admin.ModelAdmin):
    list_display = ('notification_id', 'user', 'kind', 'title', 'is_read', 'created_at')
    list_filter = ('kind', 'is_read')


@admin.register(LabFile)
class LabFileAdmin(admin.ModelAdmin):
    list_display = ('file_id', 'lab', 'title', 'category', 'uploader', 'created_at')


@admin.register(LabTask)
class LabTaskAdmin(admin.ModelAdmin):
    list_display = ('task_id', 'lab', 'title', 'assignee', 'deadline', 'status')


@admin.register(LabTaskAttachment)
class LabTaskAttachmentAdmin(admin.ModelAdmin):
    list_display = ('attachment_id', 'task', 'uploaded_by', 'file', 'created_at')


@admin.register(LabMeeting)
class LabMeetingAdmin(admin.ModelAdmin):
    list_display = ('meeting_id', 'lab', 'topic', 'start_at', 'created_by')


@admin.register(LabResource)
class LabResourceAdmin(admin.ModelAdmin):
    list_display = ('resource_id', 'lab', 'title', 'kind', 'project_name', 'lab_task', 'created_at')
    list_filter = ('kind',)
    search_fields = ('title', 'project_name')


@admin.register(LabResourceVersion)
class LabResourceVersionAdmin(admin.ModelAdmin):
    list_display = ('version_id', 'resource', 'version_no', 'uploader', 'created_at')


@admin.register(LabResourceAIAnalysis)
class LabResourceAIAnalysisAdmin(admin.ModelAdmin):
    list_display = (
        'analysis_id', 'resource', 'version', 'analysis_type', 'status',
        'triggered_by', 'created_at',
    )
    list_filter = ('analysis_type', 'status')
    search_fields = ('result_text', 'error_message')

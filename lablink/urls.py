"""JobRecommend URL Configuration"""
from django.conf import settings
from django.conf.urls.static import static
from django.contrib import admin
from django.urls import path, re_path
from job import views
from job import lab_views
from job import feature_views
from job import resource_views
from job import resource_ai_views
from job import ai_assistant_views

urlpatterns = [
    path('admin/', admin.site.urls),
    re_path('^$', views.login),
    path('login/', views.login, name="login"),
    path('register/', views.register, name="register"),
    path('logout/', views.logout, name="logout"),
    path('index/', views.index, name="index"),
    path('api/lab-assistant/chat/', ai_assistant_views.lab_assistant_chat, name='lab_assistant_chat'),
    path('welcome/', views.welcome, name="welcome"),
    path('pass_page/', views.pass_page, name="pass_page"),
    path('up_info/', views.up_info, name="up_info"),
    # 课题组 / 入组审核 / 留言板
    path('lab/create/', lab_views.lab_create, name="lab_create"),
    path('lab/join/', lab_views.lab_join, name="lab_join"),
    path('lab/my/', lab_views.lab_my, name="lab_my"),
    path('lab/review/', lab_views.lab_review, name="lab_review"),
    path('lab/approve/', lab_views.lab_approve, name="lab_approve"),
    path('lab/reject/', lab_views.lab_reject, name="lab_reject"),
    path('lab/<int:lab_id>/board/', lab_views.board_list, name="board_list"),
    path('lab/<int:lab_id>/board/new/', lab_views.board_new, name="board_new"),
    path('lab/<int:lab_id>/board/<int:thread_id>/', lab_views.board_thread, name="board_thread"),
    path('lab/<int:lab_id>/board/<int:thread_id>/pin/', lab_views.board_pin, name="board_pin"),
    path('notifications/', feature_views.notification_list, name="notification_list"),
    path('notifications/<int:notification_id>/go/', feature_views.notification_read_go, name="notification_read_go"),
    path('lab/<int:lab_id>/files/', feature_views.redirect_lab_files_to_library, name='lab_files'),
    path('lab/<int:lab_id>/tasks/', feature_views.lab_tasks, name="lab_tasks"),
    path('lab/<int:lab_id>/tasks/<int:task_id>/action/', feature_views.lab_task_action, name='lab_task_action'),
    path(
        'lab/<int:lab_id>/tasks/<int:task_id>/attachment/',
        feature_views.lab_task_attachment_upload,
        name='lab_task_attachment_upload',
    ),
    path('lab/<int:lab_id>/meetings/', feature_views.lab_meetings, name="lab_meetings"),
    path('lab/<int:lab_id>/meetings/<int:meeting_id>/delete/', feature_views.lab_meeting_delete, name="lab_meeting_delete"),
    path('lab/<int:lab_id>/export/members.csv', feature_views.export_lab_members_csv, name="export_lab_members"),
    path('lab/<int:lab_id>/export/applications.csv', feature_views.export_lab_applications_csv, name="export_lab_applications"),
    path('lab/<int:lab_id>/library/', resource_views.library_list, name="library_list"),
    path('lab/<int:lab_id>/library/<int:resource_id>/', resource_views.library_detail, name="library_detail"),
    path(
        'lab/<int:lab_id>/library/<int:resource_id>/v/<int:version_id>/preview/',
        resource_views.library_preview_frame,
        name="library_preview_frame",
    ),
    path(
        'lab/<int:lab_id>/library/<int:resource_id>/versions/<int:version_id>/ai/material-summary/',
        resource_ai_views.library_ai_material_summary,
        name='library_ai_material_summary',
    ),
    path(
        'lab/<int:lab_id>/library/<int:resource_id>/versions/<int:version_id>/ai/paper-diff/',
        resource_ai_views.library_ai_paper_diff,
        name='library_ai_paper_diff',
    ),
    path(
        'lab/<int:lab_id>/library/<int:resource_id>/versions/<int:version_id>/ai/code-diff/',
        resource_ai_views.library_ai_code_diff,
        name='library_ai_code_diff',
    ),
]

if settings.DEBUG:
    urlpatterns += static(settings.MEDIA_URL, document_root=settings.MEDIA_ROOT)

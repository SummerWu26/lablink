from django.contrib import messages
from django.core.exceptions import ValidationError
from django.core.validators import validate_email
from django.http import JsonResponse
from django.shortcuts import redirect, render

from job import models

PROFILE_AVATAR_MAX_MB = 2


def login(request):
    if request.method == "POST":
        user = request.POST.get('user')
        pass_word = request.POST.get('password')
        users_list = list(models.UserList.objects.all().values("user_id"))
        users_id = [x['user_id'] for x in users_list]
        ret = models.UserList.objects.filter(user_id=user, pass_word=pass_word)
        if user not in users_id:
            return JsonResponse({'code': 1, 'msg': '该账号不存在！'})
        elif ret:
            request.session['user_id'] = user
            user_obj = ret.last()
            if user_obj:
                user_name = user_obj.user_name
                request.session['user_name'] = user_name
                request.session['role'] = getattr(user_obj, 'role', models.UserList.ROLE_STUDENT)
                return JsonResponse({'code': 0, 'msg': '登录成功！', 'user_name': user_name})
        else:
            return JsonResponse({'code': 1, 'msg': '密码错误！'})
    else:
        return render(request, "login.html")


def register(request):
    if request.method == "POST":
        user = request.POST.get('user')
        pass_word = request.POST.get('password')
        user_name = request.POST.get('user_name')
        users_list = list(models.UserList.objects.all().values("user_id"))
        users_id = [x['user_id'] for x in users_list]
        if user in users_id:
            return JsonResponse({'code': 1, 'msg': '该账号已存在！'})
        else:
            role = request.POST.get('role') or models.UserList.ROLE_STUDENT
            if role not in (models.UserList.ROLE_STUDENT, models.UserList.ROLE_MENTOR):
                role = models.UserList.ROLE_STUDENT
            models.UserList.objects.create(
                user_id=user, user_name=user_name, pass_word=pass_word, role=role,
            )
            request.session['user_id'] = user
            request.session['user_name'] = user_name
            request.session['role'] = role
            return JsonResponse({'code': 0, 'msg': '注册成功！'})
    else:
        return render(request, "register.html")


def logout(request):
    request.session.flush()
    return redirect('login')


def index(request):
    uid = request.session.get('user_id')
    unread_notifications = 0
    if uid:
        role = models.UserList.objects.filter(user_id=uid).values_list('role', flat=True).first()
        if role is not None:
            request.session['role'] = role
        unread_notifications = models.Notification.objects.filter(
            user_id=uid, is_read=False,
        ).count()
    return render(request, "index.html", {'unread_notifications': unread_notifications})


def welcome(request):
    uid = request.session.get('user_id')
    total_labs = models.Lab.objects.count()
    my_membership_count = 0
    labs_i_lead = 0
    pending_applications = 0
    if uid:
        my_membership_count = models.LabMembership.objects.filter(
            user_id=uid, status=models.LabMembership.STATUS_APPROVED,
        ).count()
        labs_i_lead = models.Lab.objects.filter(leader_id=uid).count()
        user = models.UserList.objects.filter(user_id=uid).first()
        if user and user.role == models.UserList.ROLE_MENTOR:
            pending_applications = models.LabMembership.objects.filter(
                lab__leader_id=uid,
                status=models.LabMembership.STATUS_PENDING,
                role_in_lab=models.LabMembership.ROLE_STUDENT,
            ).count()
    return render(request, 'welcome.html', {
        'total_labs': total_labs,
        'my_membership_count': my_membership_count,
        'labs_i_lead': labs_i_lead,
        'pending_applications': pending_applications,
    })


def pass_page(request):
    uid = request.session.get("user_id")
    if not uid:
        return redirect("login")
    user_obj = models.UserList.objects.filter(user_id=uid).first()
    if not user_obj:
        return redirect("login")
    return render(request, "pass_page.html", locals())


def up_info(request):
    """个人资料保存、修改密码（JSON 兼容旧前端 AJAX）。"""
    uid = request.session.get("user_id")
    if not uid:
        return JsonResponse({"Code": 1, "msg": "请先登录"})
    user_obj = models.UserList.objects.filter(user_id=uid).first()
    if not user_obj:
        return JsonResponse({"Code": 1, "msg": "用户不存在"})

    if request.method != "POST":
        return JsonResponse({"Code": 1, "msg": "无效请求"})

    action = (request.POST.get("action") or "").strip()

    if action == "save_profile":
        user_name = (request.POST.get("user_name") or "").strip()
        phone = (request.POST.get("phone") or "").strip()[:32]
        email = (request.POST.get("email") or "").strip()[:254]
        if not user_name:
            messages.error(request, "昵称不能为空")
            return redirect("pass_page")
        if email:
            try:
                validate_email(email)
            except ValidationError:
                messages.error(request, "邮箱格式不正确")
                return redirect("pass_page")
        f = request.FILES.get("avatar")
        if f:
            max_b = PROFILE_AVATAR_MAX_MB * 1024 * 1024
            if f.size > max_b:
                messages.error(request, f"头像单文件不超过 {PROFILE_AVATAR_MAX_MB} MB")
                return redirect("pass_page")
            ct = (f.content_type or "").lower()
            ext_ok = (f.name or "").lower().endswith(
                (".jpg", ".jpeg", ".png", ".gif", ".webp"),
            )
            if ct not in ("image/jpeg", "image/png", "image/gif", "image/webp") and not ext_ok:
                messages.error(request, "头像仅支持 JPG、PNG、GIF、WebP")
                return redirect("pass_page")
            if user_obj.avatar:
                user_obj.avatar.delete(save=False)
            user_obj.avatar = f
        user_obj.user_name = user_name
        user_obj.phone = phone
        user_obj.email = email
        user_obj.save()
        request.session["user_name"] = user_name
        messages.success(request, "个人资料已保存")
        return redirect("pass_page")

    if action == "change_password":
        old_pass = request.POST.get("old_pass") or ""
        pass_word = request.POST.get("pass_word") or ""
        pass_word_1 = request.POST.get("pass_word_1") or ""
        if not old_pass:
            messages.error(request, "请填写原密码")
            return redirect("pass_page")
        if old_pass != user_obj.pass_word:
            messages.error(request, "原密码错误")
            return redirect("pass_page")
        if not pass_word:
            messages.error(request, "请填写新密码")
            return redirect("pass_page")
        if pass_word != pass_word_1:
            messages.error(request, "两次新密码输入不一致")
            return redirect("pass_page")
        user_obj.pass_word = pass_word
        user_obj.save(update_fields=["pass_word"])
        messages.success(request, "密码已修改")
        return redirect("pass_page")

    # 旧版：仅 JSON，同时改昵称与密码
    user_name = request.POST.get("user_name")
    old_pass = request.POST.get("old_pass")
    pass_word = request.POST.get("pass_word")
    if old_pass is None:
        return JsonResponse({"Code": 1, "msg": "无效请求"})
    if old_pass != user_obj.pass_word:
        return JsonResponse({"Code": 0, "msg": "原密码错误"})
    models.UserList.objects.filter(user_id=uid).update(
        user_name=user_name, pass_word=pass_word,
    )
    request.session["user_name"] = user_name
    return JsonResponse({"Code": 0, "msg": "密码修改成功"})

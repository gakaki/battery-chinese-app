.class Lcom/mtxny/ibms/Login_Activity$17;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "Login_Activity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Login_Activity;->goLogin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Login_Activity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;)V
    .locals 0

    .line 625
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$17;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 628
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 629
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$17;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 625
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Login_Activity$17;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 5

    const-string v0, "usermap"

    const-string v1, ""

    .line 635
    :try_start_0
    const-class v2, Lcom/mtxny/ibms/bean/LoginBean;

    invoke-static {p1, v2}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/LoginBean;

    if-nez p1, :cond_0

    .line 637
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 638
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$17;->this$0:Lcom/mtxny/ibms/Login_Activity;

    const v0, 0x7f0f0243

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 641
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LoginBean;->getResult()Ljava/lang/String;

    move-result-object v2

    const-string v3, "1"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "key_user_sid"

    .line 643
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LoginBean;->getData()Lcom/mtxny/ibms/bean/LoginBean$DataBean;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->getSid()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "key_user_userkey"

    .line 644
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LoginBean;->getData()Lcom/mtxny/ibms/bean/LoginBean$DataBean;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->getUserkey()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "key_user_account"

    .line 645
    iget-object v3, p0, Lcom/mtxny/ibms/Login_Activity$17;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object v3, v3, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "key_login_identity"

    .line 646
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LoginBean;->getData()Lcom/mtxny/ibms/bean/LoginBean$DataBean;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->getLogin_identity()I

    move-result v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitInt(Ljava/lang/String;I)V

    const-string v2, "key_login_company_id"

    .line 647
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LoginBean;->getData()Lcom/mtxny/ibms/bean/LoginBean$DataBean;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->getCompany_id()I

    move-result v3

    invoke-static {v2, v3}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitInt(Ljava/lang/String;I)V

    const-string v2, "key_login_bind_phone"

    .line 648
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LoginBean;->getData()Lcom/mtxny/ibms/bean/LoginBean$DataBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LoginBean$DataBean;->getPhone()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    .line 650
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$17;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object p1, p1, Lcom/mtxny/ibms/Login_Activity;->ck_remember_pwd:Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CheckBox;->isChecked()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "password"

    const-string v3, "account"

    const-string v4, "rememberPwd"

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    .line 651
    :try_start_1
    invoke-static {v4, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitBoolean(Ljava/lang/String;Z)V

    .line 652
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$17;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object p1, p1, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    .line 653
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$17;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object p1, p1, Lcom/mtxny/ibms/Login_Activity;->password_et:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    .line 655
    invoke-static {v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getMap(Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object p1

    .line 656
    iget-object v1, p0, Lcom/mtxny/ibms/Login_Activity$17;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object v1, v1, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 657
    iget-object v1, p0, Lcom/mtxny/ibms/Login_Activity$17;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object v1, v1, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mtxny/ibms/Login_Activity$17;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object v2, v2, Lcom/mtxny/ibms/Login_Activity;->password_et:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 658
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commintMap(Ljava/lang/String;Ljava/util/HashMap;)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 662
    invoke-static {v4, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitBoolean(Ljava/lang/String;Z)V

    .line 663
    invoke-static {v3, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    .line 664
    invoke-static {v2, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    .line 668
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$17;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-virtual {p1}, Lcom/mtxny/ibms/Login_Activity;->getLoginType()V

    goto :goto_1

    .line 671
    :cond_3
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 672
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LoginBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 675
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return-void
.end method

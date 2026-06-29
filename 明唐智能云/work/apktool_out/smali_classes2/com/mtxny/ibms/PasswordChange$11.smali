.class Lcom/mtxny/ibms/PasswordChange$11;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "PasswordChange.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/PasswordChange;->postChangePwd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/PasswordChange;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/PasswordChange;)V
    .locals 0

    .line 303
    iput-object p1, p0, Lcom/mtxny/ibms/PasswordChange$11;->this$0:Lcom/mtxny/ibms/PasswordChange;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 306
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 307
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$11;->this$0:Lcom/mtxny/ibms/PasswordChange;

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 303
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/PasswordChange$11;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 2

    .line 313
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/LoginBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/LoginBean;

    if-nez p1, :cond_0

    .line 315
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 316
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$11;->this$0:Lcom/mtxny/ibms/PasswordChange;

    const v0, 0x7f0f0243

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 319
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LoginBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 320
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$11;->this$0:Lcom/mtxny/ibms/PasswordChange;

    const v0, 0x7f0f0048

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/PasswordChange;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    .line 321
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->postPushUnbind()V

    .line 322
    iget-object p1, p0, Lcom/mtxny/ibms/PasswordChange$11;->this$0:Lcom/mtxny/ibms/PasswordChange;

    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->logoutToLogin(Landroid/content/Context;)V

    goto :goto_0

    .line 324
    :cond_1
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 325
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LoginBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 328
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

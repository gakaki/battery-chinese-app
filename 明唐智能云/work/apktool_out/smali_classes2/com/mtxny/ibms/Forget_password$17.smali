.class Lcom/mtxny/ibms/Forget_password$17;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "Forget_password.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Forget_password;->postForgetPwd()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Forget_password;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Forget_password;)V
    .locals 0

    .line 651
    iput-object p1, p0, Lcom/mtxny/ibms/Forget_password$17;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 654
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 655
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$17;->this$0:Lcom/mtxny/ibms/Forget_password;

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 651
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Forget_password$17;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 2

    .line 660
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 661
    const-class v0, Lcom/mtxny/ibms/bean/BaseResponse;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/BaseResponse;

    if-nez p1, :cond_0

    return-void

    .line 663
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/BaseResponse;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 664
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$17;->this$0:Lcom/mtxny/ibms/Forget_password;

    const v0, 0x7f0f0048

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/Forget_password;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    .line 665
    iget-object p1, p0, Lcom/mtxny/ibms/Forget_password$17;->this$0:Lcom/mtxny/ibms/Forget_password;

    invoke-virtual {p1}, Lcom/mtxny/ibms/Forget_password;->finish()V

    goto :goto_0

    .line 667
    :cond_1
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/BaseResponse;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

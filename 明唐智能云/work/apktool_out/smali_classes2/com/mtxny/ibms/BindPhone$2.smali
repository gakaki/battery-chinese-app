.class Lcom/mtxny/ibms/BindPhone$2;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "BindPhone.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/BindPhone;->doBindPhone()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/BindPhone;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/BindPhone;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/mtxny/ibms/BindPhone$2;->this$0:Lcom/mtxny/ibms/BindPhone;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 146
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 147
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone$2;->this$0:Lcom/mtxny/ibms/BindPhone;

    const p2, 0x7f0f0243

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/BindPhone;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 143
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/BindPhone$2;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 2

    const-string v0, "bindPhone"

    .line 152
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 153
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 155
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "result"

    .line 156
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "1"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 157
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone$2;->this$0:Lcom/mtxny/ibms/BindPhone;

    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone$2;->this$0:Lcom/mtxny/ibms/BindPhone;

    const v1, 0x7f0f02aa

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/BindPhone;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    const-string p1, "key_login_bind_phone"

    .line 158
    iget-object v0, p0, Lcom/mtxny/ibms/BindPhone$2;->this$0:Lcom/mtxny/ibms/BindPhone;

    iget-object v0, v0, Lcom/mtxny/ibms/BindPhone;->et_bind_phone:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone$2;->this$0:Lcom/mtxny/ibms/BindPhone;

    invoke-virtual {p1}, Lcom/mtxny/ibms/BindPhone;->finish()V

    goto :goto_0

    .line 161
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/BindPhone$2;->this$0:Lcom/mtxny/ibms/BindPhone;

    const-string v1, "message"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 164
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    :goto_0
    return-void
.end method

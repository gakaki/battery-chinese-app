.class Lcom/unicom/online/account/shield/UniAccountHelper$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/unicom/online/account/kernel/h;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/unicom/online/account/shield/UniAccountHelper;->cuPreGetToken(IILjava/lang/String;Lcom/unicom/online/account/shield/ResultListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/unicom/online/account/shield/UniAccountHelper;

.field final synthetic val$listener:Lcom/unicom/online/account/shield/ResultListener;

.field final synthetic val$param:Ljava/lang/String;

.field final synthetic val$typeTokenUaid:I


# direct methods
.method constructor <init>(Lcom/unicom/online/account/shield/UniAccountHelper;ILjava/lang/String;Lcom/unicom/online/account/shield/ResultListener;)V
    .locals 0

    iput-object p1, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->this$0:Lcom/unicom/online/account/shield/UniAccountHelper;

    iput p2, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->val$typeTokenUaid:I

    iput-object p3, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->val$param:Ljava/lang/String;

    iput-object p4, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->val$listener:Lcom/unicom/online/account/shield/ResultListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Ljava/lang/String;)V
    .locals 5

    const-string v0, "fakeMobile"

    invoke-static {}, Lcom/unicom/online/account/kernel/i;->a()Lcom/unicom/online/account/kernel/i;

    invoke-static {}, Lcom/unicom/online/account/kernel/i;->f()Z

    move-result v1

    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "seq"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/unicom/online/account/kernel/b;->d(Ljava/lang/String;)V

    const-string p1, "resultCode"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    const-string v3, "resultMsg"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    const/16 v3, 0x64

    if-ne p1, v3, :cond_4

    const-string p1, "resultData"

    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/unicom/online/account/kernel/b;->b(Ljava/lang/String;)V

    const-string v3, "accessCode"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/unicom/online/account/kernel/b;->c(Ljava/lang/String;)V

    const-string v3, "exp"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/unicom/online/account/kernel/b;->b(J)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/unicom/online/account/kernel/b;->a(J)V

    const-string v3, "operator"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-static {v3}, Lcom/unicom/online/account/kernel/b;->a(Ljava/lang/String;)V

    :cond_0
    iget v3, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->val$typeTokenUaid:I

    const/4 v4, 0x4

    if-eq v4, v3, :cond_1

    const/4 v4, 0x5

    if-ne v4, v3, :cond_2

    :cond_1
    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_2
    iget-object p1, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->this$0:Lcom/unicom/online/account/shield/UniAccountHelper;

    invoke-virtual {p1}, Lcom/unicom/online/account/shield/UniAccountHelper;->getUseCacheFlag()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-static {}, Lcom/unicom/online/account/kernel/i;->a()Lcom/unicom/online/account/kernel/i;

    iget-object p1, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->this$0:Lcom/unicom/online/account/shield/UniAccountHelper;

    invoke-static {p1}, Lcom/unicom/online/account/shield/UniAccountHelper;->access$400(Lcom/unicom/online/account/shield/UniAccountHelper;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/unicom/online/account/kernel/i;->e(Landroid/content/Context;)V

    invoke-static {}, Lcom/unicom/online/account/kernel/i;->a()Lcom/unicom/online/account/kernel/i;

    iget-object p1, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->this$0:Lcom/unicom/online/account/shield/UniAccountHelper;

    invoke-static {p1}, Lcom/unicom/online/account/shield/UniAccountHelper;->access$400(Lcom/unicom/online/account/shield/UniAccountHelper;)Landroid/content/Context;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "type"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->val$typeTokenUaid:I

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->val$param:Ljava/lang/String;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v0, v3, v4}, Lcom/unicom/online/account/kernel/i;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    :cond_3
    invoke-static {}, Lcom/unicom/online/account/kernel/i;->a()Lcom/unicom/online/account/kernel/i;

    iget-object p1, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->this$0:Lcom/unicom/online/account/shield/UniAccountHelper;

    invoke-static {p1}, Lcom/unicom/online/account/shield/UniAccountHelper;->access$400(Lcom/unicom/online/account/shield/UniAccountHelper;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/unicom/online/account/kernel/i;->b(Landroid/content/Context;)V

    if-eqz v1, :cond_5

    :goto_0
    invoke-static {}, Lcom/unicom/online/account/kernel/i;->a()Lcom/unicom/online/account/kernel/i;

    invoke-static {}, Lcom/unicom/online/account/kernel/i;->d()Ljava/lang/String;

    goto :goto_1

    :cond_4
    invoke-static {}, Lcom/unicom/online/account/kernel/i;->a()Lcom/unicom/online/account/kernel/i;

    iget-object p1, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->this$0:Lcom/unicom/online/account/shield/UniAccountHelper;

    invoke-static {p1}, Lcom/unicom/online/account/shield/UniAccountHelper;->access$400(Lcom/unicom/online/account/shield/UniAccountHelper;)Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/unicom/online/account/kernel/i;->c(Landroid/content/Context;)V

    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    :goto_1
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/unicom/online/account/kernel/a;->b(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->this$0:Lcom/unicom/online/account/shield/UniAccountHelper;

    iget-object p1, p1, Lcom/unicom/online/account/shield/UniAccountHelper;->mainHandler:Landroid/os/Handler;

    if-eqz p1, :cond_6

    sget-boolean p1, Lcom/unicom/online/account/kernel/aa;->f:Z

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->this$0:Lcom/unicom/online/account/shield/UniAccountHelper;

    iget-object p1, p1, Lcom/unicom/online/account/shield/UniAccountHelper;->mainHandler:Landroid/os/Handler;

    new-instance v0, Lcom/unicom/online/account/shield/UniAccountHelper$4$1;

    invoke-direct {v0, p0, v2}, Lcom/unicom/online/account/shield/UniAccountHelper$4$1;-><init>(Lcom/unicom/online/account/shield/UniAccountHelper$4;Lorg/json/JSONObject;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    :cond_6
    iget-object p1, p0, Lcom/unicom/online/account/shield/UniAccountHelper$4;->val$listener:Lcom/unicom/online/account/shield/ResultListener;

    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/unicom/online/account/shield/ResultListener;->onResult(Ljava/lang/String;)V

    :goto_2
    if-eqz v1, :cond_7

    invoke-static {}, Lcom/unicom/online/account/kernel/i;->a()Lcom/unicom/online/account/kernel/i;

    invoke-static {}, Lcom/unicom/online/account/kernel/i;->e()V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_7
    return-void

    :catch_0
    invoke-static {}, Lcom/unicom/online/account/kernel/a;->a()V

    return-void
.end method

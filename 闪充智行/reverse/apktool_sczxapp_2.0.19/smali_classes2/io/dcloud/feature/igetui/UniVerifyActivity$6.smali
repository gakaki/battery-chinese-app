.class Lio/dcloud/feature/igetui/UniVerifyActivity$6;
.super Ljava/lang/Object;
.source "UniVerifyActivity.java"

# interfaces
.implements Lcom/g/gysdk/GyCallBack;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/igetui/UniVerifyActivity;->startLogin()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;


# direct methods
.method constructor <init>(Lio/dcloud/feature/igetui/UniVerifyActivity;)V
    .locals 0

    .line 639
    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$6;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailed(Lcom/g/gysdk/GYResponse;)V
    .locals 2

    .line 651
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "login failure -> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "oauth-univerify"

    invoke-static {v1, v0}, Lio/dcloud/common/adapter/util/Logger;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 652
    new-instance v0, Landroid/content/Intent;

    const-string v1, "login_result"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 653
    const-string v1, "gy_response"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 654
    iget-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$6;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-static {p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 656
    iget-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$6;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-static {p1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->access$500(Lio/dcloud/feature/igetui/UniVerifyActivity;)V

    return-void
.end method

.method public onSuccess(Lcom/g/gysdk/GYResponse;)V
    .locals 2

    .line 642
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "login success -> "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "oauth-univerify"

    invoke-static {v1, v0}, Lio/dcloud/common/adapter/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 644
    new-instance v0, Landroid/content/Intent;

    const-string v1, "login_result"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 645
    const-string v1, "gy_response"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 646
    iget-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$6;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-static {p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    return-void
.end method

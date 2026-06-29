.class Lio/dcloud/feature/igetui/UniVerifyActivity$2;
.super Ljava/lang/Object;
.source "UniVerifyActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/igetui/UniVerifyActivity;->initView()V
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

    .line 469
    iput-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$2;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 472
    new-instance p1, Landroid/content/Intent;

    const-string v0, "other_login_click"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 473
    iget-object v0, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$2;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-static {v0}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 474
    iget-object p1, p0, Lio/dcloud/feature/igetui/UniVerifyActivity$2;->this$0:Lio/dcloud/feature/igetui/UniVerifyActivity;

    invoke-virtual {p1}, Lio/dcloud/feature/igetui/UniVerifyActivity;->finish()V

    return-void
.end method

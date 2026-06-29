.class Lio/src/dcloud/adapter/DCloudBaseActivity$b$b;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/src/dcloud/adapter/DCloudBaseActivity$b;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lio/src/dcloud/adapter/DCloudBaseActivity$b;


# direct methods
.method constructor <init>(Lio/src/dcloud/adapter/DCloudBaseActivity$b;)V
    .locals 0

    iput-object p1, p0, Lio/src/dcloud/adapter/DCloudBaseActivity$b$b;->a:Lio/src/dcloud/adapter/DCloudBaseActivity$b;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 4

    iget-object p1, p0, Lio/src/dcloud/adapter/DCloudBaseActivity$b$b;->a:Lio/src/dcloud/adapter/DCloudBaseActivity$b;

    .line 1
    iget-object p1, p1, Lio/src/dcloud/adapter/DCloudBaseActivity$b;->b:Lio/src/dcloud/adapter/DCloudBaseActivity;

    invoke-static {p1}, Lio/src/dcloud/adapter/DCloudBaseActivity;->access$800(Lio/src/dcloud/adapter/DCloudBaseActivity;)I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v1, 0x2

    if-eq p1, v1, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object p1, p0, Lio/src/dcloud/adapter/DCloudBaseActivity$b$b;->a:Lio/src/dcloud/adapter/DCloudBaseActivity$b;

    .line 12
    iget-object p1, p1, Lio/src/dcloud/adapter/DCloudBaseActivity$b;->b:Lio/src/dcloud/adapter/DCloudBaseActivity;

    invoke-static {p1}, Lio/src/dcloud/adapter/DCloudBaseActivity;->access$300(Lio/src/dcloud/adapter/DCloudBaseActivity;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    return-void

    :cond_1
    iget-object p1, p0, Lio/src/dcloud/adapter/DCloudBaseActivity$b$b;->a:Lio/src/dcloud/adapter/DCloudBaseActivity$b;

    .line 15
    iget-object p1, p1, Lio/src/dcloud/adapter/DCloudBaseActivity$b;->b:Lio/src/dcloud/adapter/DCloudBaseActivity;

    invoke-static {p1}, Lio/src/dcloud/adapter/DCloudBaseActivity;->access$900(Lio/src/dcloud/adapter/DCloudBaseActivity;)V

    .line 16
    new-instance p1, Landroid/content/Intent;

    const-string v2, "WEEX_DEBUG_START_WAITING_CONNECT"

    invoke-direct {p1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lio/src/dcloud/adapter/DCloudBaseActivity$b$b;->a:Lio/src/dcloud/adapter/DCloudBaseActivity$b;

    .line 17
    iget-object v2, v2, Lio/src/dcloud/adapter/DCloudBaseActivity$b;->b:Lio/src/dcloud/adapter/DCloudBaseActivity;

    invoke-static {v2}, Lio/src/dcloud/adapter/DCloudBaseActivity;->access$300(Lio/src/dcloud/adapter/DCloudBaseActivity;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "debugging_info"

    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v2, p0, Lio/src/dcloud/adapter/DCloudBaseActivity$b$b;->a:Lio/src/dcloud/adapter/DCloudBaseActivity$b;

    .line 18
    iget-object v2, v2, Lio/src/dcloud/adapter/DCloudBaseActivity$b;->b:Lio/src/dcloud/adapter/DCloudBaseActivity;

    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getApplication()Landroid/app/Application;

    move-result-object v2

    invoke-static {v2}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroidx/localbroadcastmanager/content/LocalBroadcastManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroidx/localbroadcastmanager/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    new-array p1, v1, [Ljava/lang/Class;

    .line 19
    const-class v2, Landroid/app/Application;

    aput-object v2, p1, p2

    const-class v2, Ljava/lang/String;

    aput-object v2, p1, v0

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v2, p0, Lio/src/dcloud/adapter/DCloudBaseActivity$b$b;->a:Lio/src/dcloud/adapter/DCloudBaseActivity$b;

    iget-object v2, v2, Lio/src/dcloud/adapter/DCloudBaseActivity$b;->b:Lio/src/dcloud/adapter/DCloudBaseActivity;

    .line 21
    invoke-virtual {v2}, Landroidx/appcompat/app/AppCompatActivity;->getApplication()Landroid/app/Application;

    move-result-object v2

    aput-object v2, v1, p2

    iget-object p2, p0, Lio/src/dcloud/adapter/DCloudBaseActivity$b$b;->a:Lio/src/dcloud/adapter/DCloudBaseActivity$b;

    iget-object p2, p2, Lio/src/dcloud/adapter/DCloudBaseActivity$b;->b:Lio/src/dcloud/adapter/DCloudBaseActivity;

    invoke-static {p2}, Lio/src/dcloud/adapter/DCloudBaseActivity;->access$300(Lio/src/dcloud/adapter/DCloudBaseActivity;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v0

    const-string p2, "initDebugEnvironment"

    const/4 v0, 0x0

    const-string v2, "io.dcloud.feature.weex.WeexDevtoolImpl"

    .line 22
    invoke-static {v2, p2, v0, p1, v1}, Lio/dcloud/common/adapter/util/PlatformUtil;->invokeMethod(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lio/src/dcloud/adapter/DCloudBaseActivity$b$b;->a:Lio/src/dcloud/adapter/DCloudBaseActivity$b;

    .line 23
    iget-object p1, p1, Lio/src/dcloud/adapter/DCloudBaseActivity$b;->b:Lio/src/dcloud/adapter/DCloudBaseActivity;

    invoke-virtual {p1}, Landroidx/appcompat/app/AppCompatActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object v0, p0, Lio/src/dcloud/adapter/DCloudBaseActivity$b$b;->a:Lio/src/dcloud/adapter/DCloudBaseActivity$b;

    .line 24
    iget-object v0, v0, Lio/src/dcloud/adapter/DCloudBaseActivity$b;->b:Lio/src/dcloud/adapter/DCloudBaseActivity;

    invoke-virtual {v0}, Landroidx/appcompat/app/AppCompatActivity;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 25
    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    .line 26
    invoke-static {p1}, Landroid/content/Intent;->makeRestartActivityTask(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p1

    iget-object v0, p0, Lio/src/dcloud/adapter/DCloudBaseActivity$b$b;->a:Lio/src/dcloud/adapter/DCloudBaseActivity$b;

    .line 27
    iget-object v0, v0, Lio/src/dcloud/adapter/DCloudBaseActivity$b;->b:Lio/src/dcloud/adapter/DCloudBaseActivity;

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/AppCompatActivity;->startActivity(Landroid/content/Intent;)V

    .line 28
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/Runtime;->exit(I)V

    :goto_0
    return-void
.end method

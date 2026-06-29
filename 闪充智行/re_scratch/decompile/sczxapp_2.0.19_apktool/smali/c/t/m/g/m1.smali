.class public Lc/t/m/g/m1;
.super Ljava/lang/Object;
.source "TML"


# instance fields
.field public a:Landroid/content/Context;

.field public b:Ljava/lang/String;

.field public final c:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field public d:Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "com.mdid.msa"

    .line 2
    iput-object v0, p0, Lc/t/m/g/m1;->b:Ljava/lang/String;

    .line 70
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/m1;->c:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 71
    new-instance v0, Lc/t/m/g/m1$a;

    invoke-direct {v0, p0}, Lc/t/m/g/m1$a;-><init>(Lc/t/m/g/m1;)V

    iput-object v0, p0, Lc/t/m/g/m1;->d:Landroid/content/ServiceConnection;

    .line 72
    iput-object p1, p0, Lc/t/m/g/m1;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final a()I
    .locals 4

    const/4 v0, 0x0

    .line 1
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/m1;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lc/t/m/g/m1;->b:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    move-exception v1

    const-string v2, "ZTEDeviceIDHelper"

    const-string v3, "checkService"

    .line 4
    invoke-static {v2, v3, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method public a(Lc/t/m/g/d1$b;)V
    .locals 6

    const-string v0, "getID"

    const-string v1, "ZTEDeviceIDHelper"

    .line 19
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/m1;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    iget-object v3, p0, Lc/t/m/g/m1;->b:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    .line 21
    invoke-static {v1, v0, v2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 23
    :goto_0
    iget-object v2, p0, Lc/t/m/g/m1;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 24
    invoke-virtual {p0, v2}, Lc/t/m/g/m1;->a(Ljava/lang/String;)V

    .line 26
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    const-string v4, "com.mdid.msa"

    const-string v5, "com.mdid.msa.service.MsaIdService"

    .line 27
    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v4, "com.bun.msa.action.bindto.service"

    .line 28
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v4, "com.bun.msa.param.pkgname"

    .line 29
    invoke-virtual {v3, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 30
    iget-object v2, p0, Lc/t/m/g/m1;->a:Landroid/content/Context;

    iget-object v4, p0, Lc/t/m/g/m1;->d:Landroid/content/ServiceConnection;

    const/4 v5, 0x1

    invoke-virtual {v2, v3, v4, v5}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 33
    :try_start_1
    iget-object v2, p0, Lc/t/m/g/m1;->c:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v2}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/IBinder;

    .line 34
    new-instance v3, Lc/t/m/g/t1;

    invoke-direct {v3, v2}, Lc/t/m/g/t1;-><init>(Landroid/os/IBinder;)V

    .line 35
    invoke-interface {v3}, Lc/t/m/g/u1;->d()Ljava/lang/String;

    move-result-object v2

    .line 36
    invoke-interface {v3}, Lc/t/m/g/u1;->b()Z

    move-result v3

    if-eqz p1, :cond_0

    .line 38
    invoke-interface {p1, v2, v3}, Lc/t/m/g/d1$b;->a(Ljava/lang/String;Z)V

    .line 41
    :cond_0
    iget-object p1, p0, Lc/t/m/g/m1;->a:Landroid/content/Context;

    iget-object v2, p0, Lc/t/m/g/m1;->d:Landroid/content/ServiceConnection;

    invoke-virtual {p1, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_1
    move-exception p1

    .line 43
    :try_start_2
    invoke-static {v1, v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 45
    :goto_1
    iget-object p1, p0, Lc/t/m/g/m1;->a:Landroid/content/Context;

    iget-object v0, p0, Lc/t/m/g/m1;->d:Landroid/content/ServiceConnection;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    goto :goto_3

    :goto_2
    iget-object v0, p0, Lc/t/m/g/m1;->a:Landroid/content/Context;

    iget-object v1, p0, Lc/t/m/g/m1;->d:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 46
    throw p1

    :cond_1
    :goto_3
    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 3

    .line 5
    invoke-virtual {p0}, Lc/t/m/g/m1;->a()I

    .line 8
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 9
    iget-object v1, p0, Lc/t/m/g/m1;->b:Ljava/lang/String;

    const-string v2, "com.mdid.msa.service.MsaKlService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.bun.msa.action.start.service"

    .line 10
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.bun.msa.param.pkgname"

    .line 11
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :try_start_0
    const-string p1, "com.bun.msa.param.runinset"

    const/4 v1, 0x1

    .line 13
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 14
    iget-object p1, p0, Lc/t/m/g/m1;->a:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    const-string v0, "ZTEDeviceIDHelper"

    const-string v1, "startMsaklServer"

    .line 18
    invoke-static {v0, v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

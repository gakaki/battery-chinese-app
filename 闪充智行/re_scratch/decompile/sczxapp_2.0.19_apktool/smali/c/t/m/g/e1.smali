.class public Lc/t/m/g/e1;
.super Ljava/lang/Object;
.source "TML"


# instance fields
.field public a:Landroid/content/Context;

.field public final b:Ljava/util/concurrent/LinkedBlockingQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/LinkedBlockingQueue<",
            "Landroid/os/IBinder;",
            ">;"
        }
    .end annotation
.end field

.field public c:Landroid/content/ServiceConnection;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/util/concurrent/LinkedBlockingQueue;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/e1;->b:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 40
    new-instance v0, Lc/t/m/g/e1$a;

    invoke-direct {v0, p0}, Lc/t/m/g/e1$a;-><init>(Lc/t/m/g/e1;)V

    iput-object v0, p0, Lc/t/m/g/e1;->c:Landroid/content/ServiceConnection;

    .line 41
    iput-object p1, p0, Lc/t/m/g/e1;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Lc/t/m/g/d1$b;)V
    .locals 6

    const-string v0, "com.huawei.hwid"

    const-string v1, "getID"

    const-string v2, "HWDeviceIDHelper"

    .line 1
    :try_start_0
    iget-object v3, p0, Lc/t/m/g/e1;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v0, v4}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v3

    .line 3
    invoke-static {v2, v1, v3}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 6
    :goto_0
    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.uodis.opendevice.OPENIDS_SERVICE"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 7
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 9
    iget-object v0, p0, Lc/t/m/g/e1;->a:Landroid/content/Context;

    iget-object v4, p0, Lc/t/m/g/e1;->c:Landroid/content/ServiceConnection;

    const/4 v5, 0x1

    invoke-virtual {v0, v3, v4, v5}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 12
    :try_start_1
    iget-object v0, p0, Lc/t/m/g/e1;->b:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 13
    new-instance v3, Lc/t/m/g/o1;

    iget-object v4, p0, Lc/t/m/g/e1;->a:Landroid/content/Context;

    invoke-direct {v3, v0, v4}, Lc/t/m/g/o1;-><init>(Landroid/os/IBinder;Landroid/content/Context;)V

    .line 14
    invoke-virtual {v3}, Lc/t/m/g/o1;->f()Ljava/lang/String;

    move-result-object v0

    .line 15
    invoke-virtual {v3}, Lc/t/m/g/o1;->e()Z

    .line 16
    invoke-virtual {v3}, Lc/t/m/g/o1;->g()Ljava/lang/String;

    .line 17
    invoke-virtual {p0}, Lc/t/m/g/e1;->a()Z

    move-result v3

    if-eqz p1, :cond_0

    .line 20
    invoke-interface {p1, v0, v3}, Lc/t/m/g/d1$b;->a(Ljava/lang/String;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 25
    :cond_0
    iget-object p1, p0, Lc/t/m/g/e1;->a:Landroid/content/Context;

    iget-object v0, p0, Lc/t/m/g/e1;->c:Landroid/content/ServiceConnection;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    goto :goto_2

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 26
    :try_start_2
    invoke-static {v2, v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 28
    iget-object p1, p0, Lc/t/m/g/e1;->a:Landroid/content/Context;

    iget-object v0, p0, Lc/t/m/g/e1;->c:Landroid/content/ServiceConnection;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    goto :goto_2

    :goto_1
    iget-object v0, p0, Lc/t/m/g/e1;->a:Landroid/content/Context;

    iget-object v1, p0, Lc/t/m/g/e1;->c:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 29
    throw p1

    :cond_1
    :goto_2
    return-void
.end method

.method public a()Z
    .locals 5

    const-string v0, "com.huawei.hwid"

    const/4 v1, 0x0

    .line 30
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/e1;->a:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 31
    invoke-virtual {v2, v0, v1}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 32
    new-instance v3, Landroid/content/Intent;

    const-string v4, "com.uodis.opendevice.OPENIDS_SERVICE"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 33
    invoke-virtual {v3, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 34
    invoke-virtual {v2, v3, v1}, Landroid/content/pm/PackageManager;->queryIntentServices(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    xor-int/lit8 v0, v0, 0x1

    return v0

    :catch_0
    return v1
.end method

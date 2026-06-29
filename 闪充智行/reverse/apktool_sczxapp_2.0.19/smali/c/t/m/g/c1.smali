.class public Lc/t/m/g/c1;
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

    iput-object v0, p0, Lc/t/m/g/c1;->b:Ljava/util/concurrent/LinkedBlockingQueue;

    .line 45
    new-instance v0, Lc/t/m/g/c1$a;

    invoke-direct {v0, p0}, Lc/t/m/g/c1$a;-><init>(Lc/t/m/g/c1;)V

    iput-object v0, p0, Lc/t/m/g/c1;->c:Landroid/content/ServiceConnection;

    .line 46
    iput-object p1, p0, Lc/t/m/g/c1;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public a(Lc/t/m/g/d1$b;)V
    .locals 6

    const-string v0, "com.asus.msa.SupplementaryDID"

    const-string v1, "getID"

    const-string v2, "ASUSDeviceIDHelper"

    .line 1
    :try_start_0
    iget-object v3, p0, Lc/t/m/g/c1;->a:Landroid/content/Context;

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

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    const-string v4, "com.asus.msa.action.ACCESS_DID"

    .line 8
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 9
    new-instance v4, Landroid/content/ComponentName;

    const-string v5, "com.asus.msa.SupplementaryDID.SupplementaryDIDService"

    invoke-direct {v4, v0, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 13
    iget-object v0, p0, Lc/t/m/g/c1;->a:Landroid/content/Context;

    iget-object v4, p0, Lc/t/m/g/c1;->c:Landroid/content/ServiceConnection;

    const/4 v5, 0x1

    invoke-virtual {v0, v3, v4, v5}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 16
    :try_start_1
    iget-object v0, p0, Lc/t/m/g/c1;->b:Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/LinkedBlockingQueue;->take()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    .line 17
    new-instance v3, Lc/t/m/g/n1;

    invoke-direct {v3, v0}, Lc/t/m/g/n1;-><init>(Landroid/os/IBinder;)V

    .line 18
    invoke-virtual {v3}, Lc/t/m/g/n1;->e()Ljava/lang/String;

    move-result-object v0

    .line 19
    invoke-virtual {v3}, Lc/t/m/g/n1;->f()Z

    move-result v3

    if-eqz p1, :cond_0

    .line 22
    invoke-interface {p1, v0, v3}, Lc/t/m/g/d1$b;->a(Ljava/lang/String;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p1

    .line 25
    invoke-static {v2, v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    :goto_1
    return-void
.end method

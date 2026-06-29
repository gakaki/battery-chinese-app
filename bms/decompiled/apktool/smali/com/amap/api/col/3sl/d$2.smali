.class final Lcom/amap/api/col/3sl/d$2;
.super Ljava/lang/Object;
.source "AmapLocationManager.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/d;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/d;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/d;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/d$2;->a:Lcom/amap/api/col/3sl/d;

    .line 875
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 1

    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/d$2;->a:Lcom/amap/api/col/3sl/d;

    .line 885
    new-instance v0, Landroid/os/Messenger;

    invoke-direct {v0, p2}, Landroid/os/Messenger;-><init>(Landroid/os/IBinder;)V

    iput-object v0, p1, Lcom/amap/api/col/3sl/d;->m:Landroid/os/Messenger;

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$2;->a:Lcom/amap/api/col/3sl/d;

    const/4 p2, 0x1

    .line 886
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;Z)Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$2;->a:Lcom/amap/api/col/3sl/d;

    .line 887
    iput-boolean p2, p1, Lcom/amap/api/col/3sl/d;->v:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ALManager"

    const-string v0, "onServiceConnected"

    .line 892
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$2;->a:Lcom/amap/api/col/3sl/d;

    const/4 v0, 0x0

    .line 878
    iput-object v0, p1, Lcom/amap/api/col/3sl/d;->m:Landroid/os/Messenger;

    iget-object p1, p0, Lcom/amap/api/col/3sl/d$2;->a:Lcom/amap/api/col/3sl/d;

    const/4 v0, 0x0

    .line 879
    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/d;->a(Lcom/amap/api/col/3sl/d;Z)Z

    return-void
.end method

.class public Lc/t/m/g/g$a;
.super Landroid/content/BroadcastReceiver;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/g;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/g;


# direct methods
.method public constructor <init>(Lc/t/m/g/g;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/g$a;->a:Lc/t/m/g/g;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    const-string p1, "intent:"

    if-eqz p2, :cond_2

    .line 1
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string v0, "noConnectivity"

    const/4 v1, 0x0

    .line 5
    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 6
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    const-string v1, "DC_Pro"

    .line 7
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-nez v0, :cond_2

    .line 9
    iget-object p1, p0, Lc/t/m/g/g$a;->a:Lc/t/m/g/g;

    invoke-static {p1}, Lc/t/m/g/g;->a(Lc/t/m/g/g;)Landroid/os/Handler;

    move-result-object p1

    const/16 p2, 0x6b

    const-wide/16 v0, 0x3a98

    invoke-static {p1, p2, v0, v1}, Lc/t/m/g/n4;->a(Landroid/os/Handler;IJ)Z

    .line 10
    iget-object p1, p0, Lc/t/m/g/g$a;->a:Lc/t/m/g/g;

    invoke-static {p1}, Lc/t/m/g/g;->b(Lc/t/m/g/g;)Lc/t/m/g/i;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 11
    iget-object p1, p0, Lc/t/m/g/g$a;->a:Lc/t/m/g/g;

    invoke-static {p1}, Lc/t/m/g/g;->b(Lc/t/m/g/g;)Lc/t/m/g/i;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lc/t/m/g/i;->c(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

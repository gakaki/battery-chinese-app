.class public final Lc/t/m/g/l6;
.super Landroid/telephony/PhoneStateListener;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/l6$c;,
        Lc/t/m/g/l6$b;
    }
.end annotation


# instance fields
.field public volatile a:Z

.field public final b:Lc/t/m/g/v5;

.field public c:[B

.field public d:Landroid/telephony/CellLocation;

.field public e:Landroid/telephony/SignalStrength;

.field public f:Landroid/telephony/ServiceState;

.field public g:J

.field public h:Landroid/os/HandlerThread;

.field public i:Lc/t/m/g/l6$b;

.field public j:Lc/t/m/g/j7;


# direct methods
.method public constructor <init>(Lc/t/m/g/v5;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    const/4 v0, 0x0

    .line 2
    new-array v0, v0, [B

    iput-object v0, p0, Lc/t/m/g/l6;->c:[B

    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Lc/t/m/g/l6;->d:Landroid/telephony/CellLocation;

    .line 5
    iput-object v0, p0, Lc/t/m/g/l6;->e:Landroid/telephony/SignalStrength;

    .line 6
    iput-object v0, p0, Lc/t/m/g/l6;->f:Landroid/telephony/ServiceState;

    .line 14
    new-instance v0, Lc/t/m/g/j7;

    invoke-direct {v0}, Lc/t/m/g/j7;-><init>()V

    iput-object v0, p0, Lc/t/m/g/l6;->j:Lc/t/m/g/j7;

    .line 17
    iput-object p1, p0, Lc/t/m/g/l6;->b:Lc/t/m/g/v5;

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/l6;Landroid/telephony/CellLocation;)V
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lc/t/m/g/l6;->c(Landroid/telephony/CellLocation;)V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/l6;)[B
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/l6;->c:[B

    return-object p0
.end method

.method public static synthetic b(Lc/t/m/g/l6;)Lc/t/m/g/l6$b;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/l6;->i:Lc/t/m/g/l6$b;

    return-object p0
.end method

.method public static synthetic c(Lc/t/m/g/l6;)Lc/t/m/g/v5;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/l6;->b:Lc/t/m/g/v5;

    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 1

    const/4 v0, 0x0

    .line 28
    iput-object v0, p0, Lc/t/m/g/l6;->d:Landroid/telephony/CellLocation;

    .line 29
    iput-object v0, p0, Lc/t/m/g/l6;->e:Landroid/telephony/SignalStrength;

    .line 30
    iput-object v0, p0, Lc/t/m/g/l6;->f:Landroid/telephony/ServiceState;

    return-void
.end method

.method public final a(I)V
    .locals 3

    .line 23
    iget-object v0, p0, Lc/t/m/g/l6;->b:Lc/t/m/g/v5;

    invoke-virtual {v0}, Lc/t/m/g/v5;->h()Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 25
    :try_start_0
    invoke-virtual {v0, p0, p1}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 27
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "listenCellState: failed! flags="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "TxCellProvider"

    invoke-static {v1, p1, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public a(Landroid/os/Handler;)V
    .locals 2

    .line 3
    iget-boolean p1, p0, Lc/t/m/g/l6;->a:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    .line 6
    iput-boolean p1, p0, Lc/t/m/g/l6;->a:Z

    .line 8
    invoke-virtual {p0}, Lc/t/m/g/l6;->b()V

    .line 12
    iget-object p1, p0, Lc/t/m/g/l6;->j:Lc/t/m/g/j7;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lc/t/m/g/h7;->c:Z

    .line 13
    iget-object v1, p0, Lc/t/m/g/l6;->e:Landroid/telephony/SignalStrength;

    iput-object v1, p1, Lc/t/m/g/j7;->g:Landroid/telephony/SignalStrength;

    .line 14
    iget-object v1, p0, Lc/t/m/g/l6;->b:Lc/t/m/g/v5;

    invoke-static {v1, p1, v0}, Lc/t/m/g/e7;->a(Lc/t/m/g/v5;Lc/t/m/g/h7;Z)Lc/t/m/g/e7;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 16
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v0

    invoke-virtual {v0, p1}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    :cond_1
    const/16 p1, 0x111

    .line 19
    invoke-virtual {p0, p1}, Lc/t/m/g/l6;->a(I)V

    .line 22
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "TxCellProvider"

    const-string v0, "startup: state=[start]"

    invoke-static {p1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final a(Landroid/telephony/CellLocation;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 31
    :cond_0
    :try_start_0
    move-object v1, p1

    check-cast v1, Landroid/telephony/gsm/GsmCellLocation;

    .line 32
    invoke-virtual {v1}, Landroid/telephony/gsm/GsmCellLocation;->getCid()I

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Landroid/telephony/gsm/GsmCellLocation;->getLac()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_1

    return v0

    :catch_0
    nop

    .line 38
    :cond_1
    invoke-static {p1}, Lc/t/m/g/a8;->a(Landroid/telephony/CellLocation;)I

    move-result v1

    if-gez v1, :cond_2

    return v0

    .line 41
    :cond_2
    iget-object v1, p0, Lc/t/m/g/l6;->d:Landroid/telephony/CellLocation;

    invoke-static {v1, p1}, Lc/t/m/g/a8;->a(Landroid/telephony/CellLocation;Landroid/telephony/CellLocation;)Z

    move-result v1

    if-eqz v1, :cond_3

    return v0

    .line 45
    :cond_3
    invoke-virtual {p0, p1}, Lc/t/m/g/l6;->b(Landroid/telephony/CellLocation;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    return v0
.end method

.method public final b()V
    .locals 5

    .line 2
    iget-object v0, p0, Lc/t/m/g/l6;->c:[B

    monitor-enter v0

    .line 3
    :try_start_0
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "CellProvider"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lc/t/m/g/l6;->h:Landroid/os/HandlerThread;

    .line 4
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 5
    new-instance v1, Lc/t/m/g/l6$b;

    iget-object v2, p0, Lc/t/m/g/l6;->h:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Lc/t/m/g/l6$b;-><init>(Lc/t/m/g/l6;Landroid/os/Looper;Lc/t/m/g/l6$a;)V

    iput-object v1, p0, Lc/t/m/g/l6;->i:Lc/t/m/g/l6$b;

    const/4 v2, 0x0

    const-wide/16 v3, 0xbb8

    .line 8
    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 9
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final b(Landroid/telephony/CellLocation;)Z
    .locals 3

    .line 10
    iget-object p1, p0, Lc/t/m/g/l6;->j:Lc/t/m/g/j7;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lc/t/m/g/h7;->c:Z

    .line 11
    iget-object v1, p0, Lc/t/m/g/l6;->d:Landroid/telephony/CellLocation;

    iput-object v1, p1, Lc/t/m/g/j7;->f:Landroid/telephony/CellLocation;

    .line 12
    iget-object v1, p0, Lc/t/m/g/l6;->e:Landroid/telephony/SignalStrength;

    iput-object v1, p1, Lc/t/m/g/j7;->g:Landroid/telephony/SignalStrength;

    .line 13
    iget-object v1, p0, Lc/t/m/g/l6;->b:Lc/t/m/g/v5;

    const/4 v2, 0x0

    invoke-static {v1, p1, v2}, Lc/t/m/g/e7;->a(Lc/t/m/g/v5;Lc/t/m/g/h7;Z)Lc/t/m/g/e7;

    move-result-object p1

    if-nez p1, :cond_0

    return v0

    .line 18
    :cond_0
    invoke-static {p1}, Lc/t/m/g/a8;->a(Lc/t/m/g/e7;)Z

    move-result p1

    return p1
.end method

.method public final c()V
    .locals 7

    .line 3
    iget-boolean v0, p0, Lc/t/m/g/l6;->a:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 8
    :cond_0
    iget-object v0, p0, Lc/t/m/g/l6;->d:Landroid/telephony/CellLocation;

    if-nez v0, :cond_1

    :goto_0
    return-void

    .line 12
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 14
    iget-wide v2, p0, Lc/t/m/g/l6;->g:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v6, v2, v4

    if-lez v6, :cond_2

    .line 16
    iput-wide v0, p0, Lc/t/m/g/l6;->g:J

    .line 17
    invoke-virtual {p0}, Lc/t/m/g/l6;->d()V

    :cond_2
    return-void
.end method

.method public final c(Landroid/telephony/CellLocation;)V
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lc/t/m/g/l6;->onCellLocationChanged(Landroid/telephony/CellLocation;)V

    return-void
.end method

.method public final d()V
    .locals 4

    .line 1
    iget-object v0, p0, Lc/t/m/g/l6;->j:Lc/t/m/g/j7;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lc/t/m/g/h7;->c:Z

    .line 2
    iget-object v1, p0, Lc/t/m/g/l6;->d:Landroid/telephony/CellLocation;

    iput-object v1, v0, Lc/t/m/g/j7;->f:Landroid/telephony/CellLocation;

    .line 3
    iget-object v1, p0, Lc/t/m/g/l6;->e:Landroid/telephony/SignalStrength;

    iput-object v1, v0, Lc/t/m/g/j7;->g:Landroid/telephony/SignalStrength;

    .line 4
    iget-object v1, p0, Lc/t/m/g/l6;->b:Lc/t/m/g/v5;

    const/4 v2, 0x0

    invoke-static {v1, v0, v2}, Lc/t/m/g/e7;->a(Lc/t/m/g/v5;Lc/t/m/g/h7;Z)Lc/t/m/g/e7;

    move-result-object v0

    .line 13
    iget-object v1, p0, Lc/t/m/g/l6;->c:[B

    monitor-enter v1

    .line 14
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/l6;->i:Lc/t/m/g/l6$b;

    if-eqz v2, :cond_0

    if-eqz v0, :cond_0

    .line 15
    new-instance v2, Lc/t/m/g/l6$c;

    iget-object v3, p0, Lc/t/m/g/l6;->b:Lc/t/m/g/v5;

    invoke-direct {v2, v3}, Lc/t/m/g/l6$c;-><init>(Lc/t/m/g/v5;)V

    .line 16
    invoke-virtual {v2, v0}, Lc/t/m/g/l6$c;->a(Lc/t/m/g/e7;)V

    .line 17
    iget-object v0, p0, Lc/t/m/g/l6;->i:Lc/t/m/g/l6$b;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 19
    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public final e()V
    .locals 7

    .line 1
    iget-boolean v0, p0, Lc/t/m/g/l6;->a:Z

    if-nez v0, :cond_0

    return-void

    .line 7
    :cond_0
    iget-object v0, p0, Lc/t/m/g/l6;->f:Landroid/telephony/ServiceState;

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-nez v0, :cond_1

    goto :goto_0

    .line 9
    :cond_1
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    if-nez v0, :cond_2

    const/4 v0, 0x3

    goto :goto_1

    .line 11
    :cond_2
    iget-object v0, p0, Lc/t/m/g/l6;->f:Landroid/telephony/ServiceState;

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    if-ne v0, v2, :cond_3

    const/4 v0, 0x4

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, -0x1

    .line 17
    :goto_1
    iget-object v3, p0, Lc/t/m/g/l6;->b:Lc/t/m/g/v5;

    invoke-virtual {v3}, Lc/t/m/g/v5;->h()Landroid/telephony/TelephonyManager;

    move-result-object v3

    .line 20
    iget-object v4, p0, Lc/t/m/g/l6;->b:Lc/t/m/g/v5;

    iget-object v4, v4, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-static {v4}, Lc/t/m/g/a8;->a(Landroid/content/Context;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v3, :cond_4

    .line 22
    invoke-static {v3}, Lc/t/m/g/g5;->a(Landroid/telephony/TelephonyManager;)I

    move-result v3

    const/4 v6, 0x5

    if-ne v3, v6, :cond_4

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    :goto_2
    if-nez v4, :cond_6

    if-nez v2, :cond_5

    goto :goto_3

    :cond_5
    move v1, v0

    .line 28
    :cond_6
    :goto_3
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v0

    new-instance v2, Lc/t/m/g/l2;

    const/16 v3, 0x2ee3

    invoke-direct {v2, v3, v1}, Lc/t/m/g/l2;-><init>(II)V

    invoke-virtual {v0, v2}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    return-void
.end method

.method public f()V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lc/t/m/g/l6;->a:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 4
    iput-boolean v0, p0, Lc/t/m/g/l6;->a:Z

    .line 6
    invoke-virtual {p0, v0}, Lc/t/m/g/l6;->a(I)V

    .line 7
    iget-object v0, p0, Lc/t/m/g/l6;->c:[B

    monitor-enter v0

    .line 8
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/l6;->i:Lc/t/m/g/l6$b;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 9
    invoke-virtual {v1}, Lc/t/m/g/l6$b;->a()V

    .line 10
    iget-object v1, p0, Lc/t/m/g/l6;->i:Lc/t/m/g/l6$b;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 11
    iput-object v2, p0, Lc/t/m/g/l6;->i:Lc/t/m/g/l6$b;

    .line 13
    :cond_1
    iget-object v1, p0, Lc/t/m/g/l6;->h:Landroid/os/HandlerThread;

    if-eqz v1, :cond_2

    .line 14
    invoke-virtual {v1}, Landroid/os/HandlerThread;->quit()Z

    .line 15
    iput-object v2, p0, Lc/t/m/g/l6;->h:Landroid/os/HandlerThread;

    .line 17
    :cond_2
    invoke-virtual {p0}, Lc/t/m/g/l6;->a()V

    const-wide/16 v1, 0x0

    .line 18
    iput-wide v1, p0, Lc/t/m/g/l6;->g:J

    .line 19
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "TxCellProvider"

    const-string v1, "shutdown: state=[shutdown]"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void

    :catchall_0
    move-exception v1

    .line 22
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public onCellLocationChanged(Landroid/telephony/CellLocation;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/telephony/PhoneStateListener;->onCellLocationChanged(Landroid/telephony/CellLocation;)V

    .line 2
    invoke-virtual {p0, p1}, Lc/t/m/g/l6;->a(Landroid/telephony/CellLocation;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 6
    iput-object p1, p0, Lc/t/m/g/l6;->d:Landroid/telephony/CellLocation;

    .line 7
    invoke-virtual {p0}, Lc/t/m/g/l6;->c()V

    return-void

    .line 9
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onCellLocationChanged: illegal cell or same cell "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TxCellProvider"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/telephony/PhoneStateListener;->onServiceStateChanged(Landroid/telephony/ServiceState;)V

    if-nez p1, :cond_0

    goto :goto_0

    .line 5
    :cond_0
    iget-object v0, p0, Lc/t/m/g/l6;->f:Landroid/telephony/ServiceState;

    if-eqz v0, :cond_2

    .line 7
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    if-eq v0, v1, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    return-void

    .line 8
    :cond_2
    :goto_1
    iput-object p1, p0, Lc/t/m/g/l6;->f:Landroid/telephony/ServiceState;

    .line 9
    invoke-virtual {p0}, Lc/t/m/g/l6;->e()V

    return-void
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/telephony/PhoneStateListener;->onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V

    if-nez p1, :cond_0

    goto :goto_0

    .line 6
    :cond_0
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/l6;->e:Landroid/telephony/SignalStrength;

    .line 7
    iget-object v1, p0, Lc/t/m/g/l6;->b:Lc/t/m/g/v5;

    invoke-virtual {v1}, Lc/t/m/g/v5;->a()Lc/t/m/g/w5;

    move-result-object v1

    invoke-virtual {v1}, Lc/t/m/g/w5;->o()I

    move-result v1

    if-eqz v0, :cond_1

    .line 9
    invoke-static {v1, v0, p1}, Lc/t/m/g/a8;->a(ILandroid/telephony/SignalStrength;Landroid/telephony/SignalStrength;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 10
    :cond_1
    iput-object p1, p0, Lc/t/m/g/l6;->e:Landroid/telephony/SignalStrength;

    .line 11
    invoke-virtual {p0}, Lc/t/m/g/l6;->c()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 14
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TxCellProvider"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

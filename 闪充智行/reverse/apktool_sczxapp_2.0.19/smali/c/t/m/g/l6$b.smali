.class public final Lc/t/m/g/l6$b;
.super Landroid/os/Handler;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/l6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public volatile a:Z

.field public final synthetic b:Lc/t/m/g/l6;


# direct methods
.method public constructor <init>(Lc/t/m/g/l6;Landroid/os/Looper;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lc/t/m/g/l6$b;->b:Lc/t/m/g/l6;

    .line 3
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 p1, 0x0

    .line 4
    iput-boolean p1, p0, Lc/t/m/g/l6$b;->a:Z

    .line 8
    iput-boolean p1, p0, Lc/t/m/g/l6$b;->a:Z

    return-void
.end method

.method public synthetic constructor <init>(Lc/t/m/g/l6;Landroid/os/Looper;Lc/t/m/g/l6$a;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lc/t/m/g/l6$b;-><init>(Lc/t/m/g/l6;Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    const/4 v0, 0x1

    .line 1
    iput-boolean v0, p0, Lc/t/m/g/l6$b;->a:Z

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 2
    iget-object p1, p0, Lc/t/m/g/l6$b;->b:Lc/t/m/g/l6;

    iget-boolean p1, p1, Lc/t/m/g/l6;->a:Z

    if-nez p1, :cond_0

    return-void

    .line 5
    :cond_0
    iget-object p1, p0, Lc/t/m/g/l6$b;->b:Lc/t/m/g/l6;

    invoke-static {p1}, Lc/t/m/g/l6;->a(Lc/t/m/g/l6;)[B

    move-result-object p1

    monitor-enter p1

    .line 6
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/l6$b;->b:Lc/t/m/g/l6;

    invoke-static {v0}, Lc/t/m/g/l6;->b(Lc/t/m/g/l6;)Lc/t/m/g/l6$b;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lc/t/m/g/l6$b;->a:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    const-wide/32 v1, 0x88b8

    .line 7
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 9
    :cond_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    iget-object p1, p0, Lc/t/m/g/l6$b;->b:Lc/t/m/g/l6;

    invoke-static {p1}, Lc/t/m/g/l6;->c(Lc/t/m/g/l6;)Lc/t/m/g/v5;

    move-result-object p1

    invoke-static {p1}, Lc/t/m/g/a8;->b(Lc/t/m/g/v5;)Landroid/telephony/CellLocation;

    move-result-object p1

    .line 12
    iget-object v0, p0, Lc/t/m/g/l6$b;->b:Lc/t/m/g/l6;

    invoke-static {v0, p1}, Lc/t/m/g/l6;->a(Lc/t/m/g/l6;Landroid/telephony/CellLocation;)V

    return-void

    :catchall_0
    move-exception v0

    .line 13
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

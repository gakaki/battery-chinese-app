.class public Lc/t/m/g/x6$a;
.super Landroid/os/Handler;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/x6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/x6;


# direct methods
.method public constructor <init>(Lc/t/m/g/x6;Landroid/os/Looper;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/x6$a;->a:Lc/t/m/g/x6;

    .line 2
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/os/Message;)V
    .locals 4

    .line 1
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x3e9

    const/16 v1, 0x3eb

    if-eq p1, v0, :cond_1

    if-eq p1, v1, :cond_0

    goto :goto_0

    .line 8
    :cond_0
    iget-object p1, p0, Lc/t/m/g/x6$a;->a:Lc/t/m/g/x6;

    const/16 v0, 0x65

    invoke-virtual {p1, v0}, Lc/t/m/g/x6;->a(I)V

    .line 9
    iget-object p1, p0, Lc/t/m/g/x6$a;->a:Lc/t/m/g/x6;

    const/16 v0, 0x66

    invoke-virtual {p1, v0}, Lc/t/m/g/x6;->a(I)V

    .line 11
    iget-object p1, p0, Lc/t/m/g/x6$a;->a:Lc/t/m/g/x6;

    invoke-static {p1}, Lc/t/m/g/x6;->a(Lc/t/m/g/x6;)Lc/t/m/g/x6$a;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lc/t/m/g/x6$a;->a:Lc/t/m/g/x6;

    invoke-static {p1}, Lc/t/m/g/x6;->b(Lc/t/m/g/x6;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 12
    iget-object p1, p0, Lc/t/m/g/x6$a;->a:Lc/t/m/g/x6;

    invoke-static {p1}, Lc/t/m/g/x6;->a(Lc/t/m/g/x6;)Lc/t/m/g/x6$a;

    move-result-object p1

    const-wide/16 v2, 0x7530

    invoke-virtual {p1, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void

    .line 13
    :cond_1
    iget-object p1, p0, Lc/t/m/g/x6$a;->a:Lc/t/m/g/x6;

    invoke-static {p1}, Lc/t/m/g/x6;->a(Lc/t/m/g/x6;)Lc/t/m/g/x6$a;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 14
    iget-object p1, p0, Lc/t/m/g/x6$a;->a:Lc/t/m/g/x6;

    invoke-static {p1}, Lc/t/m/g/x6;->a(Lc/t/m/g/x6;)Lc/t/m/g/x6$a;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_2
    :goto_0
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    .line 3
    :try_start_0
    invoke-virtual {p0, p1}, Lc/t/m/g/x6$a;->a(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxThreadPoolManger"

    const-string v1, ""

    invoke-static {v0, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

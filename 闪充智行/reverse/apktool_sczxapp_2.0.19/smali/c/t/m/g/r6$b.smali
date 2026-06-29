.class public final Lc/t/m/g/r6$b;
.super Landroid/os/Handler;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/r6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public volatile a:Z

.field public final synthetic b:Lc/t/m/g/r6;


# direct methods
.method public constructor <init>(Lc/t/m/g/r6;Landroid/os/Looper;)V
    .locals 0

    .line 2
    iput-object p1, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    .line 3
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 p1, 0x0

    .line 4
    iput-boolean p1, p0, Lc/t/m/g/r6$b;->a:Z

    .line 8
    iput-boolean p1, p0, Lc/t/m/g/r6$b;->a:Z

    return-void
.end method

.method public synthetic constructor <init>(Lc/t/m/g/r6;Landroid/os/Looper;Lc/t/m/g/r6$a;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lc/t/m/g/r6$b;-><init>(Lc/t/m/g/r6;Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    const/4 v0, 0x1

    .line 89
    iput-boolean v0, p0, Lc/t/m/g/r6$b;->a:Z

    return-void
.end method

.method public final a(Landroid/os/Message;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    iget-boolean v0, v0, Lc/t/m/g/r6;->a:Z

    if-eqz v0, :cond_10

    iget-boolean v0, p0, Lc/t/m/g/r6$b;->a:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 4
    :cond_0
    iget v0, p1, Landroid/os/Message;->what:I

    const-string v1, "CellPrivcay"

    const-string v2, "TxNewCellProvider"

    const-string v3, "handleMessage(MSG_ID_CELL_TIMER_REQUEST),ThreadName = "

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_3

    .line 42
    :pswitch_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    .line 43
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_1

    const-string v0, "recive msg,request cell update"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    :cond_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ",onCellInfo: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_2

    const-string v3, "null"

    goto :goto_0

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "size:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    if-eqz p1, :cond_9

    .line 45
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_4

    goto :goto_1

    .line 49
    :cond_4
    iget-object v0, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v0}, Lc/t/m/g/r6;->i(Lc/t/m/g/r6;)Lc/t/m/g/i7;

    move-result-object v0

    const/4 v3, 0x1

    iput-boolean v3, v0, Lc/t/m/g/h7;->c:Z

    .line 50
    iget-object v0, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v0}, Lc/t/m/g/r6;->i(Lc/t/m/g/r6;)Lc/t/m/g/i7;

    move-result-object v0

    iput-object p1, v0, Lc/t/m/g/i7;->f:Ljava/util/List;

    .line 51
    sget-boolean p1, Lc/t/m/g/r6;->o:Z

    if-eqz p1, :cond_5

    const-string p1, "recive msg,request cell update, get cellinfos"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 52
    :cond_5
    iget-object p1, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->h(Lc/t/m/g/r6;)Lc/t/m/g/v5;

    move-result-object p1

    iget-object v0, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v0}, Lc/t/m/g/r6;->i(Lc/t/m/g/r6;)Lc/t/m/g/i7;

    move-result-object v0

    invoke-static {p1, v0}, Lc/t/m/g/e7;->a(Lc/t/m/g/v5;Lc/t/m/g/h7;)Lc/t/m/g/e7;

    move-result-object p1

    .line 53
    invoke-virtual {p1}, Lc/t/m/g/e7;->j()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "handleMessage(MSG_ID_CELL_TIMER_REQUEST) "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_6

    const-string v0, "recive msg,request cell update, get cellinfos, valid"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 56
    :cond_6
    iget-object v0, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v0, p1}, Lc/t/m/g/r6;->c(Lc/t/m/g/r6;Lc/t/m/g/e7;)Lc/t/m/g/e7;

    .line 57
    iget-object p1, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    const/4 v0, 0x3

    invoke-static {p1, v0}, Lc/t/m/g/r6;->a(Lc/t/m/g/r6;I)V

    return-void

    .line 59
    :cond_7
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_8

    const-string v0, "recive msg,request cell update, get cellinfos, invalid"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "handleMessage(MSG_ID_CELL_TIMER_REQUEST) invalid cell. "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 61
    :cond_9
    :goto_1
    sget-boolean p1, Lc/t/m/g/r6;->o:Z

    if-eqz p1, :cond_10

    const-string p1, "recive msg,request cell update, cellinfos is invalid"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 62
    :pswitch_1
    iget-object p1, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->e(Lc/t/m/g/r6;)Lc/t/m/g/r6$b;

    move-result-object p1

    const/16 v0, 0x2714

    invoke-static {p1, v0}, Lc/t/m/g/n4;->a(Landroid/os/Handler;I)V

    .line 64
    :try_start_0
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt p1, v4, :cond_c

    .line 65
    sget-boolean p1, Lc/t/m/g/r6;->o:Z

    if-eqz p1, :cond_a

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    :cond_a
    sget-boolean p1, Lc/t/m/g/r6;->o:Z

    if-eqz p1, :cond_b

    const-string p1, "requestCellInfoUpdate"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    :cond_b
    iget-object p1, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->h(Lc/t/m/g/r6;)Lc/t/m/g/v5;

    move-result-object p1

    invoke-virtual {p1}, Lc/t/m/g/v5;->h()Landroid/telephony/TelephonyManager;

    move-result-object p1

    sget-object v1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v3, Lc/t/m/g/r6$b$a;

    invoke-direct {v3, p0}, Lc/t/m/g/r6$b$a;-><init>(Lc/t/m/g/r6$b;)V

    invoke-static {p1, v1, v3}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/telephony/TelephonyManager;Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyManager$CellInfoCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 76
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_c

    const-string v1, "MSG_ID_CELL_TIMER_REQUEST"

    invoke-static {v2, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 78
    :cond_c
    :goto_2
    iget-object p1, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->e(Lc/t/m/g/r6;)Lc/t/m/g/r6$b;

    move-result-object p1

    const-wide/16 v1, 0x7530

    invoke-static {p1, v0, v1, v2}, Lc/t/m/g/n4;->a(Landroid/os/Handler;IJ)Z

    return-void

    .line 79
    :pswitch_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_d

    const-string p1, "MSG_ID_CELL_RETRY\uff0ccell access retry"

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    :cond_d
    invoke-virtual {p0}, Lc/t/m/g/r6$b;->b()V

    return-void

    .line 81
    :pswitch_3
    iget-object p1, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->e(Lc/t/m/g/r6;)Lc/t/m/g/r6$b;

    move-result-object p1

    const/16 v0, 0x2712

    invoke-static {p1, v0}, Lc/t/m/g/n4;->a(Landroid/os/Handler;I)V

    .line 82
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_e

    const-string p1, "MSG_ID_CELL_TIMER\uff0ccell access 30s timed"

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    :cond_e
    invoke-virtual {p0}, Lc/t/m/g/r6$b;->b()V

    .line 84
    iget-object p1, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->f(Lc/t/m/g/r6;)Lc/t/m/g/e7;

    move-result-object p1

    if-nez p1, :cond_f

    iget-object p1, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->g(Lc/t/m/g/r6;)Lc/t/m/g/e7;

    move-result-object p1

    if-nez p1, :cond_f

    const-string p1, "MSG_ID_CELL_TIMER\uff0cretry to access cell info"

    .line 85
    invoke-static {v2, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 86
    iget-object p1, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->e(Lc/t/m/g/r6;)Lc/t/m/g/r6$b;

    move-result-object p1

    const/16 v1, 0x2713

    const-wide/16 v2, 0x7d0

    invoke-static {p1, v1, v2, v3}, Lc/t/m/g/n4;->a(Landroid/os/Handler;IJ)Z

    .line 88
    :cond_f
    iget-object p1, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->e(Lc/t/m/g/r6;)Lc/t/m/g/r6$b;

    move-result-object p1

    const-wide/32 v1, 0x88b8

    invoke-static {p1, v0, v1, v2}, Lc/t/m/g/n4;->a(Landroid/os/Handler;IJ)Z

    :cond_10
    :goto_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x2712
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b()V
    .locals 8

    const-string v0, "tryUpdateCellInfoAndCellLoc, timer notify"

    .line 1
    const-string v1, "TxNewCellProvider"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v0}, Lc/t/m/g/r6;->j(Lc/t/m/g/r6;)Lc/t/m/g/e7;

    move-result-object v0

    if-eqz v0, :cond_0

    const-wide/16 v2, 0x3a98

    .line 3
    invoke-virtual {v0, v2, v3}, Lc/t/m/g/e7;->a(J)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "tryUpdateCellInfoAndCellLoc, mTencentCellinfo is not null && is fresh"

    .line 4
    invoke-static {v1, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 7
    :cond_0
    iget-object v0, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v0}, Lc/t/m/g/r6;->h(Lc/t/m/g/r6;)Lc/t/m/g/v5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/v5;->h()Landroid/telephony/TelephonyManager;

    move-result-object v0

    if-nez v0, :cond_1

    const-string v0, "tryUpdateCellInfoAndCellLoc, mcellinfo is null or isFresh"

    .line 8
    invoke-static {v1, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 14
    :cond_1
    iget-object v0, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v0}, Lc/t/m/g/r6;->i(Lc/t/m/g/r6;)Lc/t/m/g/i7;

    move-result-object v0

    const/4 v2, 0x0

    iput-boolean v2, v0, Lc/t/m/g/h7;->c:Z

    .line 15
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    const-string v3, "CellPrivcay"

    if-eqz v0, :cond_2

    const-string v0, "tryUpdateCellInfoAndCellLoc, getCellInfos"

    invoke-static {v3, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    :cond_2
    iget-object v0, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v0}, Lc/t/m/g/r6;->h(Lc/t/m/g/r6;)Lc/t/m/g/v5;

    move-result-object v0

    iget-object v4, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v4}, Lc/t/m/g/r6;->i(Lc/t/m/g/r6;)Lc/t/m/g/i7;

    move-result-object v4

    invoke-static {v0, v4}, Lc/t/m/g/e7;->a(Lc/t/m/g/v5;Lc/t/m/g/h7;)Lc/t/m/g/e7;

    move-result-object v0

    .line 17
    sget-boolean v4, Lc/t/m/g/r6;->o:Z

    const-string v5, "tryUpdateCellInfoAndCellLoc, cellinfo hash: "

    if-eqz v4, :cond_3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    :cond_3
    invoke-virtual {v0}, Lc/t/m/g/e7;->j()Z

    move-result v4

    const/4 v6, 0x1

    if-eqz v4, :cond_6

    iget-object v4, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v4}, Lc/t/m/g/r6;->g(Lc/t/m/g/r6;)Lc/t/m/g/e7;

    move-result-object v4

    invoke-virtual {v0, v4}, Lc/t/m/g/e7;->b(Lc/t/m/g/e7;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 20
    sget-boolean v4, Lc/t/m/g/r6;->o:Z

    if-eqz v4, :cond_4

    const-string v4, "tryUpdateCellInfoAndCellLoc, cellinfo valid and not same to last"

    invoke-static {v3, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :cond_4
    iget-object v4, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v4, v0}, Lc/t/m/g/r6;->c(Lc/t/m/g/r6;Lc/t/m/g/e7;)Lc/t/m/g/e7;

    .line 23
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_5

    const-string v0, "tryUpdateCellInfoAndCellLoc, update mLastCellInfo, isUpdated: true"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    const/4 v0, 0x1

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    .line 26
    :goto_0
    iget-object v4, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v4}, Lc/t/m/g/r6;->k(Lc/t/m/g/r6;)Lc/t/m/g/j7;

    move-result-object v4

    iput-boolean v2, v4, Lc/t/m/g/h7;->c:Z

    .line 27
    iget-object v2, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v2}, Lc/t/m/g/r6;->k(Lc/t/m/g/r6;)Lc/t/m/g/j7;

    move-result-object v2

    iget-object v4, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v4}, Lc/t/m/g/r6;->a(Lc/t/m/g/r6;)Landroid/telephony/SignalStrength;

    move-result-object v4

    iput-object v4, v2, Lc/t/m/g/j7;->g:Landroid/telephony/SignalStrength;

    .line 28
    sget-boolean v2, Lc/t/m/g/r6;->o:Z

    if-eqz v2, :cond_7

    const-string v2, "tryUpdateCellInfoAndCellLoc, getCellLocation"

    invoke-static {v3, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 29
    :cond_7
    iget-object v2, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v2}, Lc/t/m/g/r6;->h(Lc/t/m/g/r6;)Lc/t/m/g/v5;

    move-result-object v2

    iget-object v4, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v4}, Lc/t/m/g/r6;->k(Lc/t/m/g/r6;)Lc/t/m/g/j7;

    move-result-object v4

    iget-object v7, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v7}, Lc/t/m/g/r6;->b(Lc/t/m/g/r6;)Z

    move-result v7

    invoke-static {v2, v4, v7}, Lc/t/m/g/e7;->a(Lc/t/m/g/v5;Lc/t/m/g/h7;Z)Lc/t/m/g/e7;

    move-result-object v2

    .line 30
    iget-object v4, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v4, v2}, Lc/t/m/g/r6;->a(Lc/t/m/g/r6;Lc/t/m/g/e7;)Lc/t/m/g/e7;

    .line 31
    sget-boolean v4, Lc/t/m/g/r6;->o:Z

    if-eqz v4, :cond_8

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    if-eqz v2, :cond_a

    .line 32
    invoke-virtual {v2}, Lc/t/m/g/e7;->j()Z

    move-result v4

    if-eqz v4, :cond_a

    iget-object v4, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v4}, Lc/t/m/g/r6;->f(Lc/t/m/g/r6;)Lc/t/m/g/e7;

    move-result-object v4

    invoke-virtual {v2, v4}, Lc/t/m/g/e7;->b(Lc/t/m/g/e7;)Z

    move-result v4

    if-nez v4, :cond_a

    .line 35
    iget-object v0, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    invoke-static {v0, v2}, Lc/t/m/g/r6;->b(Lc/t/m/g/r6;Lc/t/m/g/e7;)Lc/t/m/g/e7;

    .line 36
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_9

    const-string v0, "tryUpdateCellInfoAndCellLoc, cellLocation valid and not same to last"

    invoke-static {v3, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    :cond_9
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_b

    const-string v0, "tryUpdateCellInfoAndCellLoc, update mLastCellLocInfo, isUpdated: true"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_a
    move v6, v0

    .line 40
    :cond_b
    :goto_1
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    const-string v2, "tryUpdateCellInfoAndCellLoc, isUpdated: "

    if-eqz v0, :cond_c

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    :cond_c
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_d

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    if-eqz v6, :cond_e

    .line 43
    iget-object v0, p0, Lc/t/m/g/r6$b;->b:Lc/t/m/g/r6;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lc/t/m/g/r6;->a(Lc/t/m/g/r6;I)V

    :cond_e
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Lc/t/m/g/r6$b;->a(Landroid/os/Message;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxNewCellProvider"

    const-string v1, "handle message error."

    invoke-static {v0, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

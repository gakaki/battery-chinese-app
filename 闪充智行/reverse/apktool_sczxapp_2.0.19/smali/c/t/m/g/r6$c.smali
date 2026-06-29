.class public final Lc/t/m/g/r6$c;
.super Landroid/telephony/PhoneStateListener;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/r6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/r6;


# direct methods
.method public constructor <init>(Lc/t/m/g/r6;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    .line 2
    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    const/16 p1, 0x511

    .line 3
    invoke-virtual {p0, p1}, Lc/t/m/g/r6$c;->a(I)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 1

    const/4 v0, 0x0

    .line 5
    invoke-virtual {p0, v0}, Lc/t/m/g/r6$c;->a(I)V

    return-void
.end method

.method public final a(I)V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v0}, Lc/t/m/g/r6;->h(Lc/t/m/g/r6;)Lc/t/m/g/v5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/v5;->h()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    .line 2
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "cell"

    const-string v1, "lCS"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "listenCellState: failed! flags="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "TxNewCellProvider"

    invoke-static {v1, p1, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public onCellInfoChanged(Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "CellPrivcay"

    const-string v1, "TxNewCellProvider"

    if-eqz p1, :cond_5

    .line 1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 6
    :cond_0
    iget-object v2, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v2}, Lc/t/m/g/r6;->i(Lc/t/m/g/r6;)Lc/t/m/g/i7;

    move-result-object v2

    const/4 v3, 0x1

    iput-boolean v3, v2, Lc/t/m/g/h7;->c:Z

    .line 7
    iget-object v2, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v2}, Lc/t/m/g/r6;->i(Lc/t/m/g/r6;)Lc/t/m/g/i7;

    move-result-object v2

    iput-object p1, v2, Lc/t/m/g/i7;->f:Ljava/util/List;

    .line 8
    sget-boolean p1, Lc/t/m/g/r6;->o:Z

    if-eqz p1, :cond_1

    const-string p1, "lisen onCellInfoChanged"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_1
    iget-object p1, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->h(Lc/t/m/g/r6;)Lc/t/m/g/v5;

    move-result-object p1

    iget-object v2, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v2}, Lc/t/m/g/r6;->i(Lc/t/m/g/r6;)Lc/t/m/g/i7;

    move-result-object v2

    invoke-static {p1, v2}, Lc/t/m/g/e7;->a(Lc/t/m/g/v5;Lc/t/m/g/h7;)Lc/t/m/g/e7;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 11
    invoke-virtual {p1}, Lc/t/m/g/e7;->j()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 12
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onCellInfoChanged "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    sget-boolean v1, Lc/t/m/g/r6;->o:Z

    if-eqz v1, :cond_2

    const-string v1, "lisen onCellInfoChanged is valid"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    :cond_2
    iget-object v0, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v0, p1}, Lc/t/m/g/r6;->c(Lc/t/m/g/r6;Lc/t/m/g/e7;)Lc/t/m/g/e7;

    .line 15
    iget-object p1, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lc/t/m/g/r6;->a(Lc/t/m/g/r6;I)V

    return-void

    .line 17
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onCellInfoChanged invalid cell. "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_4
    const-string p1, "onCellInfoChanged cell info is null"

    .line 20
    invoke-static {v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 21
    :cond_5
    :goto_0
    sget-boolean p1, Lc/t/m/g/r6;->o:Z

    if-eqz p1, :cond_6

    const-string p1, "lisen onCellInfoChanged cellinfos is invalid"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    const-string p1, "onCellInfoChanged: null"

    .line 22
    invoke-static {v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCellLocationChanged(Landroid/telephony/CellLocation;)V
    .locals 4

    const-string v0, "TxNewCellProvider"

    if-nez p1, :cond_0

    const-string p1, "onCellLocationChanged: null"

    .line 1
    invoke-static {v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 4
    :cond_0
    iget-object p1, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->k(Lc/t/m/g/r6;)Lc/t/m/g/j7;

    move-result-object p1

    const/4 v1, 0x1

    iput-boolean v1, p1, Lc/t/m/g/h7;->c:Z

    .line 5
    iget-object p1, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->k(Lc/t/m/g/r6;)Lc/t/m/g/j7;

    move-result-object p1

    iget-object v2, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v2}, Lc/t/m/g/r6;->a(Lc/t/m/g/r6;)Landroid/telephony/SignalStrength;

    move-result-object v2

    iput-object v2, p1, Lc/t/m/g/j7;->g:Landroid/telephony/SignalStrength;

    .line 6
    iget-object p1, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->h(Lc/t/m/g/r6;)Lc/t/m/g/v5;

    move-result-object p1

    iget-object v2, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v2}, Lc/t/m/g/r6;->k(Lc/t/m/g/r6;)Lc/t/m/g/j7;

    move-result-object v2

    iget-object v3, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v3}, Lc/t/m/g/r6;->b(Lc/t/m/g/r6;)Z

    move-result v3

    invoke-static {p1, v2, v3}, Lc/t/m/g/e7;->a(Lc/t/m/g/v5;Lc/t/m/g/h7;Z)Lc/t/m/g/e7;

    move-result-object p1

    .line 7
    iget-object v2, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v2, p1}, Lc/t/m/g/r6;->a(Lc/t/m/g/r6;Lc/t/m/g/e7;)Lc/t/m/g/e7;

    if-eqz p1, :cond_1

    .line 8
    invoke-virtual {p1}, Lc/t/m/g/e7;->j()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 9
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "onCellLocationChanged "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    iget-object v0, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v0, p1}, Lc/t/m/g/r6;->b(Lc/t/m/g/r6;Lc/t/m/g/e7;)Lc/t/m/g/e7;

    .line 11
    iget-object p1, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {p1, v1}, Lc/t/m/g/r6;->a(Lc/t/m/g/r6;I)V

    return-void

    :cond_1
    const-string p1, "onCellLocationChanged invalid cell"

    .line 13
    invoke-static {v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Landroid/telephony/PhoneStateListener;->onServiceStateChanged(Landroid/telephony/ServiceState;)V

    if-nez p1, :cond_0

    goto :goto_0

    .line 6
    :cond_0
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v0}, Lc/t/m/g/r6;->c(Lc/t/m/g/r6;)Landroid/telephony/ServiceState;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 8
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    if-eq v0, v1, :cond_2

    .line 9
    :cond_1
    iget-object v0, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v0, p1}, Lc/t/m/g/r6;->a(Lc/t/m/g/r6;Landroid/telephony/ServiceState;)Landroid/telephony/ServiceState;

    .line 10
    iget-object p1, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {p1}, Lc/t/m/g/r6;->d(Lc/t/m/g/r6;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 13
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "TxNewCellProvider"

    const-string v1, "onServiceStateChanged error."

    invoke-static {v0, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/telephony/PhoneStateListener;->onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V

    .line 2
    iget-object v0, p0, Lc/t/m/g/r6$c;->a:Lc/t/m/g/r6;

    invoke-static {v0, p1}, Lc/t/m/g/r6;->a(Lc/t/m/g/r6;Landroid/telephony/SignalStrength;)Landroid/telephony/SignalStrength;

    return-void
.end method

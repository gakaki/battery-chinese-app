.class public final Lc/t/m/g/r6;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/r6$c;,
        Lc/t/m/g/r6$b;
    }
.end annotation


# static fields
.field public static final o:Z


# instance fields
.field public volatile a:Z

.field public final b:Lc/t/m/g/v5;

.field public c:Lc/t/m/g/e7;

.field public d:Landroid/telephony/ServiceState;

.field public e:Lc/t/m/g/e7;

.field public f:Lc/t/m/g/e7;

.field public g:Lc/t/m/g/e7;

.field public h:Landroid/os/HandlerThread;

.field public i:Lc/t/m/g/r6$b;

.field public j:Lc/t/m/g/r6$c;

.field public k:Landroid/telephony/SignalStrength;

.field public l:Lc/t/m/g/i7;

.field public m:Lc/t/m/g/j7;

.field public n:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    sput-boolean v0, Lc/t/m/g/r6;->o:Z

    return-void
.end method

.method public constructor <init>(Lc/t/m/g/v5;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lc/t/m/g/r6;->c:Lc/t/m/g/e7;

    .line 3
    iput-object v0, p0, Lc/t/m/g/r6;->d:Landroid/telephony/ServiceState;

    .line 4
    iput-object v0, p0, Lc/t/m/g/r6;->e:Lc/t/m/g/e7;

    .line 5
    iput-object v0, p0, Lc/t/m/g/r6;->f:Lc/t/m/g/e7;

    .line 6
    iput-object v0, p0, Lc/t/m/g/r6;->g:Lc/t/m/g/e7;

    .line 26
    new-instance v0, Lc/t/m/g/i7;

    invoke-direct {v0}, Lc/t/m/g/i7;-><init>()V

    iput-object v0, p0, Lc/t/m/g/r6;->l:Lc/t/m/g/i7;

    .line 27
    new-instance v0, Lc/t/m/g/j7;

    invoke-direct {v0}, Lc/t/m/g/j7;-><init>()V

    iput-object v0, p0, Lc/t/m/g/r6;->m:Lc/t/m/g/j7;

    const/4 v0, 0x1

    .line 32
    iput-boolean v0, p0, Lc/t/m/g/r6;->n:Z

    .line 35
    iput-object p1, p0, Lc/t/m/g/r6;->b:Lc/t/m/g/v5;

    const-wide/16 v0, 0x0

    .line 36
    sput-wide v0, Lc/t/m/g/m8;->b:J

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/r6;Landroid/telephony/ServiceState;)Landroid/telephony/ServiceState;
    .locals 0

    .line 5
    iput-object p1, p0, Lc/t/m/g/r6;->d:Landroid/telephony/ServiceState;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/r6;)Landroid/telephony/SignalStrength;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/r6;->k:Landroid/telephony/SignalStrength;

    return-object p0
.end method

.method public static synthetic a(Lc/t/m/g/r6;Landroid/telephony/SignalStrength;)Landroid/telephony/SignalStrength;
    .locals 0

    .line 2
    iput-object p1, p0, Lc/t/m/g/r6;->k:Landroid/telephony/SignalStrength;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/r6;Lc/t/m/g/e7;)Lc/t/m/g/e7;
    .locals 0

    .line 4
    iput-object p1, p0, Lc/t/m/g/r6;->g:Lc/t/m/g/e7;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/r6;Lc/t/m/g/r6$c;)Lc/t/m/g/r6$c;
    .locals 0

    .line 3
    iput-object p1, p0, Lc/t/m/g/r6;->j:Lc/t/m/g/r6$c;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/r6;I)V
    .locals 0

    .line 6
    invoke-virtual {p0, p1}, Lc/t/m/g/r6;->a(I)V

    return-void
.end method

.method public static synthetic b(Lc/t/m/g/r6;Lc/t/m/g/e7;)Lc/t/m/g/e7;
    .locals 0

    .line 2
    iput-object p1, p0, Lc/t/m/g/r6;->f:Lc/t/m/g/e7;

    return-object p1
.end method

.method public static synthetic b(Lc/t/m/g/r6;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lc/t/m/g/r6;->n:Z

    return p0
.end method

.method public static synthetic c(Lc/t/m/g/r6;)Landroid/telephony/ServiceState;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/r6;->d:Landroid/telephony/ServiceState;

    return-object p0
.end method

.method public static synthetic c(Lc/t/m/g/r6;Lc/t/m/g/e7;)Lc/t/m/g/e7;
    .locals 0

    .line 2
    iput-object p1, p0, Lc/t/m/g/r6;->e:Lc/t/m/g/e7;

    return-object p1
.end method

.method public static synthetic d(Lc/t/m/g/r6;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/r6;->a()V

    return-void
.end method

.method public static synthetic e(Lc/t/m/g/r6;)Lc/t/m/g/r6$b;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/r6;->i:Lc/t/m/g/r6$b;

    return-object p0
.end method

.method public static synthetic f(Lc/t/m/g/r6;)Lc/t/m/g/e7;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/r6;->f:Lc/t/m/g/e7;

    return-object p0
.end method

.method public static synthetic g(Lc/t/m/g/r6;)Lc/t/m/g/e7;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/r6;->e:Lc/t/m/g/e7;

    return-object p0
.end method

.method public static synthetic h(Lc/t/m/g/r6;)Lc/t/m/g/v5;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/r6;->b:Lc/t/m/g/v5;

    return-object p0
.end method

.method public static synthetic i(Lc/t/m/g/r6;)Lc/t/m/g/i7;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/r6;->l:Lc/t/m/g/i7;

    return-object p0
.end method

.method public static synthetic j(Lc/t/m/g/r6;)Lc/t/m/g/e7;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/r6;->c:Lc/t/m/g/e7;

    return-object p0
.end method

.method public static synthetic k(Lc/t/m/g/r6;)Lc/t/m/g/j7;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/r6;->m:Lc/t/m/g/j7;

    return-object p0
.end method


# virtual methods
.method public a(Lc/t/m/g/v5;)Lc/t/m/g/e7;
    .locals 4

    .line 47
    sget-boolean p1, Lc/t/m/g/r6;->o:Z

    const-string v0, "CellPrivcay"

    if-eqz p1, :cond_0

    const-string v1, "getLastCell, getcellinfos"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 48
    :cond_0
    iget-object v1, p0, Lc/t/m/g/r6;->l:Lc/t/m/g/i7;

    const/4 v2, 0x0

    iput-boolean v2, v1, Lc/t/m/g/h7;->c:Z

    .line 49
    iget-object v3, p0, Lc/t/m/g/r6;->b:Lc/t/m/g/v5;

    invoke-static {v3, v1}, Lc/t/m/g/e7;->a(Lc/t/m/g/v5;Lc/t/m/g/h7;)Lc/t/m/g/e7;

    move-result-object v1

    .line 50
    invoke-virtual {v1}, Lc/t/m/g/e7;->j()Z

    move-result v3

    if-nez v3, :cond_2

    .line 51
    iget-object v1, p0, Lc/t/m/g/r6;->m:Lc/t/m/g/j7;

    iput-boolean v2, v1, Lc/t/m/g/h7;->c:Z

    .line 52
    iget-object v2, p0, Lc/t/m/g/r6;->k:Landroid/telephony/SignalStrength;

    iput-object v2, v1, Lc/t/m/g/j7;->g:Landroid/telephony/SignalStrength;

    if-eqz p1, :cond_1

    .line 53
    const-string p1, "getLastCell, getCellLocation"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    :cond_1
    iget-object p1, p0, Lc/t/m/g/r6;->b:Lc/t/m/g/v5;

    iget-object v0, p0, Lc/t/m/g/r6;->m:Lc/t/m/g/j7;

    iget-boolean v1, p0, Lc/t/m/g/r6;->n:Z

    invoke-static {p1, v0, v1}, Lc/t/m/g/e7;->a(Lc/t/m/g/v5;Lc/t/m/g/h7;Z)Lc/t/m/g/e7;

    move-result-object p1

    return-object p1

    :cond_2
    return-object v1
.end method

.method public final a()V
    .locals 7

    .line 140
    iget-boolean v0, p0, Lc/t/m/g/r6;->a:Z

    if-nez v0, :cond_0

    return-void

    .line 146
    :cond_0
    iget-object v0, p0, Lc/t/m/g/r6;->d:Landroid/telephony/ServiceState;

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-nez v0, :cond_1

    goto :goto_0

    .line 149
    :cond_1
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v3

    if-nez v3, :cond_2

    const/4 v0, 0x3

    goto :goto_1

    .line 151
    :cond_2
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    if-ne v0, v2, :cond_3

    const/4 v0, 0x4

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v0, -0x1

    .line 157
    :goto_1
    iget-object v3, p0, Lc/t/m/g/r6;->b:Lc/t/m/g/v5;

    invoke-virtual {v3}, Lc/t/m/g/v5;->h()Landroid/telephony/TelephonyManager;

    move-result-object v3

    .line 160
    iget-object v4, p0, Lc/t/m/g/r6;->b:Lc/t/m/g/v5;

    iget-object v4, v4, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-static {v4}, Lc/t/m/g/a8;->a(Landroid/content/Context;)Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v3, :cond_4

    .line 162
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

    .line 168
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

.method public final declared-synchronized a(I)V
    .locals 8

    const-string v0, "TxCellInfoChange, source: "

    monitor-enter p0

    .line 65
    :try_start_0
    sget-boolean v1, Lc/t/m/g/r6;->o:Z

    if-eqz v1, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", 0-cellInfo, 1-cellLocation, 2-timerGet, 3-requestCellUpdate"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "TxNewCellProvider"

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    :cond_0
    iget-object v0, p0, Lc/t/m/g/r6;->e:Lc/t/m/g/e7;

    .line 68
    iget-object v2, p0, Lc/t/m/g/r6;->g:Lc/t/m/g/e7;

    invoke-virtual {p0, v0, v2}, Lc/t/m/g/r6;->a(Lc/t/m/g/e7;Lc/t/m/g/e7;)V

    .line 69
    iget-object v2, p0, Lc/t/m/g/r6;->f:Lc/t/m/g/e7;

    if-nez v0, :cond_1

    if-eqz v2, :cond_1

    .line 72
    invoke-static {v2}, Lc/t/m/g/e7;->a(Lc/t/m/g/e7;)Lc/t/m/g/e7;

    move-result-object v0

    if-eqz v1, :cond_8

    .line 73
    const-string v1, "TxNewCellProvider"

    const-string v2, "TxCellInfoChange moreFreshInfo is from lastCellLocInfo"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :cond_1
    if-eqz v0, :cond_2

    if-nez v2, :cond_2

    .line 75
    invoke-static {v0}, Lc/t/m/g/e7;->a(Lc/t/m/g/e7;)Lc/t/m/g/e7;

    move-result-object v0

    if-eqz v1, :cond_8

    .line 76
    const-string v1, "TxNewCellProvider"

    const-string v2, "TxCellInfoChange moreFreshInfo is from lastCellInfo"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_6

    if-eqz v2, :cond_6

    .line 79
    invoke-virtual {v0}, Lc/t/m/g/e7;->g()J

    move-result-wide v3

    invoke-virtual {v2}, Lc/t/m/g/e7;->g()J

    move-result-wide v5

    cmp-long v7, v3, v5

    if-lez v7, :cond_3

    .line 80
    invoke-static {v0}, Lc/t/m/g/e7;->a(Lc/t/m/g/e7;)Lc/t/m/g/e7;

    move-result-object v0

    .line 81
    invoke-virtual {v0}, Lc/t/m/g/e7;->e()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v1, :cond_8

    .line 82
    const-string v1, "TxNewCellProvider"

    const-string v2, "TxCellInfoChange moreFreshInfo is from lastCellInfo\uff0c lastCellLocInfo as neighbor"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 85
    :cond_3
    invoke-static {v2}, Lc/t/m/g/e7;->a(Lc/t/m/g/e7;)Lc/t/m/g/e7;

    move-result-object v1

    .line 86
    invoke-virtual {v1}, Lc/t/m/g/e7;->e()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    invoke-virtual {v0}, Lc/t/m/g/e7;->e()Ljava/util/List;

    move-result-object v0

    .line 88
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/e7;

    .line 89
    invoke-virtual {v1}, Lc/t/m/g/e7;->e()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 90
    :cond_4
    sget-boolean v0, Lc/t/m/g/r6;->o:Z

    if-eqz v0, :cond_5

    const-string v0, "TxNewCellProvider"

    const-string v2, "TxCellInfoChange moreFreshInfo is from lastCellLocInfo\uff0c lastCellInfo as neighbor"

    invoke-static {v0, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    move-object v0, v1

    goto :goto_1

    :cond_6
    if-nez v0, :cond_7

    if-nez v2, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    const/4 v0, 0x0

    .line 96
    :cond_8
    :goto_1
    :try_start_1
    iget-object v1, p0, Lc/t/m/g/r6;->c:Lc/t/m/g/e7;

    if-nez v1, :cond_9

    .line 99
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TxCellInfoChange First callback! source:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "info:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lc/t/m/g/e7;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "TxNewCellProvider"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    invoke-virtual {p0, v0}, Lc/t/m/g/r6;->a(Lc/t/m/g/e7;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    .line 104
    :cond_9
    :try_start_2
    iget-object v2, v1, Lc/t/m/g/e7;->u:Ljava/util/Set;

    iget-object v3, v0, Lc/t/m/g/e7;->u:Ljava/util/Set;

    invoke-interface {v2, v3}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 106
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "TxCellInfoChange cell size "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v1, Lc/t/m/g/e7;->t:Ljava/util/Set;

    .line 107
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " same :"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lc/t/m/g/e7;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "TxNewCellProvider"

    .line 108
    invoke-static {v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    .line 113
    :cond_a
    :try_start_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_b

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TxCellInfoChange src="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",info="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lc/t/m/g/e7;->k()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "CELL"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    :cond_b
    invoke-virtual {p0, v0}, Lc/t/m/g/r6;->a(Lc/t/m/g/e7;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p1
.end method

.method public a(Landroid/os/Handler;Z)V
    .locals 3

    .line 7
    iget-boolean v0, p0, Lc/t/m/g/r6;->a:Z

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    const-wide/16 v0, 0x0

    .line 10
    sput-wide v0, Lc/t/m/g/m8;->b:J

    .line 11
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "new_cell_provider"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lc/t/m/g/r6;->h:Landroid/os/HandlerThread;

    const/4 v1, 0x0

    .line 13
    :try_start_0
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 14
    new-instance v0, Lc/t/m/g/r6$b;

    iget-object v2, p0, Lc/t/m/g/r6;->h:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, p0, v2, v1}, Lc/t/m/g/r6$b;-><init>(Lc/t/m/g/r6;Landroid/os/Looper;Lc/t/m/g/r6$a;)V

    iput-object v0, p0, Lc/t/m/g/r6;->i:Lc/t/m/g/r6$b;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    if-eqz p1, :cond_1

    .line 19
    new-instance v0, Lc/t/m/g/r6$b;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {v0, p0, p1, v1}, Lc/t/m/g/r6$b;-><init>(Lc/t/m/g/r6;Landroid/os/Looper;Lc/t/m/g/r6$a;)V

    iput-object v0, p0, Lc/t/m/g/r6;->i:Lc/t/m/g/r6$b;

    .line 22
    :cond_1
    :goto_0
    iget-object p1, p0, Lc/t/m/g/r6;->l:Lc/t/m/g/i7;

    invoke-virtual {p1}, Lc/t/m/g/i7;->c()V

    .line 23
    iget-object p1, p0, Lc/t/m/g/r6;->m:Lc/t/m/g/j7;

    invoke-virtual {p1}, Lc/t/m/g/j7;->c()V

    const/4 p1, 0x1

    .line 25
    iput-boolean p1, p0, Lc/t/m/g/r6;->a:Z

    if-nez p2, :cond_3

    .line 29
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1d

    const/16 v0, 0x2712

    if-lt p1, p2, :cond_2

    .line 30
    iget-object p1, p0, Lc/t/m/g/r6;->i:Lc/t/m/g/r6$b;

    const/16 p2, 0x2714

    invoke-static {p1, p2}, Lc/t/m/g/n4;->b(Landroid/os/Handler;I)Z

    .line 31
    iget-object p1, p0, Lc/t/m/g/r6;->i:Lc/t/m/g/r6$b;

    const-wide/16 v1, 0x12c

    invoke-static {p1, v0, v1, v2}, Lc/t/m/g/n4;->a(Landroid/os/Handler;IJ)Z

    goto :goto_1

    .line 33
    :cond_2
    iget-object p1, p0, Lc/t/m/g/r6;->i:Lc/t/m/g/r6$b;

    invoke-static {p1, v0}, Lc/t/m/g/n4;->b(Landroid/os/Handler;I)Z

    .line 37
    :cond_3
    :goto_1
    iget-object p1, p0, Lc/t/m/g/r6;->i:Lc/t/m/g/r6$b;

    new-instance p2, Lc/t/m/g/r6$a;

    invoke-direct {p2, p0}, Lc/t/m/g/r6$a;-><init>(Lc/t/m/g/r6;)V

    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 43
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "TxNewCellProvider"

    const-string p2, "start up"

    invoke-static {p1, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_2
    return-void
.end method

.method public final a(Lc/t/m/g/e7;)V
    .locals 3

    const-string v0, "notifyListeners:"

    .line 55
    iget-boolean v1, p0, Lc/t/m/g/r6;->a:Z

    if-eqz v1, :cond_2

    if-eqz p1, :cond_2

    iget-object v1, p0, Lc/t/m/g/r6;->b:Lc/t/m/g/v5;

    if-nez v1, :cond_0

    goto :goto_0

    .line 59
    :cond_0
    monitor-enter p0

    .line 60
    :try_start_0
    iput-object p1, p0, Lc/t/m/g/r6;->c:Lc/t/m/g/e7;

    .line 61
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    const-string v1, "TxNewCellProvider"

    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    :cond_1
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v0

    invoke-virtual {v0, p1}, Lc/t/m/g/i2;->a(Lc/t/m/g/j2;)V

    .line 63
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    .line 64
    :cond_2
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "TxNewCellProvider"

    const-string v0, "notifyListeners, cellInfo is not valid"

    invoke-static {p1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public final a(Lc/t/m/g/e7;Lc/t/m/g/e7;)V
    .locals 11

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v0, "TxNewCellProvider"

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    if-eqz p2, :cond_3

    .line 115
    invoke-virtual {p1}, Lc/t/m/g/e7;->d()J

    move-result-wide v2

    invoke-virtual {p2}, Lc/t/m/g/e7;->d()J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xea60

    cmp-long v6, v2, v4

    if-lez v6, :cond_3

    .line 116
    :cond_1
    iget-object p2, p0, Lc/t/m/g/r6;->m:Lc/t/m/g/j7;

    iput-boolean v1, p2, Lc/t/m/g/h7;->c:Z

    .line 117
    iget-object v2, p0, Lc/t/m/g/r6;->k:Landroid/telephony/SignalStrength;

    iput-object v2, p2, Lc/t/m/g/j7;->g:Landroid/telephony/SignalStrength;

    .line 118
    iget-object v2, p0, Lc/t/m/g/r6;->b:Lc/t/m/g/v5;

    iget-boolean v3, p0, Lc/t/m/g/r6;->n:Z

    invoke-static {v2, p2, v3}, Lc/t/m/g/e7;->a(Lc/t/m/g/v5;Lc/t/m/g/h7;Z)Lc/t/m/g/e7;

    move-result-object p2

    .line 120
    invoke-virtual {p2}, Lc/t/m/g/e7;->j()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lc/t/m/g/r6;->f:Lc/t/m/g/e7;

    invoke-virtual {p2, v2}, Lc/t/m/g/e7;->b(Lc/t/m/g/e7;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 121
    iput-object p2, p0, Lc/t/m/g/r6;->f:Lc/t/m/g/e7;

    .line 123
    :cond_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, "get cellLoc for match"

    invoke-static {v0, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    :cond_3
    :try_start_0
    iget v2, p1, Lc/t/m/g/e7;->b:I

    iget v3, p2, Lc/t/m/g/e7;->b:I

    const-wide/16 v4, 0x0

    const/16 v6, 0xa

    if-ne v2, v3, :cond_4

    iget v2, p1, Lc/t/m/g/e7;->c:I

    iget v3, p2, Lc/t/m/g/e7;->c:I

    if-ne v2, v3, :cond_4

    iget v2, p1, Lc/t/m/g/e7;->d:I

    iget v3, p2, Lc/t/m/g/e7;->d:I

    if-ne v2, v3, :cond_4

    .line 127
    iput v6, p1, Lc/t/m/g/e7;->n:I

    .line 128
    iget-wide v2, p2, Lc/t/m/g/e7;->f:J

    cmp-long v7, v2, v4

    if-lez v7, :cond_4

    iget-wide v2, p1, Lc/t/m/g/e7;->f:J

    iget-wide v7, p2, Lc/t/m/g/e7;->f:J

    cmp-long v9, v2, v7

    if-eqz v9, :cond_4

    .line 129
    iput v1, p1, Lc/t/m/g/e7;->n:I

    .line 131
    :cond_4
    invoke-virtual {p1}, Lc/t/m/g/e7;->e()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/e7;

    .line 132
    iget v3, v2, Lc/t/m/g/e7;->b:I

    iget v7, p2, Lc/t/m/g/e7;->b:I

    if-ne v3, v7, :cond_5

    iget v3, v2, Lc/t/m/g/e7;->c:I

    iget v7, p2, Lc/t/m/g/e7;->c:I

    if-ne v3, v7, :cond_5

    iget v3, v2, Lc/t/m/g/e7;->d:I

    iget v7, p2, Lc/t/m/g/e7;->d:I

    if-ne v3, v7, :cond_5

    .line 133
    iput v6, v2, Lc/t/m/g/e7;->n:I

    .line 134
    iget-wide v7, p2, Lc/t/m/g/e7;->f:J

    cmp-long v3, v7, v4

    if-lez v3, :cond_5

    iget-wide v7, v2, Lc/t/m/g/e7;->f:J

    iget-wide v9, p2, Lc/t/m/g/e7;->f:J

    cmp-long v3, v7, v9

    if-eqz v3, :cond_5

    .line 135
    iput v1, v2, Lc/t/m/g/e7;->n:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    .line 139
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "matchInfoAndLoc error"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_1
    return-void
.end method

.method public a(Z)V
    .locals 1

    .line 44
    iget-boolean v0, p0, Lc/t/m/g/r6;->n:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 45
    :cond_0
    iput-boolean p1, p0, Lc/t/m/g/r6;->n:Z

    .line 46
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "TxSystemCell"

    const-string v0, "setControlCellChange: false"

    invoke-static {p1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public b()V
    .locals 2

    .line 3
    iget-boolean v0, p0, Lc/t/m/g/r6;->a:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lc/t/m/g/r6;->a:Z

    const-wide/16 v0, 0x0

    .line 7
    sput-wide v0, Lc/t/m/g/m8;->b:J

    .line 8
    iget-object v0, p0, Lc/t/m/g/r6;->j:Lc/t/m/g/r6$c;

    if-eqz v0, :cond_1

    .line 10
    invoke-virtual {v0}, Lc/t/m/g/r6$c;->a()V

    .line 12
    :cond_1
    iget-object v0, p0, Lc/t/m/g/r6;->i:Lc/t/m/g/r6$b;

    if-eqz v0, :cond_2

    .line 14
    invoke-virtual {v0}, Lc/t/m/g/r6$b;->a()V

    .line 15
    invoke-static {v0}, Lc/t/m/g/n4;->b(Landroid/os/Handler;)V

    :cond_2
    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, Lc/t/m/g/r6;->i:Lc/t/m/g/r6$b;

    .line 19
    iget-object v1, p0, Lc/t/m/g/r6;->h:Landroid/os/HandlerThread;

    if-eqz v1, :cond_3

    .line 21
    invoke-virtual {v1}, Landroid/os/HandlerThread;->quit()Z

    .line 23
    :cond_3
    iput-object v0, p0, Lc/t/m/g/r6;->h:Landroid/os/HandlerThread;

    .line 24
    iput-object v0, p0, Lc/t/m/g/r6;->c:Lc/t/m/g/e7;

    .line 25
    iput-object v0, p0, Lc/t/m/g/r6;->d:Landroid/telephony/ServiceState;

    .line 26
    iput-object v0, p0, Lc/t/m/g/r6;->j:Lc/t/m/g/r6$c;

    .line 27
    iput-object v0, p0, Lc/t/m/g/r6;->k:Landroid/telephony/SignalStrength;

    .line 29
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "TxNewCellProvider"

    const-string v1, "shutdown: state=[shutdown]"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

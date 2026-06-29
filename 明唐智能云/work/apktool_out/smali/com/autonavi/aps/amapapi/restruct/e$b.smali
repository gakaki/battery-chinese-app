.class final Lcom/autonavi/aps/amapapi/restruct/e$b;
.super Landroid/telephony/PhoneStateListener;
.source "CgiManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/autonavi/aps/amapapi/restruct/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/autonavi/aps/amapapi/restruct/e;


# direct methods
.method constructor <init>(Lcom/autonavi/aps/amapapi/restruct/e;)V
    .locals 0

    .line 1066
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCellInfoChanged(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;)V"
        }
    .end annotation

    .line 1109
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->e(Lcom/autonavi/aps/amapapi/restruct/e;)Lcom/autonavi/aps/amapapi/c;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1110
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->e(Lcom/autonavi/aps/amapapi/restruct/e;)Lcom/autonavi/aps/amapapi/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c;->c()V

    .line 1113
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    return-void

    .line 1116
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->c(Lcom/autonavi/aps/amapapi/restruct/e;)Landroid/telephony/CellLocation;

    move-result-object v0

    .line 1117
    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v1, v0}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;Landroid/telephony/CellLocation;)V

    .line 1118
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Ljava/util/List;)V

    .line 1119
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;J)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 1121
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final onCellLocationChanged(Landroid/telephony/CellLocation;)V
    .locals 5

    .line 1071
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    return-void

    .line 1075
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;Landroid/telephony/CellLocation;)V

    .line 1076
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/e;->d(Lcom/autonavi/aps/amapapi/restruct/e;)Ljava/util/List;

    move-result-object p1

    .line 1077
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Ljava/util/List;)V

    .line 1078
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;J)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 1080
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final onDataConnectionStateChanged(I)V
    .locals 0

    .line 1085
    invoke-super {p0, p1}, Landroid/telephony/PhoneStateListener;->onDataConnectionStateChanged(I)V

    return-void
.end method

.method public final onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 1

    .line 1128
    :try_start_0
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result p1

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 1134
    :cond_0
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/restruct/e;->j()V

    return-void

    .line 1140
    :cond_1
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0}, Lcom/autonavi/aps/amapapi/restruct/e;->a(ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public final onSignalStrengthChanged(I)V
    .locals 0

    .line 1090
    invoke-super {p0, p1}, Landroid/telephony/PhoneStateListener;->onSignalStrengthChanged(I)V

    return-void
.end method

.method public final onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 1098
    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    iput-object p1, v0, Lcom/autonavi/aps/amapapi/restruct/e;->d:Landroid/telephony/SignalStrength;

    .line 1100
    :try_start_0
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/e;->e(Lcom/autonavi/aps/amapapi/restruct/e;)Lcom/autonavi/aps/amapapi/c;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1101
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/e;->e(Lcom/autonavi/aps/amapapi/restruct/e;)Lcom/autonavi/aps/amapapi/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/c;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

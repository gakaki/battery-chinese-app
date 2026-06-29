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

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1141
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

    .line 1207
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    .line 1208
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "noLocReqCgiEnable:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isStartLocation:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/restruct/e;->b(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1209
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->b(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1213
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->g(Lcom/autonavi/aps/amapapi/restruct/e;)Lcom/autonavi/aps/amapapi/c;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1214
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->g(Lcom/autonavi/aps/amapapi/restruct/e;)Lcom/autonavi/aps/amapapi/c;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/c;->c()V

    .line 1217
    :cond_1
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->c(Lcom/autonavi/aps/amapapi/restruct/e;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v4, v0, v2

    if-gez v4, :cond_2

    return-void

    :cond_2
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1220
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->e(Lcom/autonavi/aps/amapapi/restruct/e;)Landroid/telephony/CellLocation;

    move-result-object v0

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1221
    invoke-static {v1, v0}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;Landroid/telephony/CellLocation;)V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1222
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Ljava/util/List;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1223
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;J)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 1225
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final onCellLocationChanged(Landroid/telephony/CellLocation;)V
    .locals 5

    .line 1146
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    .line 1147
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "noLocReqCgiEnable:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isStartLocation:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/restruct/e;->b(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1148
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->b(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1153
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/restruct/e;->c(Lcom/autonavi/aps/amapapi/restruct/e;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1f4

    cmp-long v4, v0, v2

    if-gez v4, :cond_1

    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1157
    invoke-static {v0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;Landroid/telephony/CellLocation;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1158
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/e;->f(Lcom/autonavi/aps/amapapi/restruct/e;)Ljava/util/List;

    move-result-object p1

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1159
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Ljava/util/List;)V

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1160
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;J)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 1162
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final onDataConnectionStateChanged(I)V
    .locals 0

    .line 1167
    invoke-super {p0, p1}, Landroid/telephony/PhoneStateListener;->onDataConnectionStateChanged(I)V

    .line 1168
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    return-void
.end method

.method public final onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 2

    .line 1234
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    .line 1235
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "noLocReqCgiEnable:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isStartLocation:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/restruct/e;->b(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1236
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/restruct/e;->b(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1240
    :cond_0
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result p1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1246
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/restruct/e;->j()V

    return-void

    :cond_2
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    const/4 v0, 0x0

    .line 1252
    invoke-virtual {p1, v0, v0}, Lcom/autonavi/aps/amapapi/restruct/e;->a(ZZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method public final onSignalStrengthChanged(I)V
    .locals 0

    .line 1175
    invoke-super {p0, p1}, Landroid/telephony/PhoneStateListener;->onSignalStrengthChanged(I)V

    .line 1176
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    return-void
.end method

.method public final onSignalStrengthsChanged(Landroid/telephony/SignalStrength;)V
    .locals 2

    .line 1182
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    .line 1183
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "noLocReqCgiEnable:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " isStartLocation:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/restruct/e;->b(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1190
    iput-object p1, v0, Lcom/autonavi/aps/amapapi/restruct/e;->d:Landroid/telephony/SignalStrength;

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1192
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/e;->a(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/e;->b(Lcom/autonavi/aps/amapapi/restruct/e;)Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    :try_start_0
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1197
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/e;->g(Lcom/autonavi/aps/amapapi/restruct/e;)Lcom/autonavi/aps/amapapi/c;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/autonavi/aps/amapapi/restruct/e$b;->a:Lcom/autonavi/aps/amapapi/restruct/e;

    .line 1198
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/restruct/e;->g(Lcom/autonavi/aps/amapapi/restruct/e;)Lcom/autonavi/aps/amapapi/c;

    move-result-object p1

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/c;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

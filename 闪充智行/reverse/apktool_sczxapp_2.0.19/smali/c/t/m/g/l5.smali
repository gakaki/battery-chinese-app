.class public Lc/t/m/g/l5;
.super Lc/t/m/g/y1;
.source "TML"


# static fields
.field public static volatile i:Lc/t/m/g/l5;


# instance fields
.field public e:Ljava/lang/StringBuilder;

.field public final f:[B

.field public final g:Ljava/util/Calendar;

.field public h:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lc/t/m/g/y1;-><init>()V

    .line 31
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/l5;->e:Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    .line 32
    new-array v0, v0, [B

    iput-object v0, p0, Lc/t/m/g/l5;->f:[B

    .line 54
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/l5;->g:Ljava/util/Calendar;

    const-string v0, ""

    .line 55
    iput-object v0, p0, Lc/t/m/g/l5;->h:Ljava/lang/String;

    return-void
.end method

.method public static k()Lc/t/m/g/l5;
    .locals 2

    .line 1
    sget-object v0, Lc/t/m/g/l5;->i:Lc/t/m/g/l5;

    if-nez v0, :cond_1

    .line 2
    const-class v0, Lc/t/m/g/l5;

    monitor-enter v0

    .line 3
    :try_start_0
    sget-object v1, Lc/t/m/g/l5;->i:Lc/t/m/g/l5;

    if-nez v1, :cond_0

    .line 4
    new-instance v1, Lc/t/m/g/l5;

    invoke-direct {v1}, Lc/t/m/g/l5;-><init>()V

    sput-object v1, Lc/t/m/g/l5;->i:Lc/t/m/g/l5;

    .line 6
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 8
    :cond_1
    :goto_0
    sget-object v0, Lc/t/m/g/l5;->i:Lc/t/m/g/l5;

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CoreLogPro"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/y1;->i()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v0

    const-string v1, "start_core_log"

    invoke-virtual {v0, v1}, Lc/t/m/g/r0;->b(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->startCoreLog:Z

    if-eqz v0, :cond_3

    :cond_1
    :try_start_0
    const-string v0, "\n"

    .line 4
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "\n"

    const-string v1, "$"

    .line 5
    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 8
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "writeCoreLog error."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CoreLogPro"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_2
    :goto_0
    iget-object v0, p0, Lc/t/m/g/l5;->f:[B

    monitor-enter v0

    .line 12
    :try_start_1
    iget-object v1, p0, Lc/t/m/g/l5;->e:Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 13
    iget-object v1, p0, Lc/t/m/g/l5;->e:Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/l5;->j()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x2c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    iget-object p1, p0, Lc/t/m/g/l5;->e:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 15
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 16
    invoke-static {}, Lc/t/m/g/v1;->a()Lc/t/m/g/v1;

    move-result-object p2

    invoke-virtual {p0}, Lc/t/m/g/y1;->h()Lc/t/m/g/z1;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Lc/t/m/g/v1;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catchall_1
    move-exception p1

    .line 17
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1

    :cond_3
    return-void
.end method

.method public d()V
    .locals 2

    const-string v0, "LOC"

    const-string v1, "destroy"

    .line 1
    invoke-virtual {p0, v0, v1}, Lc/t/m/g/l5;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    invoke-super {p0}, Lc/t/m/g/y1;->d()V

    return-void
.end method

.method public f()I
    .locals 1

    .line 1
    invoke-super {p0}, Lc/t/m/g/y1;->f()I

    move-result v0

    return v0
.end method

.method public g()Lc/t/m/g/z1;
    .locals 1

    .line 1
    new-instance v0, Lc/t/m/g/k5;

    invoke-direct {v0}, Lc/t/m/g/k5;-><init>()V

    return-object v0
.end method

.method public final j()Ljava/lang/String;
    .locals 8

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    .line 2
    div-long v4, v0, v2

    iget-object v6, p0, Lc/t/m/g/l5;->g:Ljava/util/Calendar;

    invoke-virtual {v6}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    div-long/2addr v6, v2

    cmp-long v2, v4, v6

    if-nez v2, :cond_0

    iget-object v2, p0, Lc/t/m/g/l5;->h:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3
    :cond_0
    iget-object v2, p0, Lc/t/m/g/l5;->g:Ljava/util/Calendar;

    const-string v3, ""

    invoke-static {v2, v0, v1, v3}, Lc/t/m/g/c4;->a(Ljava/util/Calendar;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/l5;->h:Ljava/lang/String;

    .line 5
    :cond_1
    iget-object v0, p0, Lc/t/m/g/l5;->h:Ljava/lang/String;

    return-object v0
.end method

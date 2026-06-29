.class public Lc/t/m/g/r5;
.super Lc/t/m/g/y1;
.source "TML"


# static fields
.field public static volatile h:Lc/t/m/g/r5;


# instance fields
.field public final e:Ljava/util/Calendar;

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/StringBuilder;


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lc/t/m/g/y1;-><init>()V

    .line 30
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/r5;->e:Ljava/util/Calendar;

    const-string v0, ""

    .line 31
    iput-object v0, p0, Lc/t/m/g/r5;->f:Ljava/lang/String;

    .line 41
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/r5;->g:Ljava/lang/StringBuilder;

    return-void
.end method

.method public static k()Lc/t/m/g/r5;
    .locals 2

    .line 1
    sget-object v0, Lc/t/m/g/r5;->h:Lc/t/m/g/r5;

    if-nez v0, :cond_1

    .line 2
    const-class v0, Lc/t/m/g/r5;

    monitor-enter v0

    .line 3
    :try_start_0
    sget-object v1, Lc/t/m/g/r5;->h:Lc/t/m/g/r5;

    if-nez v1, :cond_0

    .line 4
    new-instance v1, Lc/t/m/g/r5;

    invoke-direct {v1}, Lc/t/m/g/r5;-><init>()V

    sput-object v1, Lc/t/m/g/r5;->h:Lc/t/m/g/r5;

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
    sget-object v0, Lc/t/m/g/r5;->h:Lc/t/m/g/r5;

    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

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

    const-string v1, "staLog"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/y1;->i()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/o8;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3
    iget-object v0, p0, Lc/t/m/g/r5;->g:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 4
    iget-object v0, p0, Lc/t/m/g/r5;->g:Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/r5;->j()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x2c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5
    invoke-static {}, Lc/t/m/g/v1;->a()Lc/t/m/g/v1;

    move-result-object p1

    invoke-virtual {p0}, Lc/t/m/g/y1;->h()Lc/t/m/g/z1;

    move-result-object p2

    invoke-virtual {p2}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object p2

    iget-object v0, p0, Lc/t/m/g/r5;->g:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lc/t/m/g/v1;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public d()V
    .locals 0

    .line 1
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
    new-instance v0, Lc/t/m/g/q5;

    invoke-direct {v0}, Lc/t/m/g/q5;-><init>()V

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

    iget-object v6, p0, Lc/t/m/g/r5;->e:Ljava/util/Calendar;

    invoke-virtual {v6}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v6

    div-long/2addr v6, v2

    cmp-long v2, v4, v6

    if-nez v2, :cond_0

    iget-object v2, p0, Lc/t/m/g/r5;->f:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3
    :cond_0
    iget-object v2, p0, Lc/t/m/g/r5;->e:Ljava/util/Calendar;

    const-string v3, ""

    invoke-static {v2, v0, v1, v3}, Lc/t/m/g/c4;->a(Ljava/util/Calendar;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/r5;->f:Ljava/lang/String;

    .line 5
    :cond_1
    iget-object v0, p0, Lc/t/m/g/r5;->f:Ljava/lang/String;

    return-object v0
.end method

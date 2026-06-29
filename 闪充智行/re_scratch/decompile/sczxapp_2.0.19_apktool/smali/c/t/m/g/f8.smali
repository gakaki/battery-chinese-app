.class public Lc/t/m/g/f8;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static volatile a:Z = false

.field public static volatile b:Z = false

.field public static c:Lc/t/m/g/o7; = null

.field public static d:Z = false


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public static a()V
    .locals 1

    .line 32
    sget-object v0, Lc/t/m/g/f8;->c:Lc/t/m/g/o7;

    if-eqz v0, :cond_0

    .line 33
    invoke-virtual {v0}, Lc/t/m/g/o7;->e()V

    :cond_0
    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 2

    .line 1
    sget-boolean v0, Lc/t/m/g/f8;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 2
    sput-boolean v0, Lc/t/m/g/f8;->d:Z

    const-string v0, "t_log"

    .line 4
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 5
    new-instance v1, Lc/t/m/g/o7;

    invoke-direct {v1, p0, v0}, Lc/t/m/g/o7;-><init>(Landroid/content/Context;Ljava/io/File;)V

    sput-object v1, Lc/t/m/g/f8;->c:Lc/t/m/g/o7;

    .line 6
    new-instance p0, Lc/t/m/g/f8$a;

    invoke-direct {p0}, Lc/t/m/g/f8$a;-><init>()V

    invoke-static {p0}, Lc/t/m/g/x2;->a(Lc/t/m/g/z2;)V

    :cond_0
    const/4 p0, 0x0

    .line 19
    invoke-static {p0}, Lc/t/m/g/x2;->a(Z)V

    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .locals 2

    const-string v0, "#"

    const/4 v1, 0x4

    .line 24
    invoke-static {v0, v1, p0}, Lc/t/m/g/f8;->a(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public static a(Ljava/lang/String;ILjava/lang/String;)V
    .locals 3

    .line 26
    sget-boolean v0, Lc/t/m/g/f8;->a:Z

    if-eqz v0, :cond_0

    if-eqz p2, :cond_0

    .line 30
    sget-object v0, Lc/t/m/g/f8;->c:Lc/t/m/g/o7;

    if-eqz v0, :cond_0

    .line 31
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "]["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "],"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p0, p1, p2}, Lc/t/m/g/o7;->a(Ljava/lang/String;ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 20
    sget-boolean v0, Lc/t/m/g/f8;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    .line 21
    invoke-static {p0, v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    .line 22
    sget-boolean v0, Lc/t/m/g/f8;->a:Z

    if-eqz v0, :cond_0

    .line 23
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " exception: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x6

    invoke-static {p0, p2, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static a(Z)V
    .locals 0

    .line 25
    sput-boolean p0, Lc/t/m/g/f8;->b:Z

    return-void
.end method

.method public static b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    sget-boolean v0, Lc/t/m/g/f8;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    .line 2
    invoke-static {p0, v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static b()Z
    .locals 1

    .line 3
    sget-boolean v0, Lc/t/m/g/f8;->b:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    sget-boolean v0, Lc/t/m/g/f8;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    .line 2
    invoke-static {p0, v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static c()Z
    .locals 1

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lc/t/m/g/b8;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public static d(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static d()Z
    .locals 1

    .line 2
    sget-boolean v0, Lc/t/m/g/f8;->a:Z

    return v0
.end method

.method public static e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-static {}, Lc/t/m/g/r5;->k()Lc/t/m/g/r5;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lc/t/m/g/r5;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static e()Z
    .locals 2

    .line 2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v0

    const-string v1, "start_core_log"

    invoke-virtual {v0, v1}, Lc/t/m/g/r0;->b(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-boolean v0, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->startCoreLog:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

.method public static f()Z
    .locals 1

    .line 1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/o8;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method

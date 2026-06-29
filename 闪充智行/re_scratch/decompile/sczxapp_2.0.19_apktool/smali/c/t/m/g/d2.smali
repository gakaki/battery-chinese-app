.class public Lc/t/m/g/d2;
.super Lc/t/m/g/r4;
.source "TML"


# instance fields
.field public final c:Lc/t/m/g/z1;

.field public final d:Ljava/io/File;

.field public final e:[B

.field public final f:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lc/t/m/g/z1;Ljava/io/File;[BLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/r4;-><init>()V

    .line 2
    iput-object p1, p0, Lc/t/m/g/d2;->c:Lc/t/m/g/z1;

    .line 3
    iput-object p2, p0, Lc/t/m/g/d2;->d:Ljava/io/File;

    .line 4
    iput-object p3, p0, Lc/t/m/g/d2;->e:[B

    .line 5
    iput-object p4, p0, Lc/t/m/g/d2;->f:Ljava/lang/String;

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/d2;)Lc/t/m/g/z1;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/d2;->c:Lc/t/m/g/z1;

    return-object p0
.end method

.method public static synthetic b(Lc/t/m/g/d2;)[B
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/d2;->e:[B

    return-object p0
.end method


# virtual methods
.method public c()V
    .locals 3

    .line 1
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/d2;->d()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lc/t/m/g/d2;->f:Ljava/lang/String;

    const-string v2, "UploadTask: runInnerSync error."

    invoke-static {v1, v2, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public d()Z
    .locals 10

    .line 1
    iget-object v0, p0, Lc/t/m/g/d2;->e:[B

    invoke-static {v0}, Lc/t/m/g/b5;->a([B)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 3
    :cond_0
    iget-object v0, p0, Lc/t/m/g/d2;->d:Ljava/io/File;

    if-nez v0, :cond_1

    const-string v0, "null"

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 4
    :goto_0
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lc/t/m/g/d2;->f:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "UploadTask: startUpload : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lc/t/m/g/d2;->e:[B

    array-length v5, v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lc/t/m/g/d2;->c:Lc/t/m/g/z1;

    invoke-virtual {v4}, Lc/t/m/g/z1;->t()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5
    :cond_2
    new-array v2, v1, [Z

    const/4 v3, 0x0

    aput-boolean v1, v2, v3

    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 8
    iget-object v6, p0, Lc/t/m/g/d2;->c:Lc/t/m/g/z1;

    invoke-virtual {v6}, Lc/t/m/g/z1;->d()Lc/t/m/g/v2;

    move-result-object v6

    .line 9
    iget-object v7, p0, Lc/t/m/g/d2;->c:Lc/t/m/g/z1;

    invoke-virtual {v7}, Lc/t/m/g/z1;->t()Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lc/t/m/g/d2;->e:[B

    new-instance v9, Lc/t/m/g/d2$a;

    invoke-direct {v9, p0, v2, v1}, Lc/t/m/g/d2$a;-><init>(Lc/t/m/g/d2;[ZLjava/lang/StringBuilder;)V

    invoke-interface {v6, v7, v8, v9}, Lc/t/m/g/v2;->a(Ljava/lang/String;[BLc/t/m/g/u2;)Landroid/os/Bundle;

    .line 25
    aget-boolean v2, v2, v3

    .line 26
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    .line 27
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lc/t/m/g/d2;->f:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "UploadTask: uploadFlag="

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v9, ", cost="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sub-long/2addr v6, v4

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, "ms, retMsg="

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    if-eqz v2, :cond_4

    .line 30
    iget-object v1, p0, Lc/t/m/g/d2;->d:Ljava/io/File;

    if-eqz v1, :cond_5

    .line 31
    invoke-static {v1}, Lc/t/m/g/k4;->a(Ljava/io/File;)Z

    move-result v1

    .line 32
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lc/t/m/g/d2;->f:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "UploadTask: deleteFlag="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", fileName="

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 35
    :cond_4
    invoke-virtual {p0}, Lc/t/m/g/d2;->e()V

    .line 37
    :cond_5
    :goto_1
    iget-object v0, p0, Lc/t/m/g/d2;->c:Lc/t/m/g/z1;

    iget-object v1, p0, Lc/t/m/g/d2;->d:Ljava/io/File;

    iget-object v3, p0, Lc/t/m/g/d2;->e:[B

    invoke-static {v0, v1, v3, v2}, Lc/t/m/g/b2;->a(Lc/t/m/g/z1;Ljava/io/File;[BZ)V

    return v2
.end method

.method public final e()V
    .locals 5

    .line 1
    iget-object v0, p0, Lc/t/m/g/d2;->c:Lc/t/m/g/z1;

    invoke-virtual {v0}, Lc/t/m/g/z1;->s()Lc/t/m/g/z1$b;

    move-result-object v0

    sget-object v1, Lc/t/m/g/z1$b;->b:Lc/t/m/g/z1$b;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lc/t/m/g/d2;->c:Lc/t/m/g/z1;

    .line 2
    invoke-virtual {v0}, Lc/t/m/g/z1;->y()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/t/m/g/d2;->d:Ljava/io/File;

    if-nez v0, :cond_0

    .line 4
    iget-object v0, p0, Lc/t/m/g/d2;->c:Lc/t/m/g/z1;

    invoke-static {v0}, Lc/t/m/g/a2;->a(Lc/t/m/g/z1;)Ljava/lang/String;

    move-result-object v0

    .line 5
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lc/t/m/g/d2;->c:Lc/t/m/g/z1;

    invoke-virtual {v3}, Lc/t/m/g/z1;->a()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v3, p0, Lc/t/m/g/d2;->e:[B

    invoke-static {v1, v3, v2}, Lc/t/m/g/k4;->a(Ljava/io/File;[BZ)Z

    goto :goto_0

    .line 7
    :cond_0
    const-string v0, "ignored"

    :goto_0
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lc/t/m/g/d2;->f:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "UploadTask: writeToFileAfterFailed: writeFileName="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", lenBytes="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lc/t/m/g/d2;->e:[B

    array-length v0, v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", isFile="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lc/t/m/g/d2;->d:Ljava/io/File;

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    :cond_1
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

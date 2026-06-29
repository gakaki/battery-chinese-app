.class public final Lcom/amap/api/col/3l/u;
.super Ljava/lang/Object;
.source "AuthTaskDownload.java"

# interfaces
.implements Lcom/amap/api/col/3l/hy$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/u$b;,
        Lcom/amap/api/col/3l/u$d;,
        Lcom/amap/api/col/3l/u$a;,
        Lcom/amap/api/col/3l/u$c;
    }
.end annotation


# instance fields
.field a:Lcom/amap/api/col/3l/u$a;

.field private final b:Landroid/content/Context;

.field private c:Ljava/io/RandomAccessFile;

.field private d:Lcom/amap/api/col/3l/if;

.field private e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3l/u$a;)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/u;->b:Landroid/content/Context;

    .line 44
    iput-object p2, p0, Lcom/amap/api/col/3l/u;->a:Lcom/amap/api/col/3l/u$a;

    .line 45
    new-instance p1, Lcom/amap/api/col/3l/if;

    new-instance v0, Lcom/amap/api/col/3l/u$b;

    invoke-direct {v0, p2}, Lcom/amap/api/col/3l/u$b;-><init>(Lcom/amap/api/col/3l/u$a;)V

    invoke-direct {p1, v0}, Lcom/amap/api/col/3l/if;-><init>(Lcom/amap/api/col/3l/id;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/u;->d:Lcom/amap/api/col/3l/if;

    .line 48
    invoke-virtual {p2}, Lcom/amap/api/col/3l/u$a;->c()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/u;->e:Ljava/lang/String;

    return-void
.end method

.method private b()Z
    .locals 4

    .line 74
    iget-object v0, p0, Lcom/amap/api/col/3l/u;->a:Lcom/amap/api/col/3l/u$a;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/u$a;->e()Lcom/amap/api/col/3l/u$c;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 76
    invoke-virtual {v0}, Lcom/amap/api/col/3l/u$c;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 77
    iget-object v1, p0, Lcom/amap/api/col/3l/u;->b:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/u$c;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Lcom/amap/api/col/3l/u$c;->b()Ljava/lang/String;

    move-result-object v0

    const-string v3, ""

    invoke-static {v1, v2, v0, v3}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 78
    iget-object v1, p0, Lcom/amap/api/col/3l/u;->a:Lcom/amap/api/col/3l/u$a;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/u$a;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 54
    sget-object v0, Lcom/amap/api/col/3l/ab;->a:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 55
    sget-object v0, Lcom/amap/api/col/3l/ab;->a:Landroid/content/Context;

    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/fs;

    move-result-object v0

    .line 56
    iget-object v0, v0, Lcom/amap/api/col/3l/fs;->a:Lcom/amap/api/col/3l/fr$c;

    sget-object v1, Lcom/amap/api/col/3l/fr$c;->a:Lcom/amap/api/col/3l/fr$c;

    if-eq v0, v1, :cond_0

    return-void

    .line 61
    :cond_0
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/u;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 62
    iget-object v0, p0, Lcom/amap/api/col/3l/u;->d:Lcom/amap/api/col/3l/if;

    if-eqz v0, :cond_1

    .line 63
    iget-object v0, p0, Lcom/amap/api/col/3l/u;->d:Lcom/amap/api/col/3l/if;

    invoke-virtual {v0, p0}, Lcom/amap/api/col/3l/if;->a(Lcom/amap/api/col/3l/hy$a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "AuthTaskDownload"

    const-string v2, "startDownload()"

    .line 67
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final onDownload([BJ)V
    .locals 3

    .line 89
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/u;->c:Ljava/io/RandomAccessFile;

    if-nez v0, :cond_1

    .line 90
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/amap/api/col/3l/u;->e:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 91
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 92
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_0

    .line 93
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 95
    :cond_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "rw"

    invoke-direct {v1, v0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/u;->c:Ljava/io/RandomAccessFile;

    .line 98
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/u;->c:Ljava/io/RandomAccessFile;

    invoke-virtual {v0, p2, p3}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 99
    iget-object p2, p0, Lcom/amap/api/col/3l/u;->c:Ljava/io/RandomAccessFile;

    invoke-virtual {p2, p1}, Ljava/io/RandomAccessFile;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "AuthTaskDownload"

    const-string p3, "onDownload()"

    .line 104
    invoke-static {p1, p2, p3}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final onException(Ljava/lang/Throwable;)V
    .locals 2

    .line 178
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/u;->c:Ljava/io/RandomAccessFile;

    if-nez p1, :cond_0

    return-void

    .line 181
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/u;->c:Ljava/io/RandomAccessFile;

    invoke-virtual {p1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AuthTaskDownload"

    const-string v1, "onException()"

    .line 184
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final onFinish()V
    .locals 11

    const-string v0, "AuthTaskDownload"

    .line 116
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/u;->c:Ljava/io/RandomAccessFile;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v1, :cond_0

    return-void

    .line 120
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3l/u;->c:Ljava/io/RandomAccessFile;

    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    const-string v2, "onFinish3"

    .line 123
    invoke-static {v1, v0, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3l/u;->a:Lcom/amap/api/col/3l/u$a;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/u$a;->b()Ljava/lang/String;

    move-result-object v1

    .line 130
    iget-object v2, p0, Lcom/amap/api/col/3l/u;->e:Ljava/lang/String;

    invoke-static {v2}, Lcom/amap/api/col/3l/fq;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 133
    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 135
    iget-object v1, p0, Lcom/amap/api/col/3l/u;->a:Lcom/amap/api/col/3l/u$a;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/u$a;->d()Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 138
    :try_start_3
    new-instance v3, Lcom/amap/api/col/3l/bp;

    invoke-direct {v3}, Lcom/amap/api/col/3l/bp;-><init>()V

    .line 139
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lcom/amap/api/col/3l/u;->e:Ljava/lang/String;

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 140
    invoke-static {v4}, Lcom/amap/api/col/3l/bv;->a(Ljava/io/File;)J

    move-result-wide v8

    .line 141
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-wide/16 v6, -0x1

    const/4 v10, 0x0

    invoke-virtual/range {v3 .. v10}, Lcom/amap/api/col/3l/bp;->a(Ljava/io/File;Ljava/io/File;JJLcom/amap/api/col/3l/bp$a;)J

    .line 143
    iget-object v1, p0, Lcom/amap/api/col/3l/u;->a:Lcom/amap/api/col/3l/u$a;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/u$a;->e()Lcom/amap/api/col/3l/u$c;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 145
    invoke-virtual {v1}, Lcom/amap/api/col/3l/u$c;->c()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 147
    iget-object v3, p0, Lcom/amap/api/col/3l/u;->b:Landroid/content/Context;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/u$c;->a()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/amap/api/col/3l/u$c;->b()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v4, v1, v2}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 153
    :cond_1
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/amap/api/col/3l/u;->e:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 154
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-void

    :catchall_1
    move-exception v1

    :try_start_4
    const-string v2, "onFinish1"

    .line 156
    invoke-static {v1, v0, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    return-void

    .line 160
    :cond_2
    :try_start_5
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/amap/api/col/3l/u;->e:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 161
    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    return-void

    :catchall_2
    move-exception v1

    :try_start_6
    const-string v2, "onFinish"

    .line 163
    invoke-static {v1, v0, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    return-void

    :catchall_3
    move-exception v1

    const-string v2, "onFinish()"

    .line 167
    invoke-static {v1, v0, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final onStop()V
    .locals 0

    return-void
.end method

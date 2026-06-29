.class public Lcom/taobao/sophix/a/e;
.super Lcom/taobao/sophix/SophixManager;
.source "Sophix"


# static fields
.field public static a:Lcom/taobao/sophix/a/e;


# instance fields
.field private b:Ljava/lang/String;

.field private c:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

.field private d:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private e:Lcom/taobao/sophix/d/a;

.field private f:Lcom/taobao/sophix/a/c;

.field private g:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 38
    new-instance v0, Lcom/taobao/sophix/a/e;

    invoke-direct {v0}, Lcom/taobao/sophix/a/e;-><init>()V

    sput-object v0, Lcom/taobao/sophix/a/e;->a:Lcom/taobao/sophix/a/e;

    return-void
.end method

.method private constructor <init>()V
    .locals 2

    .line 46
    invoke-direct {p0}, Lcom/taobao/sophix/SophixManager;-><init>()V

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Lcom/taobao/sophix/a/e;->g:Z

    .line 47
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v1, p0, Lcom/taobao/sophix/a/e;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 48
    new-instance v0, Lcom/taobao/sophix/d/a;

    invoke-direct {v0}, Lcom/taobao/sophix/d/a;-><init>()V

    iput-object v0, p0, Lcom/taobao/sophix/a/e;->e:Lcom/taobao/sophix/d/a;

    .line 49
    new-instance v0, Lcom/taobao/sophix/a/c;

    invoke-direct {v0}, Lcom/taobao/sophix/a/c;-><init>()V

    iput-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    .line 50
    iget-object v1, p0, Lcom/taobao/sophix/a/e;->e:Lcom/taobao/sophix/d/a;

    invoke-virtual {v0, v1}, Lcom/taobao/sophix/a/c;->a(Lcom/taobao/sophix/c/a;)V

    .line 51
    new-instance v0, Lcom/taobao/sophix/listener/a;

    invoke-direct {v0}, Lcom/taobao/sophix/listener/a;-><init>()V

    iput-object v0, p0, Lcom/taobao/sophix/a/e;->c:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    return-void
.end method

.method static synthetic a(Lcom/taobao/sophix/a/e;)Lcom/taobao/sophix/d/a;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/taobao/sophix/a/e;->e:Lcom/taobao/sophix/d/a;

    return-object p0
.end method

.method static synthetic b(Lcom/taobao/sophix/a/e;)Lcom/taobao/sophix/a/c;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    return-object p0
.end method

.method private c()V
    .locals 9

    .line 72
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    if-eqz v0, :cond_1

    .line 75
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 78
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v5, "sophix"

    invoke-static {v0, v5}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 79
    iget-object v5, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v5, v0}, Lcom/taobao/sophix/a/c;->a(Ljava/lang/String;)V

    .line 81
    sget-object v5, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v6, "hpatch_version"

    invoke-static {v5, v6, v2}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v5

    sput v5, Lcom/taobao/sophix/b/b;->a:I

    const/16 v5, 0xa

    new-array v5, v5, [Ljava/lang/Object;

    const-string v6, "sdk"

    aput-object v6, v5, v2

    const-string v6, "3.2.15"

    aput-object v6, v5, v1

    const-string v6, "main process"

    const/4 v7, 0x2

    aput-object v6, v5, v7

    const/4 v6, 0x3

    .line 82
    sget-object v8, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    .line 84
    invoke-static {v8}, Lcom/taobao/sophix/e/f;->a(Landroid/app/Application;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    aput-object v8, v5, v6

    const/4 v6, 0x4

    const-string v8, "fingerprint"

    aput-object v8, v5, v6

    const/4 v6, 0x5

    sget-object v8, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    aput-object v8, v5, v6

    const/4 v6, 0x6

    const-string v8, "app version"

    aput-object v8, v5, v6

    const/4 v6, 0x7

    iget-object v8, p0, Lcom/taobao/sophix/a/e;->b:Ljava/lang/String;

    aput-object v8, v5, v6

    const/16 v6, 0x8

    const-string v8, "patch version"

    aput-object v8, v5, v6

    const/16 v6, 0x9

    sget v8, Lcom/taobao/sophix/b/b;->a:I

    .line 87
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v5, v6

    const-string v6, "SophixManager"

    const-string v8, "Sophix starting..."

    .line 82
    invoke-static {v6, v8, v5}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 90
    invoke-static {v2, v1}, Lcom/taobao/sophix/d/a/a;->a(IZ)V

    .line 91
    iget-object v5, p0, Lcom/taobao/sophix/a/e;->e:Lcom/taobao/sophix/d/a;

    iget-object v8, p0, Lcom/taobao/sophix/a/e;->b:Ljava/lang/String;

    invoke-virtual {v5, v0, v8}, Lcom/taobao/sophix/d/a;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0, v2}, Lcom/taobao/sophix/a/c;->c(Z)V

    .line 95
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0, v2}, Lcom/taobao/sophix/a/c;->d(Z)V

    .line 96
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    iget-object v5, p0, Lcom/taobao/sophix/a/e;->b:Ljava/lang/String;

    iget-object v8, p0, Lcom/taobao/sophix/a/e;->c:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    invoke-virtual {v0, v5, v8}, Lcom/taobao/sophix/a/c;->a(Ljava/lang/String;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V

    new-array v0, v7, [Ljava/lang/Object;

    const-string v5, "time consumed(ms)"

    aput-object v5, v0, v2

    .line 97
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v3

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "initialize"

    invoke-static {v6, v1, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_0
    return-void

    .line 73
    :cond_1
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "app is null"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public a(Landroid/net/Uri;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V
    .locals 6

    .line 221
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/taobao/sophix/a/e;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_7

    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {v0}, Lcom/taobao/sophix/e/f;->a(Landroid/app/Application;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 225
    :try_start_0
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_8
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_6
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 226
    :try_start_1
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v2, "sophix"

    invoke-static {v0, v2}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 227
    new-instance v2, Ljava/io/File;

    const-string v3, "download_local"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 229
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    goto :goto_0

    .line 231
    :cond_0
    invoke-static {v2}, Lcom/taobao/sophix/e/b;->a(Ljava/io/File;)V

    .line 233
    :goto_0
    new-instance v0, Ljava/io/File;

    const-string v3, "sophix-patch.jar"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 234
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_4
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v3, 0x400

    :try_start_2
    new-array v3, v3, [B

    .line 237
    :goto_1
    invoke-virtual {p1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_1

    const/4 v5, 0x0

    .line 238
    invoke-virtual {v2, v3, v5, v4}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_1

    .line 240
    :cond_1
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 242
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1
    :try_end_2
    .catch Ljava/io/FileNotFoundException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz p1, :cond_2

    .line 250
    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 252
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 258
    :cond_2
    :goto_2
    :try_start_4
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    goto/16 :goto_b

    :catch_1
    move-exception p1

    .line 260
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_b

    :catch_2
    move-exception v0

    goto :goto_3

    :catch_3
    move-exception v0

    goto :goto_5

    :catchall_0
    move-exception p2

    move-object v2, v1

    goto :goto_7

    :catch_4
    move-exception v0

    move-object v2, v1

    goto :goto_3

    :catch_5
    move-exception v0

    move-object v2, v1

    goto :goto_5

    :catchall_1
    move-exception p2

    move-object v2, v1

    goto :goto_8

    :catch_6
    move-exception v0

    move-object p1, v1

    move-object v2, p1

    .line 246
    :goto_3
    :try_start_5
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    if-eqz p1, :cond_3

    .line 250
    :try_start_6
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_7

    goto :goto_4

    :catch_7
    move-exception p1

    .line 252
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_3
    :goto_4
    if-eqz v2, :cond_7

    .line 258
    :try_start_7
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    goto :goto_b

    :catch_8
    move-exception v0

    move-object p1, v1

    move-object v2, p1

    .line 244
    :goto_5
    :try_start_8
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-eqz p1, :cond_4

    .line 250
    :try_start_9
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_9

    goto :goto_6

    :catch_9
    move-exception p1

    .line 252
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_4
    :goto_6
    if-eqz v2, :cond_7

    .line 258
    :try_start_a
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_1

    goto :goto_b

    :catchall_2
    move-exception p2

    :goto_7
    move-object v1, p1

    :goto_8
    if-eqz v1, :cond_5

    .line 250
    :try_start_b
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_a

    goto :goto_9

    :catch_a
    move-exception p1

    .line 252
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_5
    :goto_9
    if-eqz v2, :cond_6

    .line 258
    :try_start_c
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_b

    goto :goto_a

    :catch_b
    move-exception p1

    .line 260
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 263
    :cond_6
    :goto_a
    throw p2

    .line 266
    :cond_7
    :goto_b
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_8

    .line 267
    invoke-virtual {p0, v1, p2}, Lcom/taobao/sophix/a/e;->a(Ljava/lang/String;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V

    :cond_8
    return-void
.end method

.method public a(Ljava/lang/String;Lcom/taobao/sophix/c/c;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V
    .locals 1

    .line 182
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    if-eqz v0, :cond_1

    .line 185
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {v0}, Lcom/taobao/sophix/e/f;->a(Landroid/app/Application;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 p2, 0x0

    const-string p3, "not in main progress, skip"

    aput-object p3, p1, p2

    const-string p2, "SophixManager"

    const-string p3, "queryLoadPatch"

    .line 186
    invoke-static {p2, p3, p1}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 189
    :cond_0
    new-instance v0, Lcom/taobao/sophix/a/e$1;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/taobao/sophix/a/e$1;-><init>(Lcom/taobao/sophix/a/e;Ljava/lang/String;Lcom/taobao/sophix/c/c;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V

    invoke-static {v0}, Lcom/taobao/sophix/e/k;->a(Ljava/lang/Runnable;)V

    return-void

    .line 183
    :cond_1
    new-instance p1, Ljava/lang/RuntimeException;

    const-string p2, "app is null"

    invoke-direct {p1, p2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Ljava/lang/String;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V
    .locals 2

    .line 210
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0}, Lcom/taobao/sophix/a/c;->c()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    new-array p1, v1, [Ljava/lang/Object;

    const/4 p2, 0x0

    const-string v0, "forbid loading local patch for secure reason in release mode"

    aput-object v0, p1, p2

    const-string p2, "SophixManager"

    const-string v0, "addPatch"

    .line 211
    invoke-static {p2, v0, p1}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 214
    :cond_0
    new-instance v0, Lcom/taobao/sophix/c/c;

    invoke-direct {v0, v1}, Lcom/taobao/sophix/c/c;-><init>(I)V

    const/4 v1, -0x1

    .line 215
    iput v1, v0, Lcom/taobao/sophix/c/c;->d:I

    .line 216
    iget-object v1, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v1, p1, p2, v0}, Lcom/taobao/sophix/a/c;->a(Ljava/lang/String;Lcom/taobao/sophix/listener/PatchLoadStatusListener;Lcom/taobao/sophix/c/c;)V

    return-void
.end method

.method public a(Z)V
    .locals 1

    .line 329
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0, p1}, Lcom/taobao/sophix/a/c;->b(Z)V

    return-void
.end method

.method public a()Z
    .locals 1

    .line 141
    iget-boolean v0, p0, Lcom/taobao/sophix/a/e;->g:Z

    return v0
.end method

.method public b()V
    .locals 1

    .line 273
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0}, Lcom/taobao/sophix/a/c;->b()V

    return-void
.end method

.method public cleanPatches()V
    .locals 1

    const/4 v0, 0x1

    .line 325
    invoke-virtual {p0, v0}, Lcom/taobao/sophix/a/e;->a(Z)V

    return-void
.end method

.method public getPatchStateInfo()Ljava/lang/Object;
    .locals 1

    .line 320
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0}, Lcom/taobao/sophix/a/c;->d()Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public initialize()V
    .locals 5

    .line 60
    :try_start_0
    invoke-direct {p0}, Lcom/taobao/sophix/a/e;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "SophixManager"

    const-string v4, "init"

    .line 62
    invoke-static {v3, v4, v0, v2}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 63
    invoke-static {}, Lcom/taobao/sophix/a/a;->a()Z

    move-result v2

    if-nez v2, :cond_0

    .line 66
    invoke-virtual {p0, v1}, Lcom/taobao/sophix/a/e;->a(Z)V

    :goto_0
    return-void

    .line 64
    :cond_0
    throw v0
.end method

.method public killProcessSafely()V
    .locals 1

    .line 334
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0}, Lcom/taobao/sophix/a/c;->e()V

    return-void
.end method

.method public queryAndLoadNewPatch()V
    .locals 3

    .line 169
    new-instance v0, Lcom/taobao/sophix/c/c;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/taobao/sophix/c/c;-><init>(I)V

    .line 170
    sget v1, Lcom/taobao/sophix/b/b;->a:I

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    sget v1, Lcom/taobao/sophix/b/b;->a:I

    .line 171
    :goto_0
    iput v1, v0, Lcom/taobao/sophix/c/c;->d:I

    const/4 v1, 0x0

    .line 172
    iget-object v2, p0, Lcom/taobao/sophix/a/e;->c:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    invoke-virtual {p0, v1, v0, v2}, Lcom/taobao/sophix/a/e;->a(Ljava/lang/String;Lcom/taobao/sophix/c/c;Lcom/taobao/sophix/listener/PatchLoadStatusListener;)V

    return-void
.end method

.method public setAesKey(Ljava/lang/String;)Lcom/taobao/sophix/SophixManager;
    .locals 1

    .line 286
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0, p1}, Lcom/taobao/sophix/a/c;->b(Ljava/lang/String;)V

    return-object p0
.end method

.method public setAppVersion(Ljava/lang/String;)Lcom/taobao/sophix/SophixManager;
    .locals 0

    .line 114
    iput-object p1, p0, Lcom/taobao/sophix/a/e;->b:Ljava/lang/String;

    return-object p0
.end method

.method public setContext(Landroid/app/Application;)Lcom/taobao/sophix/SophixManager;
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "can not set app again"

    aput-object v1, p1, v0

    const-string v0, "SophixManager"

    const-string v1, "setContext"

    .line 105
    invoke-static {v0, v1, p1}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    .line 107
    :cond_0
    sput-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    :goto_0
    return-object p0
.end method

.method public setEnableClassLoaderLog()Lcom/taobao/sophix/SophixManager;
    .locals 1

    const/4 v0, 0x1

    .line 136
    iput-boolean v0, p0, Lcom/taobao/sophix/a/e;->g:Z

    return-object p0
.end method

.method public setEnableDebug(Z)Lcom/taobao/sophix/SophixManager;
    .locals 2

    .line 292
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/Object;

    const/4 v0, 0x0

    const-string v1, "can not set debug state again"

    aput-object v1, p1, v0

    const-string v0, "SophixManager"

    const-string v1, "setEnableDebug"

    .line 293
    invoke-static {v0, v1, p1}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    .line 295
    :cond_0
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0, p1}, Lcom/taobao/sophix/a/c;->a(Z)V

    if-eqz p1, :cond_1

    .line 297
    sget-object p1, Lcom/taobao/sophix/e/d$a;->b:Lcom/taobao/sophix/e/d$a;

    invoke-static {p1}, Lcom/taobao/sophix/e/d;->a(Lcom/taobao/sophix/e/d$a;)V

    goto :goto_0

    .line 299
    :cond_1
    sget-object p1, Lcom/taobao/sophix/e/d$a;->c:Lcom/taobao/sophix/e/d$a;

    invoke-static {p1}, Lcom/taobao/sophix/e/d;->a(Lcom/taobao/sophix/e/d$a;)V

    :goto_0
    return-object p0
.end method

.method public setEnableFullLog()Lcom/taobao/sophix/SophixManager;
    .locals 1

    const/4 v0, 0x1

    .line 129
    invoke-static {v0}, Lcom/taobao/sophix/e/d;->a(Z)V

    .line 130
    sget-object v0, Lcom/taobao/sophix/e/d$a;->a:Lcom/taobao/sophix/e/d$a;

    invoke-static {v0}, Lcom/taobao/sophix/e/d;->a(Lcom/taobao/sophix/e/d$a;)V

    return-object p0
.end method

.method public setHost(Ljava/lang/String;Z)Lcom/taobao/sophix/SophixManager;
    .locals 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "SophixManager"

    const-string v2, "setHost"

    .line 154
    invoke-static {v1, v2, v0}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 155
    invoke-static {p1, p2}, Lcom/taobao/sophix/d/a/a;->a(Ljava/lang/String;Z)V

    return-object p0
.end method

.method public setPatchLoadStatusStub(Lcom/taobao/sophix/listener/PatchLoadStatusListener;)Lcom/taobao/sophix/SophixManager;
    .locals 0

    if-eqz p1, :cond_0

    .line 121
    iput-object p1, p0, Lcom/taobao/sophix/a/e;->c:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    .line 122
    sput-object p1, Lcom/taobao/sophix/b/b;->g:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    :cond_0
    return-object p0
.end method

.method public setPreLoadedClass(Ljava/lang/Class;)Lcom/taobao/sophix/SophixManager;
    .locals 1

    .line 146
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0, p1}, Lcom/taobao/sophix/a/c;->b(Ljava/lang/Class;)V

    return-object p0
.end method

.method public setProcessSpecialClass(Ljava/lang/Class;)Lcom/taobao/sophix/SophixManager;
    .locals 1

    .line 314
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0, p1}, Lcom/taobao/sophix/a/c;->a(Ljava/lang/Class;)V

    return-object p0
.end method

.method public setSecretMetaData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/sophix/SophixManager;
    .locals 1

    .line 177
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->e:Lcom/taobao/sophix/d/a;

    invoke-virtual {v0, p1, p2, p3}, Lcom/taobao/sophix/d/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setTags(Ljava/util/List;)Lcom/taobao/sophix/SophixManager;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/taobao/sophix/SophixManager;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 161
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 162
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->e:Lcom/taobao/sophix/d/a;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0, v1}, Lcom/taobao/sophix/d/a;->a(Ljava/util/List;)V

    :cond_0
    return-object p0
.end method

.method public setUnsupportedModel(Ljava/lang/String;I)Lcom/taobao/sophix/SophixManager;
    .locals 1

    .line 308
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0, p1, p2}, Lcom/taobao/sophix/a/c;->a(Ljava/lang/String;I)V

    return-object p0
.end method

.method public setUsingEnhance()Lcom/taobao/sophix/SophixManager;
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/taobao/sophix/a/e;->f:Lcom/taobao/sophix/a/c;

    invoke-virtual {v0}, Lcom/taobao/sophix/a/c;->f()V

    return-object p0
.end method

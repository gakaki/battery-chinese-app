.class public Lcom/taobao/sophix/b/a/a/b;
.super Ljava/lang/Object;
.source "Sophix"

# interfaces
.implements Lcom/taobao/sophix/b/a/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/sophix/b/a/a/b$a;
    }
.end annotation


# static fields
.field static a:Z = false

.field private static c:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

.field private static d:Ljava/lang/String;


# instance fields
.field private b:Lcom/taobao/sophix/c/c;


# direct methods
.method static constructor <clinit>()V
    .locals 12

    .line 66
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v0}, Landroid/app/Application;->getFilesDir()Ljava/io/File;

    move-result-object v0

    .line 67
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v2

    const-string v3, ".jiagu"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    new-instance v2, Ljava/io/File;

    .line 68
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    const-string v4, "lib/libjiagu.so"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    or-int/2addr v1, v2

    .line 69
    new-instance v2, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    const-string v4, "lib/libSecShell.so"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    .line 70
    new-instance v3, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    const-string v5, "tx_shell"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    .line 71
    new-instance v4, Ljava/io/File;

    const-string v5, "libijmDataEncryption.so"

    invoke-direct {v4, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    .line 72
    new-instance v5, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v6

    const-string v7, ".cache/d3d3Lm5hZ2Fpbi5jb20="

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v5

    .line 73
    new-instance v6, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    const-string v7, ".TestinGuard"

    invoke-direct {v6, v0, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v0

    .line 74
    sget-boolean v6, Lcom/taobao/sophix/b/a/a/b;->a:Z

    or-int v7, v1, v2

    or-int/2addr v7, v3

    or-int/2addr v7, v4

    or-int/2addr v7, v5

    or-int/2addr v7, v0

    or-int/2addr v6, v7

    sput-boolean v6, Lcom/taobao/sophix/b/a/a/b;->a:Z

    const/4 v7, 0x0

    const/4 v8, 0x1

    const-string v9, "init"

    const-string v10, "ColdDexManager"

    if-eqz v6, :cond_0

    const/16 v6, 0xc

    new-array v6, v6, [Ljava/lang/Object;

    const-string v11, "36"

    aput-object v11, v6, v7

    .line 77
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v6, v8

    const/4 v1, 0x2

    const-string v7, "bb"

    aput-object v7, v6, v1

    const/4 v1, 0x3

    .line 78
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v6, v1

    const/4 v1, 0x4

    const-string v2, "le"

    aput-object v2, v6, v1

    const/4 v1, 0x5

    .line 79
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v6, v1

    const/4 v1, 0x6

    const-string v2, "ae"

    aput-object v2, v6, v1

    const/4 v1, 0x7

    .line 80
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v6, v1

    const/16 v1, 0x8

    const-string v2, "nj"

    aput-object v2, v6, v1

    const/16 v1, 0x9

    .line 81
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    aput-object v2, v6, v1

    const/16 v1, 0xa

    const-string v2, "yc"

    aput-object v2, v6, v1

    const/16 v1, 0xb

    .line 82
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    aput-object v0, v6, v1

    .line 76
    invoke-static {v10, v9, v6}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    :cond_0
    new-array v0, v8, [Ljava/lang/Object;

    const-string v1, "plain app"

    aput-object v1, v0, v7

    .line 85
    invoke-static {v10, v9, v0}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :goto_0
    return-void
.end method

.method public constructor <init>(Lcom/taobao/sophix/listener/PatchLoadStatusListener;Lcom/taobao/sophix/c/c;)V
    .locals 0

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    sput-object p1, Lcom/taobao/sophix/b/a/a/b;->c:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    .line 96
    iput-object p2, p0, Lcom/taobao/sophix/b/a/a/b;->b:Lcom/taobao/sophix/c/c;

    return-void
.end method

.method static synthetic a(Lcom/taobao/sophix/b/a/a/b;)Lcom/taobao/sophix/c/c;
    .locals 0

    .line 47
    iget-object p0, p0, Lcom/taobao/sophix/b/a/a/b;->b:Lcom/taobao/sophix/c/c;

    return-object p0
.end method

.method static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 580
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".odex"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a()V
    .locals 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    const-string v3, "force to treat as enhanced app"

    aput-object v3, v1, v2

    const-string v2, "ColdDexManager"

    const-string v3, "setUsingEnhance"

    .line 90
    invoke-static {v2, v3, v1}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 91
    sput-boolean v0, Lcom/taobao/sophix/b/a/a/b;->a:Z

    return-void
.end method

.method static synthetic a(Lcom/taobao/sophix/b/a/a/b;Ljava/io/File;)V
    .locals 0

    .line 47
    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/b;->e(Ljava/io/File;)V

    return-void
.end method

.method public static a(Ljava/lang/Class;)V
    .locals 7

    .line 557
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const-string v2, "setClearPreVerified"

    const-string v3, "ColdDexManager"

    const/4 v4, 0x0

    const/16 v5, 0x14

    if-le v0, v5, :cond_0

    new-array p0, v1, [Ljava/lang/Object;

    const-string v0, "ignore in art."

    aput-object v0, p0, v4

    .line 558
    invoke-static {v3, v2, p0}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    :cond_0
    const/4 v0, 0x2

    new-array v5, v0, [Ljava/lang/Object;

    const-string v6, "clz"

    aput-object v6, v5, v4

    .line 561
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-static {v3, v2, v5}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 563
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v5

    .line 564
    array-length v6, v5

    if-nez v6, :cond_2

    new-array v5, v0, [Ljava/lang/Object;

    const-string v6, "don\'t have any constructor"

    aput-object v6, v5, v4

    .line 565
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v1

    invoke-static {v3, v2, v5}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 566
    invoke-virtual {p0}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v5

    .line 567
    array-length v6, v5

    if-nez v6, :cond_1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v5, "don\'t have any method"

    aput-object v5, v0, v4

    .line 568
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    aput-object p0, v0, v1

    invoke-static {v3, v2, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return-void

    .line 571
    :cond_1
    aget-object p0, v5, v4

    goto :goto_0

    .line 574
    :cond_2
    aget-object p0, v5, v4

    .line 576
    :goto_0
    invoke-static {p0}, Lcom/taobao/sophix/core/dex/SophixNative;->clearPreVerified(Ljava/lang/Object;)V

    return-void
.end method

.method private static a(Ljava/util/List;Ljava/lang/Class;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class;",
            ">;",
            "Ljava/lang/Class;",
            ")V"
        }
    .end annotation

    .line 287
    invoke-virtual {p1}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget-object v2, p1, v1

    .line 288
    invoke-static {p0, v2}, Lcom/taobao/sophix/b/a/a/b;->c(Ljava/util/List;Ljava/lang/Class;)V

    .line 289
    invoke-static {p0, v2}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/util/List;Ljava/lang/Class;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private a(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    .line 517
    :try_start_0
    invoke-virtual {p1, p2}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 518
    :try_start_1
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 519
    :try_start_2
    invoke-static {p1, p2}, Lcom/taobao/sophix/e/b;->a(Ljava/io/InputStream;Ljava/io/OutputStream;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 523
    invoke-static {p1}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 524
    invoke-static {p2}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception p3

    goto :goto_0

    :catch_0
    move-exception p3

    goto :goto_1

    :catchall_1
    move-exception p3

    move-object p2, v0

    :goto_0
    move-object v0, p1

    goto :goto_3

    :catch_1
    move-exception p3

    move-object p2, v0

    :goto_1
    move-object v0, p1

    goto :goto_2

    :catchall_2
    move-exception p3

    move-object p2, v0

    goto :goto_3

    :catch_2
    move-exception p3

    move-object p2, v0

    .line 521
    :goto_2
    :try_start_3
    new-instance p1, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x68

    invoke-direct {p1, v1, p3}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    move-exception p3

    .line 523
    :goto_3
    invoke-static {v0}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 524
    invoke-static {p2}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 525
    throw p3
.end method

.method private a(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    const-string v0, "ColdDexManager"

    .line 424
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "dex2oat"

    .line 425
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 427
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x18

    if-lt v2, v3, :cond_0

    const-string v2, "--runtime-arg"

    .line 428
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v3, "-classpath"

    .line 429
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 430
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "&"

    .line 431
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 433
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "--dex-file="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 434
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "--oat-file="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 436
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "--instruction-set="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->g()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string p1, "--compiler-filter=interpret-only"

    .line 437
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 439
    new-instance p1, Ljava/lang/ProcessBuilder;

    invoke-direct {p1, v1}, Ljava/lang/ProcessBuilder;-><init>(Ljava/util/List;)V

    const/4 p2, 0x1

    .line 440
    invoke-virtual {p1, p2}, Ljava/lang/ProcessBuilder;->redirectErrorStream(Z)Ljava/lang/ProcessBuilder;

    const/4 v1, 0x0

    .line 442
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object p1

    .line 443
    invoke-virtual {p1}, Ljava/lang/Process;->waitFor()I

    move-result p1

    if-eqz p1, :cond_1

    .line 445
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dex2oat exit un-normally: "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array p2, v1, [Ljava/lang/Object;

    invoke-static {v0, p1, p2}, Lcom/taobao/sophix/e/d;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :cond_1
    return p2

    :catch_0
    move-exception p1

    new-array p2, v1, [Ljava/lang/Object;

    const-string v2, "dex2oat failed to start"

    .line 452
    invoke-static {v0, v2, p1, p2}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    return v1

    :catch_1
    move-exception p1

    new-array p2, v1, [Ljava/lang/Object;

    const-string v2, "dex2oat was interrupted: "

    .line 449
    invoke-static {v0, v2, p1, p2}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    return v1
.end method

.method private static a(Ljava/util/List;)[Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class;",
            ">;)[",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 310
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 311
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    .line 312
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "L"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "."

    const-string v4, "/"

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 313
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "exclude "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "ColdDexManager"

    invoke-static {v4, v2, v3}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 314
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 317
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    .line 318
    invoke-interface {v0, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    return-object p0
.end method

.method public static b()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class;",
            ">;"
        }
    .end annotation

    .line 283
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b$a;->a()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public static b(Ljava/lang/Class;)V
    .locals 1

    .line 584
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b$a;->a()Ljava/util/List;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/taobao/sophix/b/a/a/b$a;->a(Ljava/util/List;Ljava/lang/Class;)V

    return-void
.end method

.method private static b(Ljava/util/List;Ljava/lang/Class;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class;",
            ">;",
            "Ljava/lang/Class;",
            ")V"
        }
    .end annotation

    .line 294
    invoke-virtual {p1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p1

    .line 295
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 296
    const-class v1, Landroid/app/Application;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 297
    :goto_0
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 298
    invoke-static {p0, p1}, Lcom/taobao/sophix/b/a/a/b;->c(Ljava/util/List;Ljava/lang/Class;)V

    .line 299
    invoke-virtual {p1}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object p1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private b(Ljava/io/File;)Z
    .locals 8

    .line 155
    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v0

    .line 156
    sget-boolean v1, Lcom/taobao/sophix/b/a/a/b;->a:Z

    const/16 v2, 0x1d

    const-string v3, "ColdDexManager"

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v1, :cond_2

    .line 157
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v1, v2, :cond_0

    .line 158
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/taobao/sophix/b/a/a/b;->c(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/b;->d(Ljava/io/File;)Z

    move-result p1

    return p1

    .line 163
    :cond_0
    iget-object v0, p0, Lcom/taobao/sophix/b/a/a/b;->b:Lcom/taobao/sophix/c/c;

    iget v0, v0, Lcom/taobao/sophix/c/c;->b:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    .line 164
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    new-array v0, v4, [Ljava/lang/Object;

    .line 165
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v0, v5

    const-string v1, "android version >= 29, check patch file exists: "

    invoke-static {v3, v1, v0}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return p1

    :cond_1
    new-array p1, v5, [Ljava/lang/Object;

    const-string v0, "android version >= 29, preload, not apply patch under enhanced."

    .line 169
    invoke-static {v3, v0, p1}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return v5

    .line 171
    :cond_2
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v6, "sophix-merged.zip"

    if-lt v1, v2, :cond_3

    .line 173
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v0, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 174
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    new-array v0, v4, [Ljava/lang/Object;

    .line 175
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    aput-object v1, v0, v5

    const-string v1, "android version >= 29, check zip exists: "

    invoke-static {v3, v1, v0}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    return p1

    .line 177
    :cond_3
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x14

    if-le v1, v2, :cond_4

    .line 178
    new-instance p1, Ljava/io/File;

    invoke-static {v6}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/b;->c(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/b;->d(Ljava/io/File;)Z

    move-result p1

    return p1

    .line 181
    :cond_4
    new-instance v1, Ljava/io/File;

    const-string v2, "classes.dex"

    invoke-static {v2}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 182
    invoke-direct {p0, v1}, Lcom/taobao/sophix/b/a/a/b;->d(Ljava/io/File;)Z

    move-result v0

    .line 183
    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v2, "SP_BASE_DEX_COUNT"

    invoke-static {v1, v2, v5}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_5

    if-eqz v0, :cond_5

    const/4 v0, 0x1

    goto :goto_0

    :cond_5
    const/4 v0, 0x0

    :goto_0
    if-eqz v1, :cond_7

    if-eqz v0, :cond_7

    .line 186
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "classes"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".dex"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v3, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 187
    invoke-direct {p0, v2}, Lcom/taobao/sophix/b/a/a/b;->d(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_6

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_1

    :cond_6
    const/4 v0, 0x0

    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_7
    return v0
.end method

.method private c(Ljava/io/File;)Ljava/io/File;
    .locals 4

    .line 196
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 197
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    .line 198
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    const-string v3, "."

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".odex"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 199
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "oat"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 201
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->g()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1

    :cond_0
    return-object p1
.end method

.method private static c(Ljava/util/List;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Class;",
            ">;",
            "Ljava/lang/Class;",
            ")V"
        }
    .end annotation

    .line 304
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 305
    invoke-interface {p0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method static c()Z
    .locals 2

    .line 553
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    sget-boolean v0, Lcom/taobao/sophix/b/b;->f:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static synthetic d()Lcom/taobao/sophix/listener/PatchLoadStatusListener;
    .locals 1

    .line 47
    sget-object v0, Lcom/taobao/sophix/b/a/a/b;->c:Lcom/taobao/sophix/listener/PatchLoadStatusListener;

    return-object v0
.end method

.method private d(Ljava/io/File;)Z
    .locals 6

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "file"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 210
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    aput-object v1, v0, v3

    const-string v1, "isOptFileValid"

    const-string v4, "ColdDexManager"

    invoke-static {v4, v1, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 212
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 213
    invoke-static {p1}, Lcom/taobao/sophix/e/h;->b(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-array p1, v3, [Ljava/lang/Object;

    const-string v0, "odex is legal"

    aput-object v0, p1, v2

    .line 214
    invoke-static {v4, v1, p1}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 v2, 0x1

    goto :goto_0

    .line 216
    :cond_0
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {v0}, Lcom/taobao/sophix/e/f;->a(Landroid/app/Application;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-array v0, v3, [Ljava/lang/Object;

    const-string v5, "odex is illegal"

    aput-object v5, v0, v2

    .line 217
    invoke-static {v4, v1, v0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 218
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    new-array p1, v3, [Ljava/lang/Object;

    const-string v0, "fail to delete illegal odex file."

    aput-object v0, p1, v2

    .line 219
    invoke-static {v4, v1, p1}, Lcom/taobao/sophix/e/d;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 220
    new-instance p1, Lcom/taobao/sophix/a/b;

    const/16 v0, 0x50

    const-string v1, "fail to delete odex file."

    invoke-direct {p1, v0, v1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw p1

    :cond_2
    new-array p1, v3, [Ljava/lang/Object;

    const-string v0, "odex not exist"

    aput-object v0, p1, v2

    .line 224
    invoke-static {v4, v1, p1}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_3
    :goto_0
    return v2
.end method

.method static synthetic e()Ljava/util/List;
    .locals 1

    .line 47
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->f()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method private declared-synchronized e(Ljava/io/File;)V
    .locals 4

    monitor-enter p0

    :try_start_0
    const-string v0, "ColdDexManager"

    const-string v1, "doOptPatch start"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    .line 230
    invoke-static {v0, v1, v3}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 231
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {v0}, Lcom/taobao/sophix/e/f;->a(Landroid/app/Application;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "ColdDexManager"

    const-string v0, "doOptPatch"

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const-string v3, "skip in main process"

    aput-object v3, v1, v2

    .line 232
    invoke-static {p1, v0, v1}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 233
    monitor-exit p0

    return-void

    .line 235
    :cond_0
    :try_start_1
    sget-boolean v0, Lcom/taobao/sophix/b/a/a/b;->a:Z

    if-eqz v0, :cond_2

    .line 236
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_1

    .line 237
    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/b;->i(Ljava/io/File;)V

    goto :goto_0

    :cond_1
    const-string p1, "ColdDexManager"

    const-string v0, "android version >=29, skip preload under enhanced."

    new-array v1, v2, [Ljava/lang/Object;

    .line 239
    invoke-static {p1, v0, v1}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_0

    .line 242
    :cond_2
    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/b;->j(Ljava/io/File;)V

    .line 243
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x14

    if-le v0, v1, :cond_3

    .line 244
    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/b;->h(Ljava/io/File;)V

    goto :goto_0

    .line 246
    :cond_3
    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/b;->f(Ljava/io/File;)V

    .line 249
    :goto_0
    sget-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v0, "sophix_system_fingerprint"

    sget-object v1, Landroid/os/Build;->FINGERPRINT:Ljava/lang/String;

    invoke-static {p1, v0, v1}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 250
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private static f()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/Class;",
            ">;"
        }
    .end annotation

    .line 274
    sget-object v0, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    .line 275
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 276
    invoke-static {v1, v0}, Lcom/taobao/sophix/b/a/a/b;->c(Ljava/util/List;Ljava/lang/Class;)V

    .line 277
    invoke-static {v1, v0}, Lcom/taobao/sophix/b/a/a/b;->b(Ljava/util/List;Ljava/lang/Class;)V

    .line 278
    invoke-static {v1, v0}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/util/List;Ljava/lang/Class;)V

    return-object v1
.end method

.method private f(Ljava/io/File;)V
    .locals 5

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "ColdDexManager"

    const-string v3, "optProcessedBaseDexFiles start"

    .line 253
    invoke-static {v2, v3, v1}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 254
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    const-string v3, "classes.dex"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 255
    invoke-direct {p0, v1}, Lcom/taobao/sophix/b/a/a/b;->i(Ljava/io/File;)V

    .line 256
    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v2, "SP_BASE_DEX_COUNT"

    invoke-static {v1, v2, v0}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    .line 258
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "classes"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".dex"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 259
    invoke-direct {p0, v1}, Lcom/taobao/sophix/b/a/a/b;->g(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 262
    invoke-direct {p0, v1}, Lcom/taobao/sophix/b/a/a/b;->i(Ljava/io/File;)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 260
    :cond_0
    new-instance p1, Lcom/taobao/sophix/a/b;

    const/16 v0, 0x69

    const-string v1, "processBaseDexFiles fail"

    invoke-direct {p1, v0, v1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw p1

    :cond_1
    return-void
.end method

.method private static g()Ljava/lang/String;
    .locals 7

    .line 460
    sget-object v0, Lcom/taobao/sophix/b/a/a/b;->d:Ljava/lang/String;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    .line 462
    :try_start_0
    const-class v1, Landroid/content/pm/ApplicationInfo;

    const-string v2, "primaryCpuAbi"

    invoke-static {v1, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sget-object v2, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    .line 463
    invoke-virtual {v2}, Landroid/app/Application;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "dalvik.system.VMRuntime"

    .line 464
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v3, "getInstructionSet"

    const/4 v4, 0x1

    new-array v5, v4, [Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    aput-object v6, v5, v0

    invoke-static {v2, v3, v5}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x0

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v0

    .line 465
    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sput-object v1, Lcom/taobao/sophix/b/a/a/b;->d:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v2, "ColdDexManager"

    const-string v3, "fail to get primary cpu abi"

    .line 467
    invoke-static {v2, v3, v1, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 470
    :cond_0
    :goto_0
    sget-object v0, Lcom/taobao/sophix/b/a/a/b;->d:Ljava/lang/String;

    return-object v0
.end method

.method private g(Ljava/io/File;)Z
    .locals 3

    .line 268
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 269
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p1

    const-string v2, "classes.dex"

    invoke-direct {v1, p1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    .line 270
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->b()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/util/List;)[Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, p1, v1}, Lcom/taobao/sophix/core/dex/SophixNative;->removeClassesInBase(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private h(Ljava/io/File;)V
    .locals 13

    const-string v0, "fail to mark kept methods"

    const-string v1, "classes.dex"

    const-string v2, "sophix-merged.zip"

    const-string v3, ".dex"

    const-string v4, "classes"

    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/Object;

    const-string v7, "ColdDexManager"

    const-string v8, "optMergedAllDexFiles start"

    .line 324
    invoke-static {v7, v8, v6}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 v6, 0x0

    :try_start_0
    const-string v8, ".tmp"

    .line 327
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v9

    invoke-static {v2, v8, v9}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v8

    .line 328
    new-instance v9, Ljava/util/zip/ZipOutputStream;

    new-instance v10, Ljava/io/FileOutputStream;

    invoke-direct {v10, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v9, v10}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 329
    :try_start_1
    new-instance v6, Ljava/util/zip/ZipEntry;

    invoke-direct {v6, v1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 330
    invoke-virtual {v9, v6}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 331
    new-instance v6, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v6, v10, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 333
    invoke-static {v1, v9}, Lcom/taobao/sophix/e/b;->a(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 334
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    .line 335
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 338
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v6

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v11, 0x1

    .line 339
    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v6, v10}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1b

    if-ge v6, v10, :cond_1

    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->c()Z

    move-result v6

    if-eqz v6, :cond_1

    .line 342
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->b()Ljava/util/List;

    move-result-object v10

    invoke-static {v10}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/util/List;)[Ljava/lang/String;

    move-result-object v10

    invoke-static {v6, v10}, Lcom/taobao/sophix/core/dex/SophixNative;->markKeptMethods(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    goto :goto_0

    :cond_0
    new-array p1, v5, [Ljava/lang/Object;

    .line 343
    invoke-static {v7, v0, p1}, Lcom/taobao/sophix/e/d;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 344
    new-instance p1, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x6a

    invoke-direct {p1, v1, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 347
    :goto_1
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 348
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "append dex file "

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " to jar"

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v10, v5, [Ljava/lang/Object;

    invoke-static {v7, v6, v10}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 349
    new-instance v6, Ljava/util/zip/ZipEntry;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v0, v11

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v6, v10}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 350
    invoke-virtual {v9, v6}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 351
    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 352
    invoke-static {v6, v9}, Lcom/taobao/sophix/e/b;->a(Ljava/io/InputStream;Ljava/io/OutputStream;)V

    .line 353
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V

    .line 354
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 356
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v6

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v6, v10}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 359
    :cond_2
    invoke-virtual {v9}, Ljava/util/zip/ZipOutputStream;->close()V

    .line 361
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 362
    invoke-virtual {v8, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 367
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge p1, v1, :cond_3

    .line 368
    invoke-direct {p0, v0}, Lcom/taobao/sophix/b/a/a/b;->i(Ljava/io/File;)V

    goto :goto_2

    :cond_3
    const-string p1, "android version >=29, skip preload."

    new-array v0, v5, [Ljava/lang/Object;

    .line 370
    invoke-static {v7, p1, v0}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 376
    :goto_2
    invoke-static {v9}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    return-void

    .line 364
    :cond_4
    :try_start_2
    new-instance p1, Ljava/io/IOException;

    const-string v0, "fail to rename"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p1

    move-object v6, v9

    goto :goto_4

    :catch_0
    move-exception p1

    move-object v6, v9

    goto :goto_3

    :catchall_1
    move-exception p1

    goto :goto_4

    :catch_1
    move-exception p1

    .line 374
    :goto_3
    :try_start_3
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x6b

    invoke-direct {v0, v1, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 376
    :goto_4
    invoke-static {v6}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 377
    throw p1
.end method

.method private i(Ljava/io/File;)V
    .locals 13

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    .line 381
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "ColdDexManager"

    const-string v4, "preloadDex start"

    invoke-static {v2, v4, v1}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 382
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 384
    new-instance v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 387
    :try_start_0
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x17

    if-eq v6, v7, :cond_0

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x15

    if-lt v6, v7, :cond_0

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1a

    if-ge v6, v7, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/32 v8, 0x1e8480

    cmp-long v10, v6, v8

    if-lez v10, :cond_0

    .line 388
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v6, v7}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    const-string v6, "preloadDex switch to traditional odex"

    new-array v7, v3, [Ljava/lang/Object;

    .line 389
    invoke-static {v2, v6, v7}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 390
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v6, v3}, Ldalvik/system/DexFile;->loadDex(Ljava/lang/String;Ljava/lang/String;I)Ldalvik/system/DexFile;

    goto :goto_0

    .line 393
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v6

    invoke-static {p1, v6, v3}, Ldalvik/system/DexFile;->loadDex(Ljava/lang/String;Ljava/lang/String;I)Ldalvik/system/DexFile;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 398
    :cond_1
    :goto_0
    invoke-direct {p0, v1}, Lcom/taobao/sophix/b/a/a/b;->c(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    .line 402
    invoke-static {p1}, Lcom/taobao/sophix/e/e;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v6, 0x3e8

    move-wide v8, v6

    .line 403
    :cond_2
    :goto_1
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_3

    invoke-static {p1}, Lcom/taobao/sophix/e/e;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    .line 404
    :cond_3
    invoke-static {p1}, Lcom/taobao/sophix/e/e;->a(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 406
    :try_start_1
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "preloadDex wait dexopt "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v8, v9}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "ms"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-array v11, v3, [Ljava/lang/Object;

    invoke-static {v2, v10, v11}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 407
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    nop

    :goto_2
    const-wide/16 v10, 0x1388

    cmp-long v12, v8, v10

    if-gez v12, :cond_4

    add-long/2addr v8, v6

    goto :goto_1

    .line 412
    :cond_4
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_2

    new-array v6, v3, [Ljava/lang/Object;

    const-string v7, "preloadDex signature is always empty, abandon."

    .line 413
    invoke-static {v2, v7, v6}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_5
    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    const-string v7, "time consumed(ms)"

    aput-object v7, v6, v3

    .line 418
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v4

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    aput-object v3, v6, v0

    const-string v0, "preloadDex end"

    invoke-static {v2, v0, v6}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 419
    invoke-static {p1, v1}, Lcom/taobao/sophix/e/h;->a(Ljava/io/File;Ljava/lang/String;)V

    return-void

    :catch_1
    move-exception p1

    .line 396
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x66

    invoke-direct {v0, v1, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v0
.end method

.method private j(Ljava/io/File;)V
    .locals 10

    const-string v0, "SP_BASE_DEX_COUNT"

    const-string v1, "classes.dex"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    const-string v4, "ColdDexManager"

    const-string v5, "extractAllBaseDexFiles start"

    .line 474
    invoke-static {v4, v5, v3}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 v3, 0x0

    .line 479
    :try_start_0
    new-instance v4, Ljava/util/zip/ZipFile;

    invoke-direct {v4, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 480
    :try_start_1
    sget-object v5, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v5}, Landroid/app/Application;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v5

    iget-object v5, v5, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    .line 481
    new-instance v6, Ljava/util/zip/ZipFile;

    invoke-direct {v6, v5}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 486
    :try_start_2
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    .line 487
    invoke-virtual {v4, v1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 489
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 490
    invoke-direct {p0, v4, v3, v5}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Ljava/lang/String;)V

    .line 494
    :cond_0
    sget-object v3, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {v3, v0, v2}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;I)V

    .line 495
    invoke-virtual {v6}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v3

    .line 496
    :cond_1
    :goto_0
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 497
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/zip/ZipEntry;

    .line 498
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, "classes"

    .line 499
    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    const-string v8, ".dex"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    .line 500
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const-string v7, "classes1.dex"

    .line 501
    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v9, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 502
    invoke-direct {p0, v6, v5, v7}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 506
    :cond_3
    sget-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-static {p1, v0, v2}, Lcom/taobao/sophix/e/i;->b(Landroid/content/Context;Ljava/lang/String;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 508
    invoke-static {v4}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    .line 509
    invoke-static {v6}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    return-void

    :catchall_0
    move-exception p1

    goto :goto_2

    :catch_0
    move-exception p1

    goto :goto_1

    :catchall_1
    move-exception p1

    move-object v6, v3

    goto :goto_3

    :catch_1
    move-exception p1

    move-object v4, v3

    .line 483
    :goto_1
    :try_start_3
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x67

    invoke-direct {v0, v1, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :catchall_2
    move-exception p1

    move-object v6, v3

    :goto_2
    move-object v3, v4

    .line 508
    :goto_3
    invoke-static {v3}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    .line 509
    invoke-static {v6}, Lcom/taobao/sophix/e/b;->a(Ljava/util/zip/ZipFile;)V

    .line 510
    throw p1
.end method

.method private k(Ljava/io/File;)V
    .locals 10

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "doApplyPatch"

    const-string v3, "ColdDexManager"

    .line 529
    invoke-static {v3, v2, v1}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 530
    new-instance v1, Lcom/taobao/sophix/b/a/a/a;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-direct {v1, v4}, Lcom/taobao/sophix/b/a/a/a;-><init>(Ljava/lang/ClassLoader;)V

    .line 531
    sget-boolean v4, Lcom/taobao/sophix/b/a/a/b;->a:Z

    if-eqz v4, :cond_0

    .line 532
    invoke-virtual {v1, p1}, Lcom/taobao/sophix/b/a/a/a;->a(Ljava/io/File;)V

    goto/16 :goto_1

    .line 533
    :cond_0
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x15

    if-lt v4, v5, :cond_1

    .line 534
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    const-string v2, "sophix-merged.zip"

    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 535
    invoke-virtual {v1, v0}, Lcom/taobao/sophix/b/a/a/a;->a(Ljava/io/File;)V

    goto :goto_1

    .line 538
    :cond_1
    sget-object v4, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    const-string v5, "SP_BASE_DEX_COUNT"

    invoke-static {v4, v5, v0}, Lcom/taobao/sophix/e/i;->a(Landroid/content/Context;Ljava/lang/String;I)I

    move-result v4

    .line 539
    new-instance v5, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v6

    const-string v7, "classes.dex"

    invoke-direct {v5, v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v6, 0x0

    :goto_0
    if-gt v6, v4, :cond_3

    .line 541
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 545
    invoke-virtual {v1, v5}, Lcom/taobao/sophix/b/a/a/a;->a(Ljava/io/File;)V

    add-int/lit8 v6, v6, 0x1

    .line 547
    new-instance v5, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "classes"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, ".dex"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v5, v7, v8}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/Object;

    const-string v1, "file not exist"

    aput-object v1, p1, v0

    .line 542
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, p1, v1

    invoke-static {v3, v2, p1}, Lcom/taobao/sophix/e/d;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 543
    new-instance p1, Lcom/taobao/sophix/a/b;

    const/16 v0, 0x4f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "file not exist:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw p1

    :cond_3
    :goto_1
    return-void
.end method


# virtual methods
.method public a(Ljava/io/File;)Z
    .locals 2

    .line 101
    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/b;->b(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 102
    iget-object v0, p0, Lcom/taobao/sophix/b/a/a/b;->b:Lcom/taobao/sophix/c/c;

    invoke-virtual {v0}, Lcom/taobao/sophix/c/c;->a()V

    .line 103
    iget-object v0, p0, Lcom/taobao/sophix/b/a/a/b;->b:Lcom/taobao/sophix/c/c;

    const-string v1, "181"

    iput-object v1, v0, Lcom/taobao/sophix/c/c;->c:Ljava/lang/String;

    .line 104
    iget-object v0, p0, Lcom/taobao/sophix/b/a/a/b;->b:Lcom/taobao/sophix/c/c;

    invoke-static {v0}, Lcom/taobao/sophix/c/b;->a(Lcom/taobao/sophix/c/c;)V

    .line 106
    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/b;->k(Ljava/io/File;)V

    const/4 p1, 0x1

    return p1

    .line 110
    :cond_0
    new-instance v0, Lcom/taobao/sophix/b/a/a/b$1;

    invoke-direct {v0, p0, p1}, Lcom/taobao/sophix/b/a/a/b$1;-><init>(Lcom/taobao/sophix/b/a/a/b;Ljava/io/File;)V

    invoke-static {v0}, Lcom/taobao/sophix/e/k;->a(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    return p1
.end method

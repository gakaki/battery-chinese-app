.class Lcom/taobao/sophix/b/a/a/a;
.super Ldalvik/system/PathClassLoader;
.source "Sophix"

# interfaces
.implements Lcom/taobao/sophix/core/dex/ILibPathLoader;


# instance fields
.field private final a:Z

.field private final b:Ljava/lang/reflect/Method;

.field private final c:Ljava/lang/reflect/Method;

.field private final d:Ljava/lang/reflect/Method;

.field private final e:Ljava/lang/reflect/Method;

.field private final f:Ljava/lang/reflect/Method;

.field private final g:Ljava/lang/reflect/Method;

.field private h:Ljava/lang/ClassLoader;

.field private i:Ljava/lang/ClassLoader;

.field private j:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldalvik/system/DexFile;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Ljava/lang/ClassLoader;)V
    .locals 5

    .line 54
    invoke-virtual {p1}, Ljava/lang/ClassLoader;->getParent()Ljava/lang/ClassLoader;

    move-result-object v0

    const-string v1, ""

    invoke-direct {p0, v1, v0}, Ldalvik/system/PathClassLoader;-><init>(Ljava/lang/String;Ljava/lang/ClassLoader;)V

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/taobao/sophix/b/a/a/a;->j:Ljava/util/List;

    .line 57
    :try_start_0
    monitor-enter p1
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    .line 58
    :try_start_1
    const-class v0, Ljava/lang/ClassLoader;

    const-string v1, "parent"

    invoke-static {v0, v1}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 59
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 60
    :try_start_2
    iput-object p1, p0, Lcom/taobao/sophix/b/a/a/a;->h:Ljava/lang/ClassLoader;

    .line 62
    const-class p1, Ljava/lang/ClassLoader;

    const-string v0, "findLibrary"

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {p1, v0, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/sophix/b/a/a/a;->c:Ljava/lang/reflect/Method;

    .line 63
    const-class p1, Ljava/lang/ClassLoader;

    const-string v0, "findClass"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v4

    invoke-static {p1, v0, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/sophix/b/a/a/a;->d:Ljava/lang/reflect/Method;

    .line 64
    const-class p1, Ljava/lang/ClassLoader;

    const-string v0, "findResource"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v4

    invoke-static {p1, v0, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/sophix/b/a/a/a;->b:Ljava/lang/reflect/Method;

    .line 65
    const-class p1, Ljava/lang/ClassLoader;

    const-string v0, "findLoadedClass"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v4

    invoke-static {p1, v0, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/sophix/b/a/a/a;->e:Ljava/lang/reflect/Method;

    .line 66
    const-class p1, Ljava/lang/ClassLoader;

    const-string v0, "getPackage"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v4

    invoke-static {p1, v0, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/sophix/b/a/a/a;->g:Ljava/lang/reflect/Method;

    .line 67
    const-class p1, Ljava/lang/ClassLoader;

    const-string v0, "findResources"

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/lang/String;

    aput-object v3, v2, v4

    invoke-static {p1, v0, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/sophix/b/a/a/a;->f:Ljava/lang/reflect/Method;

    const-string p1, "zaszun#"

    const-string v0, "s"

    const-string v2, "m"

    .line 69
    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "z"

    const-string v2, "s"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "#"

    const-string v2, "g"

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 70
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-ne p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 71
    :goto_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v0, v2, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 72
    :goto_1
    sget-boolean v2, Lcom/taobao/sophix/b/a/a/b;->a:Z

    if-nez v2, :cond_2

    if-nez v0, :cond_3

    if-nez p1, :cond_3

    sget-boolean v2, Lcom/taobao/sophix/b/b;->f:Z

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :cond_3
    :goto_2
    iput-boolean v1, p0, Lcom/taobao/sophix/b/a/a/a;->a:Z

    if-eqz v1, :cond_4

    move-object v1, p0

    goto :goto_3

    .line 75
    :cond_4
    iget-object v1, p0, Lcom/taobao/sophix/b/a/a/a;->h:Ljava/lang/ClassLoader;

    :goto_3
    iput-object v1, p0, Lcom/taobao/sophix/b/a/a/a;->i:Ljava/lang/ClassLoader;

    .line 77
    iget-boolean v1, p0, Lcom/taobao/sophix/b/a/a/a;->a:Z

    if-eqz v1, :cond_6

    .line 78
    sget-object v1, Lcom/taobao/sophix/e/g;->a:Ljava/lang/Class;

    const-string v2, "mPackageInfo"

    invoke-static {v1, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    sget-object v2, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    .line 79
    invoke-virtual {v2}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 80
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    const-string v3, "mClassLoader"

    invoke-static {v2, v3}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v2

    invoke-virtual {v2, v1, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 81
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/Thread;->setContextClassLoader(Ljava/lang/ClassLoader;)V

    if-eqz v0, :cond_5

    .line 84
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->c()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 85
    sget-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/a;->a(Landroid/app/Application;)Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/a;->b(Ljava/lang/Object;)V

    .line 86
    invoke-direct {p0}, Lcom/taobao/sophix/b/a/a/a;->a()V

    goto :goto_4

    :cond_5
    if-eqz p1, :cond_6

    .line 89
    sget-object p1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/a;->a(Landroid/app/Application;)Ljava/lang/Object;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/a;->a(Ljava/lang/Object;)V

    .line 90
    invoke-direct {p0}, Lcom/taobao/sophix/b/a/a/a;->a()V
    :try_end_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_2 .. :try_end_2} :catch_0

    :cond_6
    :goto_4
    return-void

    :catchall_0
    move-exception v0

    .line 59
    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    .line 98
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x56

    invoke-direct {v0, v1, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p1

    .line 96
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x55

    invoke-direct {v0, v1, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v0

    :catch_2
    move-exception p1

    .line 94
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x54

    invoke-direct {v0, v1, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v0
.end method

.method private a(Landroid/app/Application;)Ljava/lang/Object;
    .locals 2

    .line 103
    const-class v0, Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "dexCache"

    invoke-static {v0, v1}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method private a()V
    .locals 3

    .line 107
    const-class v0, Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "classLoader"

    invoke-static {v0, v1}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 109
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->b()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 110
    invoke-virtual {v0, v2, p0}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private a(Ljava/lang/Object;)V
    .locals 3

    .line 116
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "resolvedTypes"

    invoke-static {v0, v1}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    check-cast p1, [Ljava/lang/Object;

    .line 117
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->b()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 118
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 119
    aget-object v2, p1, v1

    check-cast v2, Ljava/lang/Class;

    .line 120
    invoke-direct {p0, v2, v0}, Lcom/taobao/sophix/b/a/a/a;->a(Ljava/lang/Class;Ljava/util/List;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v2, 0x0

    .line 121
    aput-object v2, p1, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalAccessException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void

    :catch_0
    move-exception p1

    .line 127
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x56

    invoke-direct {v0, v1, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v0

    :catch_1
    move-exception p1

    .line 125
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x55

    invoke-direct {v0, v1, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v0
.end method

.method private a(Ljava/lang/Class;Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class;",
            "Ljava/util/List<",
            "Ljava/lang/Class;",
            ">;)Z"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 139
    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 140
    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 142
    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/a;->a(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private a(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "com.taobao.sophix."

    .line 146
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.ali.fixHelper"

    .line 147
    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method private b(Ljava/lang/Object;)V
    .locals 3

    .line 132
    new-instance v0, Ljava/io/File;

    sget-object v1, Lcom/taobao/sophix/b/b;->d:Ljava/io/File;

    const-string v2, "sophix.mkbm"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 133
    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/taobao/sophix/core/dex/SophixNative;->clearResolvedCache(Ljava/lang/String;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 134
    :cond_0
    new-instance p1, Lcom/taobao/sophix/a/b;

    const/16 v0, 0x4e

    const-string v1, "fail to clear cache! abort cold fix"

    invoke-direct {p1, v0, v1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw p1
.end method


# virtual methods
.method a(Ljava/io/File;)V
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 151
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "ColdClassLoader"

    const-string v3, "addDexFile"

    invoke-static {v1, v3, v0}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 154
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/taobao/sophix/b/a/a/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v2}, Ldalvik/system/DexFile;->loadDex(Ljava/lang/String;Ljava/lang/String;I)Ldalvik/system/DexFile;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 158
    iget-object v0, p0, Lcom/taobao/sophix/b/a/a/a;->j:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :catch_0
    move-exception p1

    .line 156
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x51

    invoke-direct {v0, v1, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v0
.end method

.method public findClass(Ljava/lang/String;)Ljava/lang/Class;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 163
    invoke-direct {p0, p1}, Lcom/taobao/sophix/b/a/a/a;->a(Ljava/lang/String;)Z

    move-result v0

    .line 165
    iget-boolean v1, p0, Lcom/taobao/sophix/b/a/a/a;->a:Z

    const-string v2, "ColdClassLoader"

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    .line 167
    :try_start_0
    iget-object v1, p0, Lcom/taobao/sophix/b/a/a/a;->e:Ljava/lang/reflect/Method;

    iget-object v5, p0, Lcom/taobao/sophix/b/a/a/a;->h:Ljava/lang/ClassLoader;

    new-array v6, v3, [Ljava/lang/Object;

    aput-object p1, v6, v4

    invoke-virtual {v1, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Class;

    if-eqz v1, :cond_2

    if-eqz v0, :cond_0

    return-object v1

    .line 172
    :cond_0
    invoke-static {}, Lcom/taobao/sophix/b/a/a/b;->b()Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Class;

    .line 173
    invoke-virtual {v6, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v6, :cond_1

    return-object v1

    :catch_0
    move-exception v1

    .line 179
    invoke-static {}, Lcom/taobao/sophix/SophixManager;->getInstance()Lcom/taobao/sophix/SophixManager;

    move-result-object v5

    check-cast v5, Lcom/taobao/sophix/a/e;

    invoke-virtual {v5}, Lcom/taobao/sophix/a/e;->a()Z

    move-result v5

    if-eqz v5, :cond_2

    .line 180
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "findClass fail to find loaded class: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-array v6, v3, [Ljava/lang/Object;

    aput-object v1, v6, v4

    invoke-static {v2, v5, v6}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    :cond_2
    if-eqz v0, :cond_3

    .line 187
    :try_start_1
    iget-object v0, p0, Lcom/taobao/sophix/b/a/a/a;->d:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/taobao/sophix/b/a/a/a;->h:Ljava/lang/ClassLoader;

    new-array v5, v3, [Ljava/lang/Object;

    aput-object p1, v5, v4

    invoke-virtual {v0, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-object v0

    :catch_1
    move-exception v0

    .line 189
    invoke-static {}, Lcom/taobao/sophix/SophixManager;->getInstance()Lcom/taobao/sophix/SophixManager;

    move-result-object v1

    check-cast v1, Lcom/taobao/sophix/a/e;

    invoke-virtual {v1}, Lcom/taobao/sophix/a/e;->a()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 190
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "findClass fail to find kept class: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v5, v4, [Ljava/lang/Object;

    invoke-static {v2, v1, v0, v5}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 195
    :cond_3
    iget-object v0, p0, Lcom/taobao/sophix/b/a/a/a;->j:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldalvik/system/DexFile;

    .line 196
    iget-object v5, p0, Lcom/taobao/sophix/b/a/a/a;->i:Ljava/lang/ClassLoader;

    invoke-virtual {v1, p1, v5}, Ldalvik/system/DexFile;->loadClass(Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_4

    return-object v1

    .line 204
    :cond_5
    :try_start_2
    iget-object v0, p0, Lcom/taobao/sophix/b/a/a/a;->d:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/taobao/sophix/b/a/a/a;->h:Ljava/lang/ClassLoader;

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v4

    invoke-virtual {v0, v1, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    if-eqz v0, :cond_6

    return-object v0

    :catch_2
    move-exception v0

    .line 209
    invoke-static {}, Lcom/taobao/sophix/SophixManager;->getInstance()Lcom/taobao/sophix/SophixManager;

    move-result-object v1

    check-cast v1, Lcom/taobao/sophix/a/e;

    invoke-virtual {v1}, Lcom/taobao/sophix/a/e;->a()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 210
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "findClass fail to find: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {v2, p1, v0, v1}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 214
    :cond_6
    new-instance p1, Ljava/lang/ClassNotFoundException;

    invoke-direct {p1}, Ljava/lang/ClassNotFoundException;-><init>()V

    throw p1
.end method

.method public findLibrary(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    .line 220
    :try_start_0
    iget-object v1, p0, Lcom/taobao/sophix/b/a/a/a;->c:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/taobao/sophix/b/a/a/a;->h:Ljava/lang/ClassLoader;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "ColdClassLoader"

    const-string v2, "findLibrary"

    .line 222
    invoke-static {v1, v2, p1, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method public findResource(Ljava/lang/String;)Ljava/net/URL;
    .locals 5

    const-string v0, "ColdClassLoader"

    const/4 v1, 0x0

    .line 230
    :try_start_0
    new-instance v2, Ljava/util/zip/ZipFile;

    sget-object v3, Lcom/taobao/sophix/b/b;->c:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/zip/ZipFile;-><init>(Ljava/lang/String;)V

    .line 231
    invoke-virtual {v2, p1}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 233
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "jar:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lcom/taobao/sophix/b/b;->c:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->toURI()Ljava/net/URI;

    move-result-object v3

    invoke-virtual {v3}, Ljava/net/URI;->toURL()Ljava/net/URL;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "!/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 234
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    return-object v3

    .line 237
    :cond_0
    iget-object v2, p0, Lcom/taobao/sophix/b/a/a/a;->b:Ljava/lang/reflect/Method;

    iget-object v3, p0, Lcom/taobao/sophix/b/a/a/a;->h:Ljava/lang/ClassLoader;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/net/URL;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_1

    return-object v2

    :catch_0
    move-exception v2

    new-array v3, v1, [Ljava/lang/Object;

    const-string v4, "findResource"

    .line 242
    invoke-static {v0, v4, v2, v3}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    .line 245
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "findResource don\'t find "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, p1, v1}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 p1, 0x0

    return-object p1
.end method

.method protected findResources(Ljava/lang/String;)Ljava/util/Enumeration;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Enumeration<",
            "Ljava/net/URL;",
            ">;"
        }
    .end annotation

    .line 252
    invoke-super {p0, p1}, Ldalvik/system/PathClassLoader;->findResources(Ljava/lang/String;)Ljava/util/Enumeration;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 253
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    .line 259
    :try_start_0
    iget-object v2, p0, Lcom/taobao/sophix/b/a/a/a;->f:Ljava/lang/reflect/Method;

    iget-object v3, p0, Lcom/taobao/sophix/b/a/a/a;->h:Ljava/lang/ClassLoader;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Enumeration;

    if-eqz v2, :cond_1

    .line 260
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    return-object v2

    :catch_0
    move-exception v2

    .line 264
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getResources appClassLoader name:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    const-string v3, "ColdClassLoader"

    invoke-static {v3, p1, v2, v1}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    :cond_1
    return-object v0
.end method

.method public getLdLibraryPath()Ljava/lang/String;
    .locals 5

    const-string v0, "getLdLibraryPath"

    .line 282
    iget-object v1, p0, Lcom/taobao/sophix/b/a/a/a;->h:Ljava/lang/ClassLoader;

    instance-of v1, v1, Ldalvik/system/BaseDexClassLoader;

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    .line 284
    :try_start_0
    const-class v2, Ldalvik/system/BaseDexClassLoader;

    new-array v3, v1, [Ljava/lang/Class;

    invoke-static {v2, v0, v3}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object v3, p0, Lcom/taobao/sophix/b/a/a/a;->h:Ljava/lang/ClassLoader;

    new-array v4, v1, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception v2

    new-array v1, v1, [Ljava/lang/Object;

    const-string v3, "ColdClassLoader"

    .line 286
    invoke-static {v3, v0, v2, v1}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPackage(Ljava/lang/String;)Ljava/lang/Package;
    .locals 4

    const/4 v0, 0x0

    .line 273
    :try_start_0
    iget-object v1, p0, Lcom/taobao/sophix/b/a/a/a;->g:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/taobao/sophix/b/a/a/a;->h:Ljava/lang/ClassLoader;

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v0

    invoke-virtual {v1, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Package;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception p1

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "ColdClassLoader"

    const-string v2, "getPackage"

    .line 275
    invoke-static {v1, v2, p1, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    const/4 p1, 0x0

    return-object p1
.end method

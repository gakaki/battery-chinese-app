.class public Lcom/taobao/sophix/b/a/b/b;
.super Ljava/lang/Object;
.source "Sophix"

# interfaces
.implements Lcom/taobao/sophix/b/a/a;


# static fields
.field private static a:Z = true


# instance fields
.field private b:Lcom/taobao/sophix/b/a/b/a;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 35
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_2

    .line 36
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-eq v0, v1, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x16

    if-ne v0, v1, :cond_2

    .line 37
    :cond_0
    sget-object v0, Landroid/os/Build;->SUPPORTED_64_BIT_ABIS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, v0, v3

    const-string v5, "arm64-v8a"

    .line 38
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 39
    sput-boolean v2, Lcom/taobao/sophix/b/a/b/b;->a:Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 44
    :cond_2
    invoke-static {}, Lcom/taobao/sophix/core/dex/SophixNative;->initHotNative()Z

    move-result v0

    sput-boolean v0, Lcom/taobao/sophix/b/a/b/b;->a:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Lcom/taobao/sophix/b/a/b/a;

    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/taobao/sophix/b/a/b/a;-><init>(Ljava/lang/ClassLoader;)V

    iput-object v0, p0, Lcom/taobao/sophix/b/a/b/b;->b:Lcom/taobao/sophix/b/a/b/a;

    return-void
.end method

.method public static a()Z
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    .line 52
    sget-boolean v1, Lcom/taobao/sophix/b/a/b/b;->a:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "HotDexManager"

    const-string v2, "isSupport"

    invoke-static {v1, v2, v0}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 53
    sget-boolean v0, Lcom/taobao/sophix/b/a/b/b;->a:Z

    return v0
.end method

.method private a([Ljava/lang/Class;)[Ljava/lang/Class;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/Class<",
            "*>;)[",
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation

    .line 132
    array-length v0, p1

    new-array v0, v0, [Ljava/lang/Class;

    const/4 v1, 0x0

    .line 133
    :goto_0
    array-length v2, p1

    if-eq v1, v2, :cond_0

    .line 134
    aget-object v2, p1, v1

    .line 136
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 139
    :catch_0
    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method


# virtual methods
.method public a(Ljava/io/File;)Z
    .locals 17

    move-object/from16 v1, p0

    const/4 v0, 0x2

    new-array v2, v0, [Ljava/lang/Object;

    const-string v3, "sdk"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    .line 58
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-string v3, "patch"

    const-string v6, "HotDexManager"

    invoke-static {v6, v3, v2}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 59
    new-instance v2, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v7

    const-string v8, "hotfix-patch.odex"

    invoke-direct {v2, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 61
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_2

    .line 62
    invoke-static {v2}, Lcom/taobao/sophix/e/h;->b(Ljava/io/File;)Z

    move-result v7

    if-eqz v7, :cond_0

    new-array v7, v5, [Ljava/lang/Object;

    const-string v8, "verifyOpt odex is legal"

    aput-object v8, v7, v4

    .line 63
    invoke-static {v6, v3, v7}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const/4 v7, 0x0

    goto :goto_1

    :cond_0
    new-array v7, v5, [Ljava/lang/Object;

    const-string v8, "verifyOpt fail, try to delete opt file."

    aput-object v8, v7, v4

    .line 66
    invoke-static {v6, v3, v7}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 67
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_0

    :cond_1
    new-array v0, v5, [Ljava/lang/Object;

    const-string v2, "verifyOpt fail to delete opt file."

    aput-object v2, v0, v4

    .line 68
    invoke-static {v6, v3, v0}, Lcom/taobao/sophix/e/d;->e(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 69
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v2, 0x50

    const-string v3, "verifyOpt fail to delete opt file"

    invoke-direct {v0, v2, v3}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw v0

    :cond_2
    :goto_0
    const/4 v7, 0x1

    .line 73
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    .line 76
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11, v4}, Ldalvik/system/DexFile;->loadDex(Ljava/lang/String;Ljava/lang/String;I)Ldalvik/system/DexFile;

    move-result-object v10
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3

    .line 80
    iget-object v11, v1, Lcom/taobao/sophix/b/a/b/b;->b:Lcom/taobao/sophix/b/a/b/a;

    invoke-virtual {v11, v10}, Lcom/taobao/sophix/b/a/b/a;->a(Ldalvik/system/DexFile;)V

    new-array v11, v0, [Ljava/lang/Object;

    const-string v12, "loadDex time consumed(ms)"

    aput-object v12, v11, v4

    .line 81
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sub-long/2addr v12, v8

    invoke-static {v12, v13}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    aput-object v8, v11, v5

    invoke-static {v6, v3, v11}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    if-eqz v7, :cond_3

    .line 83
    invoke-static {v2}, Lcom/taobao/sophix/e/h;->c(Ljava/io/File;)V

    .line 86
    :cond_3
    invoke-virtual {v10}, Ldalvik/system/DexFile;->entries()Ljava/util/Enumeration;

    move-result-object v2

    .line 87
    :cond_4
    :goto_2
    invoke-interface {v2}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 88
    invoke-interface {v2}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 91
    :try_start_1
    sget-object v7, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v7}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v7

    invoke-static {v3, v5, v7}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 97
    :try_start_2
    iget-object v8, v1, Lcom/taobao/sophix/b/a/b/b;->b:Lcom/taobao/sophix/b/a/b/a;

    invoke-static {v3, v5, v8}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_2

    .line 101
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredConstructors()[Ljava/lang/reflect/Constructor;

    move-result-object v8

    array-length v9, v8

    const/4 v10, 0x0

    :goto_3
    const/4 v11, 0x3

    const/4 v12, 0x4

    const-string v13, "patch replaceMethod"

    if-ge v10, v9, :cond_7

    aget-object v14, v8, v10

    .line 102
    const-class v15, Lcom/taobao/sophix/core/dex/hot/MethodReplace;

    invoke-virtual {v14, v15}, Ljava/lang/reflect/Constructor;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v15

    if-eqz v15, :cond_5

    const/4 v15, 0x1

    goto :goto_4

    :cond_5
    const/4 v15, 0x0

    :goto_4
    if-eqz v15, :cond_6

    .line 106
    :try_start_3
    invoke-virtual {v14}, Ljava/lang/reflect/Constructor;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v15

    invoke-direct {v1, v15}, Lcom/taobao/sophix/b/a/b/b;->a([Ljava/lang/Class;)[Ljava/lang/Class;

    move-result-object v15

    invoke-virtual {v7, v15}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v15
    :try_end_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_3 .. :try_end_3} :catch_0

    new-array v12, v12, [Ljava/lang/Object;

    const-string v16, "oldConstructor"

    aput-object v16, v12, v4

    aput-object v15, v12, v5

    const-string v16, "newConstructor"

    aput-object v16, v12, v0

    aput-object v14, v12, v11

    .line 110
    invoke-static {v6, v13, v12}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 111
    invoke-static {v15, v14}, Lcom/taobao/sophix/core/dex/SophixNative;->replaceMethod(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_5

    :catch_0
    move-exception v0

    .line 108
    new-instance v2, Lcom/taobao/sophix/a/b;

    const/16 v3, 0x53

    invoke-direct {v2, v3, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v2

    :cond_6
    :goto_5
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 114
    :cond_7
    invoke-virtual {v3}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v3

    array-length v8, v3

    const/4 v9, 0x0

    :goto_6
    if-ge v9, v8, :cond_4

    aget-object v10, v3, v9

    .line 115
    const-class v14, Lcom/taobao/sophix/core/dex/hot/MethodReplace;

    invoke-virtual {v10, v14}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v14

    if-eqz v14, :cond_8

    const/4 v14, 0x1

    goto :goto_7

    :cond_8
    const/4 v14, 0x0

    :goto_7
    if-eqz v14, :cond_9

    .line 119
    :try_start_4
    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v15

    invoke-direct {v1, v15}, Lcom/taobao/sophix/b/a/b/b;->a([Ljava/lang/Class;)[Ljava/lang/Class;

    move-result-object v15

    invoke-virtual {v7, v14, v15}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v14
    :try_end_4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_4} :catch_1

    new-array v15, v12, [Ljava/lang/Object;

    const-string v16, "oldMethod"

    aput-object v16, v15, v4

    aput-object v14, v15, v5

    const-string v16, "newMethod"

    aput-object v16, v15, v0

    aput-object v10, v15, v11

    .line 123
    invoke-static {v6, v13, v15}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 124
    invoke-static {v14, v10}, Lcom/taobao/sophix/core/dex/SophixNative;->replaceMethod(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_8

    :catch_1
    move-exception v0

    .line 121
    new-instance v2, Lcom/taobao/sophix/a/b;

    const/16 v3, 0x54

    invoke-direct {v2, v3, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v2

    :cond_9
    :goto_8
    add-int/lit8 v9, v9, 0x1

    goto :goto_6

    :catch_2
    move-exception v0

    .line 99
    new-instance v2, Lcom/taobao/sophix/a/b;

    const/16 v3, 0x52

    invoke-direct {v2, v3, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v2

    :catchall_0
    nop

    goto/16 :goto_2

    :cond_a
    return v5

    :catch_3
    move-exception v0

    .line 78
    new-instance v2, Lcom/taobao/sophix/a/b;

    const/16 v3, 0x51

    invoke-direct {v2, v3, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v2
.end method

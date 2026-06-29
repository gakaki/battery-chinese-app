.class public Lcom/taobao/sophix/b/c;
.super Ljava/lang/Object;
.source "Sophix"


# static fields
.field private static a:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 9

    const-string v0, "init"

    const-string v1, "NativeLibManager"

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    sget-object v2, Lcom/taobao/sophix/b/c;->a:[Ljava/lang/String;

    if-eqz v2, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x0

    .line 58
    :try_start_0
    sget-object v3, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v3}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    .line 60
    sget-object v6, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v6}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6, v2}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 64
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x15

    if-lt v6, v7, :cond_1

    new-array v6, v5, [Ljava/lang/String;

    const-class v7, Landroid/content/pm/ApplicationInfo;

    const-string v8, "primaryCpuAbi"

    .line 67
    invoke-static {v7, v8}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v7

    .line 68
    invoke-virtual {v7, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    aput-object v3, v6, v2

    goto :goto_0

    :cond_1
    new-array v6, v4, [Ljava/lang/String;

    sget-object v3, Landroid/os/Build;->CPU_ABI:Ljava/lang/String;

    aput-object v3, v6, v2

    sget-object v3, Landroid/os/Build;->CPU_ABI2:Ljava/lang/String;

    aput-object v3, v6, v5

    :goto_0
    sput-object v6, Lcom/taobao/sophix/b/c;->a:[Ljava/lang/String;

    :cond_2
    new-array v3, v4, [Ljava/lang/Object;

    const-string v4, "primaryCpuAbis"

    aput-object v4, v3, v2

    .line 75
    sget-object v4, Lcom/taobao/sophix/b/c;->a:[Ljava/lang/String;

    invoke-static {v4}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-static {v1, v0, v3}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v3

    new-array v2, v2, [Ljava/lang/Object;

    .line 77
    invoke-static {v1, v0, v3, v2}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I

    :goto_1
    return-void
.end method

.method private a(Ljava/io/File;)Ljava/lang/Object;
    .locals 8

    const-string v0, "dalvik.system.DexPathList$Element"

    .line 318
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x4

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/io/File;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x1

    aput-object v3, v2, v5

    const-class v3, Ljava/io/File;

    const/4 v6, 0x2

    aput-object v3, v2, v6

    const-class v3, Ldalvik/system/DexFile;

    const/4 v7, 0x3

    aput-object v3, v2, v7

    invoke-static {v0, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    if-eqz v0, :cond_0

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    .line 321
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    aput-object p1, v1, v5

    const/4 p1, 0x0

    aput-object p1, v1, v6

    aput-object p1, v1, v7

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 323
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "make nativeElement fail no such constructor"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/reflect/Field;
    .locals 3

    .line 338
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_0

    .line 340
    :try_start_0
    invoke-static {v0, p2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    .line 338
    :catch_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_0

    .line 345
    :cond_0
    new-instance v0, Ljava/lang/Exception;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Field "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " not found in "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static a(Ljava/lang/String;)Ljava/util/Map;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 134
    sget-object v0, Lcom/taobao/sophix/b/c;->a:[Ljava/lang/String;

    const-string v1, "getLibPatchMap"

    const-string v2, "NativeLibManager"

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_4

    array-length v0, v0

    if-eqz v0, :cond_4

    .line 139
    :try_start_0
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 140
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 141
    invoke-virtual {v5}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    .line 142
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 143
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 144
    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 146
    sget-object v8, Lcom/taobao/sophix/b/c;->a:[Ljava/lang/String;

    array-length v9, v8

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v9, :cond_0

    aget-object v11, v8, v10

    const/4 v12, 0x0

    .line 147
    :goto_2
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v12, v13, :cond_2

    .line 148
    invoke-virtual {v7, v12}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v13

    .line 149
    invoke-virtual {v11, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_1

    .line 150
    invoke-interface {v0, v6, v13}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_3
    const/4 p0, 0x2

    new-array p0, p0, [Ljava/lang/Object;

    const-string v5, "libPatchMap"

    aput-object v5, p0, v3

    aput-object v0, p0, v4

    .line 156
    invoke-static {v2, v1, p0}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    move-exception p0

    .line 159
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x85

    invoke-direct {v0, v1, p0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v0

    :cond_4
    new-array p0, v4, [Ljava/lang/Object;

    const-string v0, "primaryCpuAbis is null"

    aput-object v0, p0, v3

    .line 135
    invoke-static {v2, v1, p0}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 136
    new-instance p0, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x84

    invoke-direct {p0, v1, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw p0
.end method

.method public static a()V
    .locals 19

    .line 249
    :try_start_0
    const-class v0, Lcom/taobao/sophix/b/c;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    .line 250
    sget-object v1, Lcom/taobao/sophix/b/b;->b:Landroid/app/Application;

    invoke-virtual {v1}, Landroid/app/Application;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    .line 252
    instance-of v2, v0, Ldalvik/system/BaseDexClassLoader;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-string v3, "NativeLibManager"

    const/4 v4, 0x0

    if-eqz v2, :cond_5

    .line 253
    :try_start_1
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    const-string v5, "com.taobao.sophix"

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 254
    const-class v2, Ldalvik/system/BaseDexClassLoader;

    const-string v5, "getLdLibraryPath"

    new-array v6, v4, [Ljava/lang/Class;

    invoke-static {v2, v5, v6}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    new-array v5, v4, [Ljava/lang/Object;

    invoke-virtual {v2, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 259
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/16 v5, 0x1d

    const-string v7, "createClassloaderNamespace"

    const-string v8, "com.android.internal.os.ClassLoaderFactory"

    const/4 v13, 0x3

    const/4 v15, 0x1

    if-lt v2, v5, :cond_2

    .line 261
    :try_start_2
    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v5, "com.android.internal.os.ClassLoaderFactory exits"

    new-array v12, v4, [Ljava/lang/Object;

    .line 262
    invoke-static {v3, v5, v12}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 263
    invoke-virtual {v2}, Ljava/lang/Class;->getDeclaredMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v5, 0x0

    .line 264
    :goto_0
    array-length v12, v2

    if-ge v5, v12, :cond_1

    .line 265
    aget-object v12, v2, v5

    const-string v6, "method name: "

    new-array v11, v15, [Ljava/lang/Object;

    .line 266
    invoke-virtual {v12}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v16

    aput-object v16, v11, v4

    invoke-static {v3, v6, v11}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 267
    invoke-virtual {v12}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v6

    .line 268
    invoke-virtual {v12}, Ljava/lang/reflect/Method;->getParameters()[Ljava/lang/reflect/Parameter;

    move-result-object v11

    const/4 v10, 0x0

    .line 269
    :goto_1
    invoke-virtual {v12}, Ljava/lang/reflect/Method;->getParameterCount()I

    move-result v9

    if-ge v10, v9, :cond_0

    .line 270
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "param["

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, "]: "

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-array v14, v13, [Ljava/lang/Object;

    aget-object v18, v6, v10

    aput-object v18, v14, v4

    const-string v18, " "

    aput-object v18, v14, v15

    aget-object v18, v11, v10

    const/16 v17, 0x2

    aput-object v18, v14, v17

    invoke-static {v3, v9, v14}, Lcom/taobao/sophix/e/d;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :catchall_0
    :try_start_3
    const-string v2, "com.android.internal.os.ClassLoaderFactory not exits"

    new-array v5, v4, [Ljava/lang/Object;

    .line 274
    invoke-static {v3, v2, v5}, Lcom/taobao/sophix/e/d;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 276
    :cond_1
    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x6

    new-array v5, v3, [Ljava/lang/Class;

    const-class v3, Ljava/lang/ClassLoader;

    aput-object v3, v5, v4

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v5, v15

    const-class v3, Ljava/lang/String;

    const/4 v6, 0x2

    aput-object v3, v5, v6

    const-class v3, Ljava/lang/String;

    aput-object v3, v5, v13

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x4

    aput-object v3, v5, v6

    const-class v3, Ljava/lang/String;

    const/4 v6, 0x5

    aput-object v3, v5, v6

    invoke-static {v2, v7, v5}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x6

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v4

    const/16 v1, 0xe

    .line 278
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v15

    const/4 v1, 0x2

    aput-object v0, v3, v1

    const/4 v0, 0x0

    aput-object v0, v3, v13

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v4, 0x4

    aput-object v1, v3, v4

    const/4 v1, 0x5

    aput-object v0, v3, v1

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_2

    .line 279
    :cond_2
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1b

    if-lt v2, v5, :cond_3

    .line 280
    invoke-static {v8}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x6

    new-array v5, v3, [Ljava/lang/Class;

    const-class v3, Ljava/lang/ClassLoader;

    aput-object v3, v5, v4

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v5, v15

    const-class v3, Ljava/lang/String;

    const/4 v6, 0x2

    aput-object v3, v5, v6

    const-class v3, Ljava/lang/String;

    aput-object v3, v5, v13

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x4

    aput-object v3, v5, v6

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x5

    aput-object v3, v5, v6

    invoke-static {v2, v7, v5}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x6

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v4

    const/16 v1, 0xe

    .line 282
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v15

    const/4 v1, 0x2

    aput-object v0, v3, v1

    const/4 v0, 0x0

    aput-object v0, v3, v13

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v5, 0x4

    aput-object v1, v3, v5

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v4, 0x5

    aput-object v1, v3, v4

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 283
    :cond_3
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x18

    if-lt v2, v5, :cond_4

    const-string v2, "com.android.internal.os.PathClassLoaderFactory"

    .line 284
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const/4 v3, 0x5

    new-array v5, v3, [Ljava/lang/Class;

    const-class v3, Ljava/lang/ClassLoader;

    aput-object v3, v5, v4

    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v3, v5, v15

    const-class v3, Ljava/lang/String;

    const/4 v6, 0x2

    aput-object v3, v5, v6

    const-class v3, Ljava/lang/String;

    aput-object v3, v5, v13

    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x4

    aput-object v3, v5, v6

    invoke-static {v2, v7, v5}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    const/4 v3, 0x5

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v1, v3, v4

    const/16 v1, 0xe

    .line 286
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v15

    const/4 v1, 0x2

    aput-object v0, v3, v1

    const/4 v0, 0x0

    aput-object v0, v3, v13

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v4, 0x4

    aput-object v1, v3, v4

    invoke-virtual {v2, v0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_4
    const-string v0, "classloader has processed it"

    new-array v1, v4, [Ljava/lang/Object;

    .line 288
    invoke-static {v3, v0, v1}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    goto :goto_2

    :cond_5
    const-string v0, "no need to process ld path"

    new-array v1, v4, [Ljava/lang/Object;

    .line 291
    invoke-static {v3, v0, v1}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_2
    return-void

    :catchall_1
    move-exception v0

    .line 294
    new-instance v1, Lcom/taobao/sophix/a/b;

    const/16 v2, 0x89

    invoke-direct {v1, v2, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v1
.end method

.method private a(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 4

    .line 300
    invoke-direct {p0, p1, p2}, Lcom/taobao/sophix/b/c;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    .line 301
    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    check-cast v0, [Ljava/lang/Object;

    .line 303
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v1

    array-length v2, v0

    const/4 v3, 0x1

    add-int/2addr v2, v3

    .line 302
    invoke-static {v1, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    check-cast v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 304
    aput-object p3, v1, v2

    .line 305
    array-length p3, v0

    invoke-static {v0, v2, v1, v3, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 306
    invoke-virtual {p2, p1, v1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method private static a(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;)Z
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .line 164
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    .line 165
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 166
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/System;->mapLibraryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 167
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 168
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    .line 171
    :cond_1
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_2
    return v1
.end method

.method private b(Ljava/io/File;)Ljava/lang/Object;
    .locals 5

    const-string v0, "dalvik.system.DexPathList$NativeLibraryElement"

    .line 328
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    const-class v3, Ljava/io/File;

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Lcom/taobao/sophix/e/g;->a(Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 330
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->setAccessible(Z)V

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v4

    .line 331
    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    .line 333
    :cond_0
    new-instance p1, Ljava/lang/Exception;

    const-string v0, "make nativeElement fail no such constructor"

    invoke-direct {p1, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 0

    .line 312
    invoke-direct {p0, p1, p2}, Lcom/taobao/sophix/b/c;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p2

    .line 313
    invoke-virtual {p2, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    const/4 p2, 0x0

    .line 314
    invoke-interface {p1, p2, p3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Ljava/util/zip/ZipFile;Ljava/io/File;)V
    .locals 22

    move-object/from16 v1, p3

    const-string v2, "entryName"

    const/4 v3, 0x4

    new-array v0, v3, [Ljava/lang/Object;

    const-string v4, "libPath"

    const/4 v5, 0x0

    aput-object v4, v0, v5

    const/4 v4, 0x1

    aput-object p1, v0, v4

    const-string v6, "libDir"

    const/4 v7, 0x2

    aput-object v6, v0, v7

    const/4 v6, 0x3

    aput-object v1, v0, v6

    const-string v8, "unZipLibFile"

    const-string v9, "NativeLibManager"

    .line 87
    invoke-static {v9, v8, v0}, Lcom/taobao/sophix/e/d;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 89
    :try_start_0
    invoke-static/range {p1 .. p1}, Lcom/taobao/sophix/b/c;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v10

    .line 90
    invoke-virtual/range {p2 .. p2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v11

    :goto_0
    invoke-interface {v11}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 91
    invoke-interface {v11}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v0

    move-object v12, v0

    check-cast v12, Ljava/util/zip/ZipEntry;

    .line 92
    invoke-virtual {v12}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v13

    .line 93
    invoke-static {v13, v1, v10}, Lcom/taobao/sophix/b/c;->a(Ljava/lang/String;Ljava/io/File;Ljava/util/Map;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 94
    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v13, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    add-int/2addr v0, v4

    invoke-virtual {v13, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    new-array v0, v3, [Ljava/lang/Object;

    aput-object v2, v0, v5

    aput-object v13, v0, v4

    const-string v15, "soName"

    aput-object v15, v0, v7

    aput-object v14, v0, v6

    .line 95
    invoke-static {v9, v8, v0}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_0
    .catch Lcom/taobao/sophix/a/b; {:try_start_0 .. :try_end_0} :catch_4
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const/4 v0, 0x0

    const/4 v15, 0x0

    :goto_1
    if-ge v0, v6, :cond_1

    if-nez v15, :cond_1

    add-int/lit8 v16, v0, 0x1

    const/16 v17, 0x0

    .line 103
    :try_start_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 104
    new-instance v3, Ljava/io/BufferedOutputStream;

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v3, v6}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 105
    :try_start_2
    new-instance v6, Ljava/io/BufferedInputStream;
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object/from16 v7, p2

    :try_start_3
    invoke-virtual {v7, v12}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v6, v0}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const/16 v0, 0x400

    :try_start_4
    new-array v0, v0, [B

    .line 108
    invoke-virtual {v6, v0}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v17

    move/from16 v4, v17

    :goto_2
    const/4 v1, -0x1

    if-eq v4, v1, :cond_0

    .line 110
    invoke-virtual {v3, v0, v5, v4}, Ljava/io/BufferedOutputStream;->write([BII)V

    .line 111
    invoke-virtual {v6, v0}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v4
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_2

    .line 117
    :cond_0
    :try_start_5
    invoke-static {v3}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 118
    invoke-static {v6}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V
    :try_end_5
    .catch Lcom/taobao/sophix/a/b; {:try_start_5 .. :try_end_5} :catch_4
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    const/4 v3, 0x1

    const/4 v4, 0x3

    const/4 v15, 0x1

    const/16 v18, 0x4

    const/16 v20, 0x2

    goto :goto_7

    :catchall_0
    move-exception v0

    goto :goto_3

    :catch_0
    move-exception v0

    goto :goto_5

    :catch_1
    move-exception v0

    goto :goto_4

    :catchall_1
    move-exception v0

    move-object/from16 v6, v17

    :goto_3
    move-object/from16 v17, v3

    goto :goto_8

    :catch_2
    move-exception v0

    move-object/from16 v7, p2

    :goto_4
    move-object/from16 v6, v17

    :goto_5
    move-object/from16 v17, v3

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object/from16 v6, v17

    goto :goto_8

    :catch_3
    move-exception v0

    move-object/from16 v7, p2

    move-object/from16 v6, v17

    :goto_6
    const/4 v1, 0x6

    :try_start_6
    new-array v1, v1, [Ljava/lang/Object;

    aput-object v2, v1, v5

    const/4 v3, 0x1

    aput-object v13, v1, v3

    const-string v4, "libName"

    const/16 v20, 0x2

    aput-object v4, v1, v20

    const/4 v4, 0x3

    aput-object v14, v1, v4

    const-string v19, "numAttempts"

    const/16 v18, 0x4

    aput-object v19, v1, v18

    const/16 v19, 0x5

    .line 115
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    aput-object v21, v1, v19

    invoke-static {v9, v8, v0, v1}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 117
    :try_start_7
    invoke-static/range {v17 .. v17}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 118
    invoke-static {v6}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    :goto_7
    move-object/from16 v1, p3

    move/from16 v0, v16

    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v6, 0x3

    const/4 v7, 0x2

    goto/16 :goto_1

    :catchall_3
    move-exception v0

    .line 117
    :goto_8
    invoke-static/range {v17 .. v17}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 118
    invoke-static {v6}, Lcom/taobao/sophix/e/b;->a(Ljava/io/Closeable;)V

    .line 119
    throw v0

    :cond_1
    move-object/from16 v7, p2

    const/4 v3, 0x1

    const/4 v4, 0x3

    const/16 v18, 0x4

    const/16 v20, 0x2

    if-eqz v15, :cond_2

    goto :goto_9

    .line 122
    :cond_2
    new-instance v0, Lcom/taobao/sophix/a/b;

    const/16 v1, 0x87

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unZipLibFile entryName:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw v0
    :try_end_7
    .catch Lcom/taobao/sophix/a/b; {:try_start_7 .. :try_end_7} :catch_4
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :cond_3
    move-object/from16 v7, p2

    const/4 v3, 0x1

    const/4 v4, 0x3

    const/16 v18, 0x4

    const/16 v20, 0x2

    :goto_9
    move-object/from16 v1, p3

    const/4 v3, 0x4

    const/4 v4, 0x1

    const/4 v6, 0x3

    const/4 v7, 0x2

    goto/16 :goto_0

    :cond_4
    return-void

    :catchall_4
    move-exception v0

    .line 129
    new-instance v1, Lcom/taobao/sophix/a/b;

    const/16 v2, 0x83

    invoke-direct {v1, v2, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw v1

    :catch_4
    move-exception v0

    .line 127
    throw v0
.end method

.method public a(Ljava/lang/String;Ljava/io/File;)Z
    .locals 11

    const/4 v0, 0x2

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "libDir"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    .line 189
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "patch"

    const-string v5, "NativeLibManager"

    invoke-static {v5, v2, v1}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    .line 192
    invoke-virtual {p2}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 193
    array-length v6, v1

    if-nez v6, :cond_0

    goto :goto_2

    .line 196
    :cond_0
    invoke-static {p1}, Lcom/taobao/sophix/b/c;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    .line 197
    array-length v6, v1

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->size()I

    move-result v7

    if-eq v6, v7, :cond_1

    goto :goto_2

    .line 200
    :cond_1
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 202
    array-length v7, v1

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v7, :cond_4

    aget-object v9, v1, v8

    .line 203
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v6}, Ljava/lang/System;->mapLibraryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    const/4 v6, 0x0

    goto :goto_1

    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_4
    const/4 v6, 0x1

    :goto_1
    if-eqz v6, :cond_2

    goto :goto_2

    :cond_5
    const/4 p1, 0x1

    goto :goto_3

    :cond_6
    :goto_2
    const/4 p1, 0x0

    :goto_3
    if-eqz p1, :cond_a

    .line 220
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    new-array v1, v0, [Ljava/lang/Object;

    const-string v6, "inject before classLoader"

    aput-object v6, v1, v3

    aput-object p1, v1, v4

    .line 221
    invoke-static {v5, v2, v1}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I

    const-string v1, "pathList"

    .line 222
    invoke-direct {p0, p1, v1}, Lcom/taobao/sophix/b/c;->a(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    .line 223
    invoke-virtual {v1, p1}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 225
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_9

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_9

    .line 226
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v7, 0x1a

    const-string v8, "nativeLibraryPathElements"

    const-string v9, "nativeLibraryDirectories"

    if-lt v6, v7, :cond_7

    .line 227
    :try_start_1
    invoke-direct {p0, p2}, Lcom/taobao/sophix/b/c;->b(Ljava/io/File;)Ljava/lang/Object;

    move-result-object v6

    .line 228
    invoke-direct {p0, v1, v8, v6}, Lcom/taobao/sophix/b/c;->a(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 229
    invoke-direct {p0, v1, v9, p2}, Lcom/taobao/sophix/b/c;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4

    .line 230
    :cond_7
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x17

    if-lt v6, v7, :cond_8

    .line 231
    invoke-direct {p0, p2}, Lcom/taobao/sophix/b/c;->a(Ljava/io/File;)Ljava/lang/Object;

    move-result-object v6

    .line 232
    invoke-direct {p0, v1, v8, v6}, Lcom/taobao/sophix/b/c;->a(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    .line 233
    invoke-direct {p0, v1, v9, p2}, Lcom/taobao/sophix/b/c;->b(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    goto :goto_4

    .line 235
    :cond_8
    invoke-direct {p0, v1, v9, p2}, Lcom/taobao/sophix/b/c;->a(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/Object;)V

    :cond_9
    :goto_4
    new-array p2, v0, [Ljava/lang/Object;

    const-string v0, "inject after classLoader"

    aput-object v0, p2, v3

    aput-object p1, p2, v4

    .line 238
    invoke-static {v5, v2, p2}, Lcom/taobao/sophix/e/d;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return v4

    :catchall_0
    move-exception p1

    .line 240
    new-instance p2, Lcom/taobao/sophix/a/b;

    const/16 v0, 0x88

    invoke-direct {p2, v0, p1}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/Throwable;)V

    throw p2

    .line 216
    :cond_a
    new-instance p1, Lcom/taobao/sophix/a/b;

    const/16 p2, 0x86

    const-string v0, "lost some libs"

    invoke-direct {p1, p2, v0}, Lcom/taobao/sophix/a/b;-><init>(ILjava/lang/String;)V

    throw p1
.end method

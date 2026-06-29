.class public Lren/yale/android/cachewebviewlib/DynamicCacheLoader;
.super Ljava/lang/Object;
.source "DynamicCacheLoader.java"


# static fields
.field private static volatile INSTANCE:Lren/yale/android/cachewebviewlib/DynamicCacheLoader;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getInstance()Lren/yale/android/cachewebviewlib/DynamicCacheLoader;
    .locals 2

    .line 19
    sget-object v0, Lren/yale/android/cachewebviewlib/DynamicCacheLoader;->INSTANCE:Lren/yale/android/cachewebviewlib/DynamicCacheLoader;

    if-nez v0, :cond_1

    .line 20
    const-class v0, Lren/yale/android/cachewebviewlib/DynamicCacheLoader;

    monitor-enter v0

    .line 21
    :try_start_0
    sget-object v1, Lren/yale/android/cachewebviewlib/DynamicCacheLoader;->INSTANCE:Lren/yale/android/cachewebviewlib/DynamicCacheLoader;

    if-nez v1, :cond_0

    .line 22
    new-instance v1, Lren/yale/android/cachewebviewlib/DynamicCacheLoader;

    invoke-direct {v1}, Lren/yale/android/cachewebviewlib/DynamicCacheLoader;-><init>()V

    sput-object v1, Lren/yale/android/cachewebviewlib/DynamicCacheLoader;->INSTANCE:Lren/yale/android/cachewebviewlib/DynamicCacheLoader;

    .line 24
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 26
    :cond_1
    :goto_0
    sget-object v0, Lren/yale/android/cachewebviewlib/DynamicCacheLoader;->INSTANCE:Lren/yale/android/cachewebviewlib/DynamicCacheLoader;

    return-object v0
.end method


# virtual methods
.method public getResByUrl(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 31
    invoke-virtual {p0, p2}, Lren/yale/android/cachewebviewlib/DynamicCacheLoader;->getUrlPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 32
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 33
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 34
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v3, p1, v2

    .line 35
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 36
    invoke-virtual {p0, v3, p2}, Lren/yale/android/cachewebviewlib/DynamicCacheLoader;->getResByUrl(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_1

    return-object v3

    .line 41
    :cond_0
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    .line 42
    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    return-object v3

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 48
    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    .line 49
    invoke-virtual {v0, p2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_3

    return-object p1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public getUrlPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    .line 60
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-direct {v1, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 61
    invoke-virtual {v1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string p1, "/"

    .line 62
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 63
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    return-object v0

    .line 66
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 69
    invoke-virtual {p1}, Ljava/net/MalformedURLException;->printStackTrace()V

    :cond_1
    :goto_0
    return-object v0
.end method

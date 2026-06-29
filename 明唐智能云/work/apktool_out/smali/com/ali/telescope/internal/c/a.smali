.class public Lcom/ali/telescope/internal/c/a;
.super Ljava/lang/Object;
.source "PluginDataManager.java"


# static fields
.field private static a:Ljava/lang/String;

.field private static a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ali/telescope/internal/c/a/a;",
            ">;"
        }
    .end annotation
.end field

.field private static appVersion:Ljava/lang/String;

.field public static version:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/ArrayList;

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    const-string v0, ""

    .line 34
    sput-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/lang/String;

    return-void
.end method

.method private static a(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    const-string v0, "config"

    .line 252
    invoke-static {p0, v0}, Lcom/ali/telescope/util/c;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 253
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 254
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_0

    .line 255
    invoke-virtual {v0}, Ljava/io/File;->mkdir()Z

    :cond_0
    const/4 p0, 0x1

    new-array p0, p0, [Ljava/lang/Object;

    const/4 v1, 0x0

    .line 257
    sget-object v2, Lcom/ali/telescope/internal/c/a;->appVersion:Ljava/lang/String;

    aput-object v2, p0, v1

    const-string v1, "plugin_config_%s.json"

    invoke-static {v1, p0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 258
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    .line 234
    invoke-static {p0}, Lcom/ali/telescope/internal/c/a;->a(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    .line 236
    :try_start_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "utf-8"

    if-eqz v1, :cond_0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_0

    .line 238
    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/ali/telescope/util/c;->a(Ljava/io/File;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 241
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "telescope/pluginConfig.json"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 242
    invoke-static {v2}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/ali/telescope/util/d;->a(Ljava/io/InputStream;Ljava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 245
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static a()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/ali/telescope/internal/c/a/a;",
            ">;"
        }
    .end annotation

    .line 164
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    return-object v0
.end method

.method private static a()V
    .locals 4

    .line 56
    invoke-static {}, Lcom/ali/telescope/internal/c/a;->b()V

    .line 58
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/ArrayList;

    const-string v1, "CrashReportPlugin"

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 60
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v2, Lcom/ali/telescope/internal/c/a/a;

    const/4 v3, 0x0

    invoke-direct {v2, v1, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "CpuPlugin"

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "StartPrefPlugin"

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "PageLoadPlugin"

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "SmoothPlugin"

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "MemoryPlugin"

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "MemoryLeakPlugin"

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "AppEventDetectPlugin"

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "MemBitmapPlugin"

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "FdOverflowPlugin"

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "MainThreadBlockPlugin"

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "MainThreadIoPlugin"

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "ResourceLeakPlugin"

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    new-instance v1, Lcom/ali/telescope/internal/c/a/a;

    const-string v2, "UploadPlugin"

    invoke-direct {v1, v2, v3}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "10"

    .line 77
    sput-object v0, Lcom/ali/telescope/internal/c/a;->version:Ljava/lang/String;

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 45
    sput-object p1, Lcom/ali/telescope/internal/c/a;->appVersion:Ljava/lang/String;

    .line 46
    invoke-static {p0}, Lcom/ali/telescope/internal/c/a;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 47
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 48
    invoke-static {}, Lcom/ali/telescope/internal/c/a;->a()V

    goto :goto_0

    .line 50
    :cond_0
    invoke-static {p0}, Lcom/ali/telescope/internal/c/a;->a(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private static a(Ljava/lang/String;)V
    .locals 13

    const-string v0, "params"

    const-string v1, "forceDisable"

    const-string v2, "PluginDataManager"

    const-string v3, "0"

    .line 82
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 83
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    const/4 v6, 0x0

    .line 87
    :try_start_0
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v8, "version"

    .line 90
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 93
    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 94
    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v8, 0x0

    .line 95
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_1

    .line 96
    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_0
    const-string v1, "localConfig file no \'disable\' phase!"

    .line 99
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/ali/telescope/util/TelescopeLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_1
    const-string v1, "plugins"

    .line 103
    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v7, 0x0

    .line 104
    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_3

    .line 105
    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "name"

    .line 106
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "enable"

    .line 107
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v10

    const/4 v11, 0x0

    .line 110
    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_2

    .line 111
    invoke-virtual {v8, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 114
    :cond_2
    new-instance v8, Lcom/ali/telescope/internal/c/a/a;

    invoke-direct {v8, v9, v10, v11}, Lcom/ali/telescope/internal/c/a/a;-><init>(Ljava/lang/String;ZLorg/json/JSONObject;)V

    .line 115
    invoke-interface {v4, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_3
    const/4 v6, 0x1

    goto :goto_2

    :catch_0
    move-exception v0

    const-string v1, "localConfig file error"

    .line 122
    invoke-static {v2, v1, v0}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2

    :catch_1
    move-exception v0

    const-string v1, "localConfig file json error"

    .line 120
    invoke-static {v2, v1, v0}, Lcom/ali/telescope/util/StrictRuntime;->onHandle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_2
    if-eqz v6, :cond_4

    .line 126
    invoke-static {}, Lcom/ali/telescope/internal/c/a;->b()V

    .line 127
    sput-object v4, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    .line 128
    sput-object v5, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/ArrayList;

    .line 129
    sput-object v3, Lcom/ali/telescope/internal/c/a;->version:Ljava/lang/String;

    .line 130
    sput-object p0, Lcom/ali/telescope/internal/c/a;->a:Ljava/lang/String;

    :cond_4
    return-void
.end method

.method public static a(Ljava/lang/String;Landroid/content/Context;)V
    .locals 2

    .line 203
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 205
    invoke-static {p1}, Lcom/ali/telescope/internal/c/a;->a(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    .line 206
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 207
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 211
    :cond_0
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/lang/String;

    monitor-enter v0

    :try_start_0
    const-string v1, "utf-8"

    .line 213
    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-static {p1, p0, v1}, Lcom/ali/telescope/util/c;->a(Ljava/io/File;Ljava/lang/CharSequence;Ljava/nio/charset/Charset;)V

    .line 215
    sput-object p0, Lcom/ali/telescope/internal/c/a;->a:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 218
    :try_start_1
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    .line 220
    :goto_0
    monitor-exit v0

    goto :goto_2

    :goto_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_1
    :goto_2
    return-void
.end method

.method public static a(Ljava/lang/String;)Z
    .locals 1

    .line 168
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static b()V
    .locals 1

    .line 159
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 160
    sget-object v0, Lcom/ali/telescope/internal/c/a;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

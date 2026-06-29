.class public Lio/dcloud/ep/c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/ep/c$b;
    }
.end annotation


# instance fields
.field private a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lio/dcloud/ep/c;->a:Ljava/util/HashMap;

    return-void
.end method

.method synthetic constructor <init>(Lio/dcloud/ep/c$a;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lio/dcloud/ep/c;-><init>()V

    return-void
.end method

.method public static a()Lio/dcloud/ep/c;
    .locals 1

    .line 1
    sget-object v0, Lio/dcloud/ep/c$b;->a:Lio/dcloud/ep/c;

    return-object v0
.end method

.method public static a(Ljava/lang/String;Lio/dcloud/common/DHInterface/IApp;)Ljava/io/InputStream;
    .locals 11
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "url",
            "app"
        }
    .end annotation

    .line 75
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_e

    if-eqz p1, :cond_e

    invoke-static {p0}, Landroid/webkit/URLUtil;->isNetworkUrl(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    .line 79
    :cond_0
    invoke-static {p0}, Lio/dcloud/common/util/PdrUtil;->stripAnchor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->stripQuery(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 82
    invoke-static {v0, p1}, Lio/dcloud/common/adapter/ui/webview/WebResUtil;->getRelPath(Ljava/lang/String;Lio/dcloud/common/DHInterface/IApp;)Ljava/lang/String;

    move-result-object v2

    .line 84
    invoke-static {p1, v2}, Lio/dcloud/common/adapter/ui/webview/WebResUtil;->isWap2appTemplateFile(Lio/dcloud/common/DHInterface/IApp;Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_2

    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IApp;->obtainAppId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lio/dcloud/common/util/BaseInfo;->isWap2AppAppid(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 85
    invoke-static {}, Lio/dcloud/ep/c;->a()Lio/dcloud/ep/c;

    move-result-object v3

    const-string v6, "__w2a__template__"

    invoke-virtual {v3, v6}, Lio/dcloud/ep/c;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v3

    .line 86
    new-instance v6, Ljava/io/File;

    invoke-static {v2}, Lio/dcloud/common/adapter/ui/webview/WebResUtil;->handleWap2appTemplateFilePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-eqz v3, :cond_1

    .line 87
    invoke-interface {v3, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    .line 89
    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const/4 v7, 0x1

    goto :goto_1

    :cond_1
    move-object v3, v1

    goto :goto_0

    :cond_2
    move-object v3, v1

    move-object v6, v3

    :goto_0
    const/4 v7, 0x0

    .line 95
    :goto_1
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IApp;->obtainRunningAppMode()B

    move-result v8

    if-ne v8, v5, :cond_3

    const/4 v8, 0x1

    goto :goto_2

    :cond_3
    const/4 v8, 0x0

    :goto_2
    if-nez v6, :cond_6

    .line 97
    invoke-static {}, Lio/dcloud/ep/c;->a()Lio/dcloud/ep/c;

    move-result-object v9

    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IApp;->obtainAppId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lio/dcloud/ep/c;->a(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v9

    if-eqz v9, :cond_4

    .line 98
    invoke-interface {v9, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 99
    invoke-interface {v9, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :cond_4
    const-string v9, "file://"

    .line 101
    invoke-virtual {v0, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    .line 103
    :try_start_0
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 105
    new-instance v9, Ljava/io/File;

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v9, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v6, v9

    goto :goto_3

    :catch_0
    nop

    goto :goto_3

    .line 111
    :cond_5
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :cond_6
    :goto_3
    if-nez v6, :cond_7

    if-eqz v8, :cond_e

    :cond_7
    if-eqz v8, :cond_8

    if-nez v7, :cond_8

    .line 118
    :try_start_1
    invoke-static {p0, v4}, Lio/dcloud/common/adapter/util/PlatformUtil;->getInputStream(Ljava/lang/String;I)Ljava/io/InputStream;

    move-result-object p0

    goto :goto_4

    :cond_8
    if-eqz v6, :cond_9

    .line 120
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_9

    .line 121
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IApp;->getActivity()Landroid/app/Activity;

    move-result-object p0

    invoke-static {p0, v6}, Lio/dcloud/common/util/FileUtil;->getFileInputStream(Landroid/content/Context;Ljava/io/File;)Ljava/io/InputStream;

    move-result-object p0

    goto :goto_4

    :cond_9
    move-object p0, v1

    .line 124
    :goto_4
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_a

    :goto_5
    move-object v1, p0

    goto :goto_7

    :cond_a
    if-eqz v7, :cond_b

    .line 127
    sget-object p1, Lio/dcloud/common/util/BaseInfo;->mW2AE:Ljava/util/HashMap;

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    goto :goto_6

    :cond_b
    move-object p1, v1

    :goto_6
    if-nez p1, :cond_d

    .line 129
    new-instance p1, Ljava/io/DataInputStream;

    invoke-direct {p1, p0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 130
    invoke-static {p1}, Lio/dcloud/common/util/IOUtil;->getBytes(Ljava/io/InputStream;)[B

    move-result-object p0

    .line 131
    invoke-static {p1}, Lio/dcloud/common/util/IOUtil;->close(Ljava/io/InputStream;)V

    .line 133
    invoke-static {}, Lio/dcloud/ep/b;->a()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x40

    invoke-static {p1, v5, v0}, Lio/dcloud/common/util/Base64;->decodeString(Ljava/lang/String;ZI)Ljava/lang/String;

    move-result-object p1

    .line 134
    invoke-static {p0, v3, p1}, Lio/dcloud/ep/a;->a([BLjava/lang/String;Ljava/lang/String;)[B

    move-result-object p1

    if-nez p1, :cond_c

    .line 138
    invoke-static {}, Lio/dcloud/ep/b;->a()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v5, v0}, Lio/dcloud/common/util/Base64;->decodeString(Ljava/lang/String;ZI)Ljava/lang/String;

    move-result-object p1

    .line 139
    invoke-static {p0, v3, p1}, Lio/dcloud/ep/a;->a([BLjava/lang/String;Ljava/lang/String;)[B

    move-result-object p0

    move-object p1, p0

    :cond_c
    if-eqz v7, :cond_d

    if-eqz p1, :cond_d

    .line 143
    sget-object p0, Lio/dcloud/common/util/BaseInfo;->mW2AE:Ljava/util/HashMap;

    invoke-virtual {p0, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_d
    if-eqz p1, :cond_e

    .line 147
    new-instance p0, Ljava/io/ByteArrayInputStream;

    invoke-direct {p0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V
    :try_end_1
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_5

    :catch_1
    move-exception p0

    .line 155
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_7

    :catch_2
    move-exception p0

    .line 156
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :cond_e
    :goto_7
    return-object v1
.end method

.method public static a(Landroid/content/Context;[B)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "context",
            "bytes"
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 38
    array-length v0, p1

    const/16 v1, 0x8

    if-le v0, v1, :cond_2

    const/4 v0, 0x0

    .line 40
    aget-byte v2, p1, v0

    const/4 v3, 0x5

    if-ne v2, v3, :cond_2

    const/4 v2, 0x1

    aget-byte v4, p1, v2

    const/16 v5, 0xf

    if-ne v4, v5, :cond_2

    const/4 v4, 0x2

    aget-byte v4, p1, v4

    const/16 v5, 0x35

    if-ne v4, v5, :cond_2

    const/4 v4, 0x3

    aget-byte v4, p1, v4

    const/16 v5, 0x2b

    if-ne v4, v5, :cond_2

    const/4 v4, 0x7

    .line 42
    aget-byte v4, p1, v4

    .line 44
    aget-byte v3, p1, v3

    and-int/lit16 v3, v3, 0xff

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x6

    .line 45
    aget-byte v5, p1, v5

    and-int/lit16 v5, v5, 0xff

    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x10

    .line 46
    invoke-static {v3, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v3

    .line 47
    invoke-static {v5, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v5

    shl-int/2addr v3, v1

    add-int/2addr v3, v5

    .line 52
    new-array v5, v3, [B

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v3, :cond_0

    add-int/lit8 v7, v6, 0x8

    .line 54
    aget-byte v7, p1, v7

    aput-byte v7, v5, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 57
    :cond_0
    :try_start_0
    invoke-static {p0, v4}, Lio/dcloud/ep/b;->a(Landroid/content/Context;B)Ljava/lang/String;

    move-result-object p0

    .line 59
    invoke-static {p0}, Lio/dcloud/ep/d;->a(Ljava/lang/String;)Ljava/security/PublicKey;

    move-result-object p0

    .line 60
    invoke-static {v5, p0}, Lio/dcloud/ep/d;->a([BLjava/security/PublicKey;)[B

    move-result-object p0

    .line 61
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p0}, Ljava/lang/String;-><init>([B)V

    .line 66
    array-length p0, p1

    sub-int/2addr p0, v3

    sub-int/2addr p0, v1

    new-array p0, p0, [B

    .line 67
    :goto_1
    array-length v5, p1

    sub-int/2addr v5, v3

    sub-int/2addr v5, v1

    if-ge v0, v5, :cond_1

    add-int v5, v0, v3

    add-int/2addr v5, v1

    .line 68
    aget-byte v5, p1, v5

    aput-byte v5, p0, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 71
    :cond_1
    invoke-static {p0}, Lio/dcloud/ep/a;->a([B)Ljava/lang/String;

    move-result-object p0

    .line 72
    invoke-static {}, Lio/dcloud/ep/b;->a()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x40

    invoke-static {p1, v2, v0}, Lio/dcloud/common/util/Base64;->decodeString(Ljava/lang/String;ZI)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v4, p1}, Lio/dcloud/ep/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 74
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_2
    const/4 p0, 0x0

    :goto_2
    return-object p0
.end method

.method public static a(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 7
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "key",
            "confusionData"
        }
    .end annotation

    const-string v0, "key"

    const-string v1, "algorithm"

    if-eqz p1, :cond_2

    const-string v2, "resources"

    .line 4
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 5
    invoke-static {p1, v2}, Lio/dcloud/common/util/JSONUtil;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 7
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 8
    invoke-virtual {p1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v3

    .line 9
    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 10
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 11
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 15
    :try_start_0
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_0

    .line 18
    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 20
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 22
    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 24
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 25
    invoke-interface {v2, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v4

    .line 29
    invoke-virtual {v4}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0

    .line 34
    :cond_1
    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result p1

    if-lez p1, :cond_2

    .line 36
    invoke-static {}, Lio/dcloud/ep/c;->a()Lio/dcloud/ep/c;

    move-result-object p1

    invoke-virtual {p1, p0}, Lio/dcloud/ep/c;->b(Ljava/lang/String;)V

    .line 37
    invoke-static {}, Lio/dcloud/ep/c;->a()Lio/dcloud/ep/c;

    move-result-object p1

    invoke-virtual {p1, p0, v2}, Lio/dcloud/ep/c;->a(Ljava/lang/String;Ljava/util/Map;)V

    :cond_2
    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;)Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "appid"
        }
    .end annotation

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

    iget-object v0, p0, Lio/dcloud/ep/c;->a:Ljava/util/HashMap;

    .line 3
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    return-object p1
.end method

.method public a(Ljava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "appid",
            "data"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/ep/c;->a:Ljava/util/HashMap;

    .line 2
    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public b(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "key"
        }
    .end annotation

    iget-object v0, p0, Lio/dcloud/ep/c;->a:Ljava/util/HashMap;

    .line 1
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

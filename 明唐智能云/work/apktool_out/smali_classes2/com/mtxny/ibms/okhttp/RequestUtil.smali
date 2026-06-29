.class Lcom/mtxny/ibms/okhttp/RequestUtil;
.super Ljava/lang/Object;
.source "RequestUtil.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;
    }
.end annotation


# instance fields
.field private mCallBack:Lcom/mtxny/ibms/okhttp/CallBackUtil;

.field private mFile:Ljava/io/File;

.field private mFileType:Ljava/lang/String;

.field private mHeaderMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mJsonStr:Ljava/lang/String;

.field private mMetyodType:Ljava/lang/String;

.field private mOkHttpClient:Lokhttp3/OkHttpClient;

.field private mOkHttpRequest:Lokhttp3/Request;

.field private mParamsMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mRequestBuilder:Lokhttp3/Request$Builder;

.field private mUrl:Ljava/lang/String;

.field private mfileKey:Ljava/lang/String;

.field private mfileList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private mfileMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/util/List;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-object p1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mMetyodType:Ljava/lang/String;

    .line 70
    iput-object p2, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mUrl:Ljava/lang/String;

    .line 71
    iput-object p3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mJsonStr:Ljava/lang/String;

    .line 72
    iput-object p4, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFile:Ljava/io/File;

    .line 73
    iput-object p5, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileList:Ljava/util/List;

    .line 74
    iput-object p6, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileKey:Ljava/lang/String;

    .line 75
    iput-object p7, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileMap:Ljava/util/Map;

    .line 76
    iput-object p8, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFileType:Ljava/lang/String;

    .line 77
    iput-object p9, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    .line 78
    iput-object p10, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mHeaderMap:Ljava/util/Map;

    .line 79
    iput-object p11, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mCallBack:Lcom/mtxny/ibms/okhttp/CallBackUtil;

    .line 80
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->getInstance()V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    .line 53
    invoke-direct/range {v0 .. v11}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/util/List;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v4, p4

    move-object/from16 v6, p5

    move-object/from16 v8, p6

    move-object v9, p3

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    .line 57
    invoke-direct/range {v0 .. v11}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/util/List;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v8, p6

    move-object v9, p3

    move-object/from16 v10, p7

    move-object/from16 v11, p8

    .line 61
    invoke-direct/range {v0 .. v11}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/util/List;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v9, p3

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    .line 49
    invoke-direct/range {v0 .. v11}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/util/List;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Lcom/mtxny/ibms/okhttp/CallBackUtil;",
            ")V"
        }
    .end annotation

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-object v9, p3

    move-object/from16 v10, p6

    move-object/from16 v11, p7

    .line 65
    invoke-direct/range {v0 .. v11}, Lcom/mtxny/ibms/okhttp/RequestUtil;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/util/List;Ljava/lang/String;Ljava/util/Map;Ljava/lang/String;Ljava/util/Map;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/okhttp/RequestUtil;)Lcom/mtxny/ibms/okhttp/CallBackUtil;
    .locals 0

    .line 31
    iget-object p0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mCallBack:Lcom/mtxny/ibms/okhttp/CallBackUtil;

    return-object p0
.end method

.method private getInstance()V
    .locals 6

    .line 88
    new-instance v0, Lokhttp3/OkHttpClient$Builder;

    invoke-direct {v0}, Lokhttp3/OkHttpClient$Builder;-><init>()V

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x19

    .line 89
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->readTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v2, 0x1e

    .line 90
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->connectTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 91
    invoke-virtual {v0, v2, v3, v1}, Lokhttp3/OkHttpClient$Builder;->writeTimeout(JLjava/util/concurrent/TimeUnit;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    new-instance v1, Lokhttp3/ConnectionPool;

    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const/16 v3, 0x8

    const-wide/16 v4, 0xf

    invoke-direct {v1, v3, v4, v5, v2}, Lokhttp3/ConnectionPool;-><init>(IJLjava/util/concurrent/TimeUnit;)V

    .line 92
    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient$Builder;->connectionPool(Lokhttp3/ConnectionPool;)Lokhttp3/OkHttpClient$Builder;

    move-result-object v0

    .line 93
    invoke-virtual {v0}, Lokhttp3/OkHttpClient$Builder;->build()Lokhttp3/OkHttpClient;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mOkHttpClient:Lokhttp3/OkHttpClient;

    .line 95
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mRequestBuilder:Lokhttp3/Request$Builder;

    .line 96
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFile:Ljava/io/File;

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileList:Ljava/util/List;

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    goto :goto_1

    .line 100
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mMetyodType:Ljava/lang/String;

    const/4 v1, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "DELETE"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x3

    goto :goto_0

    :sswitch_1
    const-string v2, "POST"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :sswitch_2
    const-string v2, "PUT"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x2

    goto :goto_0

    :sswitch_3
    const-string v2, "GET"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    :cond_1
    :goto_0
    if-eqz v1, :cond_5

    if-eq v1, v5, :cond_4

    if-eq v1, v4, :cond_3

    if-eq v1, v3, :cond_2

    goto :goto_2

    .line 111
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mRequestBuilder:Lokhttp3/Request$Builder;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->getRequestBody()Lokhttp3/RequestBody;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->delete(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    goto :goto_2

    .line 108
    :cond_3
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mRequestBuilder:Lokhttp3/Request$Builder;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->getRequestBody()Lokhttp3/RequestBody;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->put(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    goto :goto_2

    .line 105
    :cond_4
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mRequestBuilder:Lokhttp3/Request$Builder;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->getRequestBody()Lokhttp3/RequestBody;

    move-result-object v1

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    goto :goto_2

    .line 102
    :cond_5
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->setGetParams()V

    goto :goto_2

    .line 97
    :cond_6
    :goto_1
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->setFile()V

    .line 115
    :goto_2
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mRequestBuilder:Lokhttp3/Request$Builder;

    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    .line 116
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mHeaderMap:Ljava/util/Map;

    if-eqz v0, :cond_7

    .line 117
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->setHeader()V

    .line 120
    :cond_7
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mRequestBuilder:Lokhttp3/Request$Builder;

    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mOkHttpRequest:Lokhttp3/Request;

    return-void

    :sswitch_data_0
    .sparse-switch
        0x11336 -> :sswitch_3
        0x136ef -> :sswitch_2
        0x2590a0 -> :sswitch_1
        0x77f979ab -> :sswitch_0
    .end sparse-switch
.end method

.method private getRequestBody()Lokhttp3/RequestBody;
    .locals 4

    .line 130
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mJsonStr:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "application/json; charset=utf-8"

    .line 131
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    .line 132
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mJsonStr:Ljava/lang/String;

    invoke-static {v0, v1}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object v0

    return-object v0

    .line 138
    :cond_0
    new-instance v0, Lokhttp3/FormBody$Builder;

    invoke-direct {v0}, Lokhttp3/FormBody$Builder;-><init>()V

    .line 139
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    if-eqz v1, :cond_1

    .line 140
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 141
    iget-object v3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lokhttp3/FormBody$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/FormBody$Builder;

    goto :goto_0

    .line 144
    :cond_1
    invoke-virtual {v0}, Lokhttp3/FormBody$Builder;->build()Lokhttp3/FormBody;

    move-result-object v0

    return-object v0
.end method

.method private setFile()V
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFile:Ljava/io/File;

    if-eqz v0, :cond_1

    .line 167
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 168
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->setPostFile()V

    goto :goto_0

    .line 170
    :cond_0
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->setPostParameAndFile()V

    goto :goto_0

    .line 172
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileList:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 173
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->setPostParameAndListFile()V

    goto :goto_0

    .line 174
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileMap:Ljava/util/Map;

    if-eqz v0, :cond_3

    .line 175
    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->setPostParameAndMapFile()V

    :cond_3
    :goto_0
    return-void
.end method

.method private setGetParams()V
    .locals 4

    .line 152
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    if-eqz v0, :cond_1

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mUrl:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mUrl:Ljava/lang/String;

    .line 154
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 155
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mUrl:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mUrl:Ljava/lang/String;

    goto :goto_0

    .line 157
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mUrl:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mUrl:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method private setHeader()V
    .locals 4

    .line 250
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mHeaderMap:Ljava/util/Map;

    if-eqz v0, :cond_0

    .line 251
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 252
    iget-object v2, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mRequestBuilder:Lokhttp3/Request$Builder;

    iget-object v3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mHeaderMap:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    goto :goto_0

    :cond_0
    return-void
.end method

.method private setPostFile()V
    .locals 4

    .line 184
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFile:Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 185
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFileType:Ljava/lang/String;

    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    .line 186
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFile:Ljava/io/File;

    invoke-static {v0, v1}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/io/File;)Lokhttp3/RequestBody;

    move-result-object v0

    .line 187
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mRequestBuilder:Lokhttp3/Request$Builder;

    new-instance v2, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;

    iget-object v3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mCallBack:Lcom/mtxny/ibms/okhttp/CallBackUtil;

    invoke-direct {v2, v0, v3}, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;-><init>(Lokhttp3/RequestBody;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    invoke-virtual {v1, v2}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    :cond_0
    return-void
.end method

.method private setPostParameAndFile()V
    .locals 5

    .line 195
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFile:Ljava/io/File;

    if-eqz v0, :cond_1

    .line 196
    new-instance v0, Lokhttp3/MultipartBody$Builder;

    invoke-direct {v0}, Lokhttp3/MultipartBody$Builder;-><init>()V

    .line 197
    sget-object v1, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;

    invoke-virtual {v0, v1}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    .line 198
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 199
    iget-object v3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    goto :goto_0

    .line 201
    :cond_0
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileKey:Ljava/lang/String;

    iget-object v2, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFile:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFileType:Ljava/lang/String;

    invoke-static {v3}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v3

    iget-object v4, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFile:Ljava/io/File;

    invoke-static {v3, v4}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/io/File;)Lokhttp3/RequestBody;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Builder;

    .line 202
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mRequestBuilder:Lokhttp3/Request$Builder;

    new-instance v2, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;

    invoke-virtual {v0}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v0

    iget-object v3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mCallBack:Lcom/mtxny/ibms/okhttp/CallBackUtil;

    invoke-direct {v2, v0, v3}, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;-><init>(Lokhttp3/RequestBody;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    invoke-virtual {v1, v2}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    :cond_1
    return-void
.end method

.method private setPostParameAndListFile()V
    .locals 6

    .line 210
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileList:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 211
    new-instance v0, Lokhttp3/MultipartBody$Builder;

    invoke-direct {v0}, Lokhttp3/MultipartBody$Builder;-><init>()V

    .line 212
    sget-object v1, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;

    invoke-virtual {v0, v1}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    .line 213
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    if-eqz v1, :cond_0

    .line 214
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 215
    iget-object v3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    goto :goto_0

    .line 218
    :cond_0
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 219
    iget-object v3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileKey:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFileType:Ljava/lang/String;

    invoke-static {v5}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v5

    invoke-static {v5, v2}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/io/File;)Lokhttp3/RequestBody;

    move-result-object v2

    invoke-virtual {v0, v3, v4, v2}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Builder;

    goto :goto_1

    .line 221
    :cond_1
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mRequestBuilder:Lokhttp3/Request$Builder;

    invoke-virtual {v0}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v0

    invoke-virtual {v1, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    :cond_2
    return-void
.end method

.method private setPostParameAndMapFile()V
    .locals 6

    .line 229
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileMap:Ljava/util/Map;

    if-eqz v0, :cond_2

    .line 230
    new-instance v0, Lokhttp3/MultipartBody$Builder;

    invoke-direct {v0}, Lokhttp3/MultipartBody$Builder;-><init>()V

    .line 231
    sget-object v1, Lokhttp3/MultipartBody;->FORM:Lokhttp3/MediaType;

    invoke-virtual {v0, v1}, Lokhttp3/MultipartBody$Builder;->setType(Lokhttp3/MediaType;)Lokhttp3/MultipartBody$Builder;

    .line 232
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    if-eqz v1, :cond_0

    .line 233
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 234
    iget-object v3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mParamsMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v2, v3}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/MultipartBody$Builder;

    goto :goto_0

    .line 238
    :cond_0
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileMap:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 239
    iget-object v3, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileMap:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mFileType:Ljava/lang/String;

    invoke-static {v4}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v4

    iget-object v5, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mfileMap:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    invoke-static {v4, v5}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/io/File;)Lokhttp3/RequestBody;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Lokhttp3/MultipartBody$Builder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/MultipartBody$Builder;

    goto :goto_1

    .line 241
    :cond_1
    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mRequestBuilder:Lokhttp3/Request$Builder;

    invoke-virtual {v0}, Lokhttp3/MultipartBody$Builder;->build()Lokhttp3/MultipartBody;

    move-result-object v0

    invoke-virtual {v1, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    :cond_2
    return-void
.end method


# virtual methods
.method execute()V
    .locals 2

    .line 259
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mOkHttpClient:Lokhttp3/OkHttpClient;

    iget-object v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil;->mOkHttpRequest:Lokhttp3/Request;

    invoke-virtual {v0, v1}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    new-instance v1, Lcom/mtxny/ibms/okhttp/RequestUtil$1;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/okhttp/RequestUtil$1;-><init>(Lcom/mtxny/ibms/okhttp/RequestUtil;)V

    invoke-interface {v0, v1}, Lokhttp3/Call;->enqueue(Lokhttp3/Callback;)V

    return-void
.end method

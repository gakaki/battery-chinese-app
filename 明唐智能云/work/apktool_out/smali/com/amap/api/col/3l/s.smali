.class public final Lcom/amap/api/col/3l/s;
.super Lcom/amap/api/col/3l/fb;
.source "AuthRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/s$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/3l/fb<",
        "Ljava/lang/String;",
        "Lcom/amap/api/col/3l/s$a;",
        ">;"
    }
.end annotation


# instance fields
.field private f:Z

.field private g:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 33
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/fb;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 30
    iput-boolean p1, p0, Lcom/amap/api/col/3l/s;->f:Z

    const/16 p2, 0x8

    new-array p2, p2, [I

    .line 143
    fill-array-data p2, :array_0

    iput-object p2, p0, Lcom/amap/api/col/3l/s;->g:[I

    const-string p2, "/feedback"

    .line 34
    iput-object p2, p0, Lcom/amap/api/col/3l/s;->d:Ljava/lang/String;

    const/4 p2, 0x0

    .line 36
    iput-boolean p2, p0, Lcom/amap/api/col/3l/s;->isPostFlag:Z

    .line 37
    iput-boolean p1, p0, Lcom/amap/api/col/3l/s;->f:Z

    return-void

    nop

    :array_0
    .array-data 4
        0x2710
        0x0
        0x2722
        0x2723
        0x2724
        0x2725
        0x2726
        0x2727
    .end array-data
.end method

.method private b(Ljava/lang/String;)Lcom/amap/api/col/3l/s$a;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fa;
        }
    .end annotation

    const-string v0, "errcode"

    .line 74
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const/4 p1, -0x1

    .line 80
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, ""

    if-eqz v2, :cond_0

    .line 81
    :try_start_1
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const-string v0, "errmsg"

    .line 82
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "errdetail"

    .line 83
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    .line 85
    :goto_0
    new-instance v1, Lcom/amap/api/col/3l/s$a;

    invoke-direct {v1}, Lcom/amap/api/col/3l/s$a;-><init>()V

    .line 86
    iput p1, v1, Lcom/amap/api/col/3l/s$a;->a:I

    .line 87
    iput-object v3, v1, Lcom/amap/api/col/3l/s$a;->b:Ljava/lang/String;

    .line 88
    iput-object v0, v1, Lcom/amap/api/col/3l/s$a;->c:Ljava/lang/String;

    const/4 v0, 0x0

    .line 89
    iput-boolean v0, v1, Lcom/amap/api/col/3l/s$a;->d:Z

    .line 91
    iget-object v2, p0, Lcom/amap/api/col/3l/s;->g:[I

    array-length v3, v2

    :goto_1
    if-ge v0, v3, :cond_2

    aget v4, v2, v0

    if-ne v4, p1, :cond_1

    const/4 p1, 0x1

    .line 93
    iput-boolean p1, v1, Lcom/amap/api/col/3l/s$a;->d:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    return-object v1

    :catchall_0
    move-exception p1

    .line 100
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method protected final synthetic a(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fa;
        }
    .end annotation

    .line 27
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/s;->b(Ljava/lang/String;)Lcom/amap/api/col/3l/s$a;

    move-result-object p1

    return-object p1
.end method

.method protected final c()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getIPV6URL()Ljava/lang/String;
    .locals 1

    .line 135
    invoke-virtual {p0}, Lcom/amap/api/col/3l/s;->getURL()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final getParams()Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 107
    new-instance v0, Ljava/util/Hashtable;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/Hashtable;-><init>(I)V

    .line 108
    iget-object v1, p0, Lcom/amap/api/col/3l/s;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3l/fj;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "key"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    iget-boolean v1, p0, Lcom/amap/api/col/3l/s;->f:Z

    if-eqz v1, :cond_0

    const-string v1, "pname"

    const-string v2, "3dmap"

    .line 111
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3l/fl;->a()Ljava/lang/String;

    move-result-object v1

    .line 115
    iget-object v2, p0, Lcom/amap/api/col/3l/s;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/fv;->b(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/amap/api/col/3l/fl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ts"

    .line 117
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "scode"

    .line 118
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 2

    .line 130
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://restsdk.amap.com/v4"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/amap/api/col/3l/s;->d:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final isSupportIPV6()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

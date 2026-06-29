.class public final Lcom/amap/api/col/s/cl;
.super Lcom/amap/api/col/s/cq;
.source "AAIDCreateRequest.java"


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ljava/lang/String;

.field public e:Ljava/lang/String;

.field public f:Ljava/lang/String;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field protected j:[B


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/amap/api/col/s/cq;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final h()[B
    .locals 3

    .line 34
    iget-object v0, p0, Lcom/amap/api/col/s/cl;->j:[B

    if-eqz v0, :cond_0

    return-object v0

    .line 38
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "method"

    const-string v2, "create"

    .line 39
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "package_name"

    .line 41
    iget-object v2, p0, Lcom/amap/api/col/s/cl;->k:Landroid/content/Context;

    .line 1057
    invoke-static {v2}, Lcom/amap/api/col/s/bw;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 41
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "model"

    .line 2027
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 42
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "os_version"

    .line 2031
    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 43
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "os_type"

    const-string v2, "Android"

    .line 44
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "sdk_version"

    const-string v2, "4.3.5"

    .line 45
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 47
    invoke-static {}, Lcom/amap/api/col/s/cm;->a()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/s/cl;->a:Ljava/lang/String;

    const-string v2, "t1"

    .line 48
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 49
    invoke-static {}, Lcom/amap/api/col/s/cm;->b()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/s/cl;->b:Ljava/lang/String;

    const-string v2, "t2"

    .line 50
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 51
    invoke-static {}, Lcom/amap/api/col/s/cm;->c()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/s/cl;->c:Ljava/lang/String;

    const-string v2, "t3"

    .line 52
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 54
    invoke-static {}, Lcom/amap/api/col/s/cm;->d()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/s/cl;->d:Ljava/lang/String;

    const-string v2, "s1"

    .line 55
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 56
    invoke-static {}, Lcom/amap/api/col/s/cm;->e()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/s/cl;->e:Ljava/lang/String;

    const-string v2, "s2"

    .line 57
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 58
    invoke-static {}, Lcom/amap/api/col/s/cm;->f()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/s/cl;->f:Ljava/lang/String;

    const-string v2, "s3"

    .line 59
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 60
    invoke-static {}, Lcom/amap/api/col/s/cm;->g()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/s/cl;->g:Ljava/lang/String;

    const-string v2, "s4"

    .line 61
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "uuid"

    .line 63
    iget-object v2, p0, Lcom/amap/api/col/s/cl;->k:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/s/cm;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "android_id"

    .line 3060
    invoke-static {}, Lcom/amap/api/col/s/ca;->g()Ljava/lang/String;

    move-result-object v2

    .line 64
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "hostname"

    .line 65
    invoke-static {}, Lcom/amap/api/col/s/cm;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 67
    iget-object v1, p0, Lcom/amap/api/col/s/cl;->k:Landroid/content/Context;

    .line 3301
    invoke-static {v1}, Lcom/amap/api/col/s/ca;->o(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 67
    iput-object v1, p0, Lcom/amap/api/col/s/cl;->h:Ljava/lang/String;

    const-string v2, "gaid"

    .line 68
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 69
    iget-object v1, p0, Lcom/amap/api/col/s/cl;->k:Landroid/content/Context;

    .line 3310
    invoke-static {v1}, Lcom/amap/api/col/s/ca;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 69
    iput-object v1, p0, Lcom/amap/api/col/s/cl;->i:Ljava/lang/String;

    const-string v2, "oaid"

    .line 70
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 72
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "utf-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/s/ci;->d([B)[B

    move-result-object v0

    const-string v1, "YWDR1a2R2WEd0M3RXdHRocg=="

    .line 73
    invoke-static {v1}, Lcom/amap/api/col/s/ci;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/s/cm;->a([B[B)[B

    move-result-object v0

    .line 74
    iput-object v0, p0, Lcom/amap/api/col/s/cl;->j:[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 78
    :catchall_0
    iget-object v0, p0, Lcom/amap/api/col/s/cl;->j:[B

    return-object v0
.end method

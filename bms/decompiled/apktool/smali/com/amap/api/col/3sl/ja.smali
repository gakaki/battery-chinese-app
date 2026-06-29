.class public final Lcom/amap/api/col/3sl/ja;
.super Lcom/amap/api/col/3sl/jc;
.source "AAIDRemapRequest.java"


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

    .line 30
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/jc;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final getEntityBytes()[B
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ja;->j:[B

    if-eqz v0, :cond_0

    return-object v0

    .line 39
    :cond_0
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "method"

    const-string v2, "remap"

    .line 40
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "package_name"

    .line 42
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 1057
    invoke-static {v2}, Lcom/amap/api/col/3sl/ih;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 42
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "model"

    .line 2027
    sget-object v2, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 43
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "os_version"

    .line 2031
    sget-object v2, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    .line 44
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "os_type"

    const-string v2, "Android"

    .line 45
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "sdk_version"

    const-string v2, "4.3.13"

    .line 46
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 48
    invoke-static {}, Lcom/amap/api/col/3sl/iy;->a()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/ja;->a:Ljava/lang/String;

    const-string v2, "t1"

    .line 49
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "old_t1"

    .line 50
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 3091
    invoke-static {v2}, Lcom/amap/api/col/3sl/iv;->g(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 50
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 52
    invoke-static {}, Lcom/amap/api/col/3sl/iy;->b()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/ja;->b:Ljava/lang/String;

    const-string v2, "t2"

    .line 53
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "old_t2"

    .line 54
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 3121
    invoke-static {v2}, Lcom/amap/api/col/3sl/iv;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 54
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 56
    invoke-static {}, Lcom/amap/api/col/3sl/iy;->c()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/ja;->c:Ljava/lang/String;

    const-string v2, "t3"

    .line 57
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "old_t3"

    .line 58
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 3150
    invoke-static {v2}, Lcom/amap/api/col/3sl/iv;->i(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 58
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 60
    invoke-static {}, Lcom/amap/api/col/3sl/iy;->d()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/ja;->d:Ljava/lang/String;

    const-string v2, "s1"

    .line 61
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "old_s1"

    .line 62
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 3180
    invoke-static {v2}, Lcom/amap/api/col/3sl/iv;->j(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 62
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 64
    invoke-static {}, Lcom/amap/api/col/3sl/iy;->e()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/ja;->e:Ljava/lang/String;

    const-string v2, "s2"

    .line 65
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "old_s2"

    .line 66
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 3209
    invoke-static {v2}, Lcom/amap/api/col/3sl/iv;->k(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 66
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 68
    invoke-static {}, Lcom/amap/api/col/3sl/iy;->f()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/ja;->f:Ljava/lang/String;

    const-string v2, "s3"

    .line 69
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "old_s3"

    .line 70
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 3230
    invoke-static {v2}, Lcom/amap/api/col/3sl/iv;->l(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 70
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 72
    invoke-static {}, Lcom/amap/api/col/3sl/iy;->g()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/ja;->g:Ljava/lang/String;

    const-string v2, "s4"

    .line 73
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "old_s4"

    .line 74
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 3251
    invoke-static {v2}, Lcom/amap/api/col/3sl/iv;->m(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 74
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "uuid"

    .line 76
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/3sl/iy;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "android_id"

    .line 4060
    invoke-static {}, Lcom/amap/api/col/3sl/il;->g()Ljava/lang/String;

    move-result-object v2

    .line 77
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "hostname"

    .line 78
    invoke-static {}, Lcom/amap/api/col/3sl/iy;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 80
    iget-object v1, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 4301
    invoke-static {v1}, Lcom/amap/api/col/3sl/il;->t(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/ja;->h:Ljava/lang/String;

    const-string v2, "gaid"

    .line 81
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "old_gaid"

    .line 82
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 4306
    invoke-static {v2}, Lcom/amap/api/col/3sl/iv;->n(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 82
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 84
    iget-object v1, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 4310
    invoke-static {v1}, Lcom/amap/api/col/3sl/il;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/ja;->i:Ljava/lang/String;

    const-string v2, "oaid"

    .line 85
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "old_oaid"

    .line 86
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 4315
    invoke-static {v2}, Lcom/amap/api/col/3sl/iv;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 86
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "aaid"

    .line 88
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 5064
    invoke-static {v2}, Lcom/amap/api/col/3sl/iv;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 88
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "resetToken"

    .line 89
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 5072
    invoke-static {v2}, Lcom/amap/api/col/3sl/iv;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 89
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v1, "uabc"

    .line 90
    iget-object v2, p0, Lcom/amap/api/col/3sl/ja;->k:Landroid/content/Context;

    .line 6068
    invoke-static {v2}, Lcom/amap/api/col/3sl/iv;->e(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 90
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 92
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "utf-8"

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/iu;->d([B)[B

    move-result-object v0

    const-string v1, "YWDR1a2R2WEd0M3RXdHRocg=="

    .line 93
    invoke-static {v1}, Lcom/amap/api/col/3sl/iu;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/iy;->a([B[B)[B

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/ja;->j:[B
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ja;->j:[B

    return-object v0
.end method

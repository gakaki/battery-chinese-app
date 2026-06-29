.class final Lcom/autonavi/aps/amapapi/trans/a$1;
.super Lcom/amap/api/col/3sl/me;
.source "AMapDnsManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/autonavi/aps/amapapi/trans/a;->b(ZI)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Lcom/autonavi/aps/amapapi/trans/a;


# direct methods
.method constructor <init>(Lcom/autonavi/aps/amapapi/trans/a;I)V
    .locals 0

    iput-object p1, p0, Lcom/autonavi/aps/amapapi/trans/a$1;->b:Lcom/autonavi/aps/amapapi/trans/a;

    iput p2, p0, Lcom/autonavi/aps/amapapi/trans/a$1;->a:I

    .line 298
    invoke-direct {p0}, Lcom/amap/api/col/3sl/me;-><init>()V

    return-void
.end method


# virtual methods
.method public final runTask()V
    .locals 7

    const-string v0, "ttl"

    const-string v1, "ipsv6"

    const-string v2, "ips"

    .line 305
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "http://"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->r()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "?host=dualstack-a.apilocate.amap.com&query="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/autonavi/aps/amapapi/trans/a$1;->a:I

    sget v5, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    if-ne v4, v5, :cond_0

    const/4 v4, 0x6

    goto :goto_0

    :cond_0
    const/4 v4, 0x4

    :goto_0
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 309
    new-instance v4, Lcom/autonavi/aps/amapapi/trans/b;

    invoke-direct {v4}, Lcom/autonavi/aps/amapapi/trans/b;-><init>()V

    .line 310
    invoke-virtual {v4, v3}, Lcom/autonavi/aps/amapapi/trans/b;->a(Ljava/lang/String;)V

    .line 311
    invoke-virtual {v4, v3}, Lcom/autonavi/aps/amapapi/trans/b;->b(Ljava/lang/String;)V

    .line 312
    sget-object v3, Lcom/amap/api/col/3sl/lc$a;->e:Lcom/amap/api/col/3sl/lc$a;

    invoke-virtual {v4, v3}, Lcom/autonavi/aps/amapapi/trans/b;->setDegradeAbility(Lcom/amap/api/col/3sl/lc$a;)V

    .line 313
    sget-object v3, Lcom/amap/api/col/3sl/lc$c;->a:Lcom/amap/api/col/3sl/lc$c;

    invoke-virtual {v4, v3}, Lcom/autonavi/aps/amapapi/trans/b;->setHttpProtocol(Lcom/amap/api/col/3sl/lc$c;)V

    .line 315
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/kv;->a()Lcom/amap/api/col/3sl/kv;

    invoke-static {v4}, Lcom/amap/api/col/3sl/kv;->a(Lcom/amap/api/col/3sl/lc;)Lcom/amap/api/col/3sl/ld;

    move-result-object v3

    .line 316
    new-instance v4, Ljava/lang/String;

    iget-object v3, v3, Lcom/amap/api/col/3sl/ld;->a:[B

    invoke-direct {v4, v3}, Ljava/lang/String;-><init>([B)V

    .line 318
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 322
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    sget v5, Lcom/autonavi/aps/amapapi/trans/a;->a:I

    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/trans/a;->a(Lorg/json/JSONArray;I)[Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 323
    array-length v5, v4

    if-lez v5, :cond_1

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/trans/a$1;->b:Lcom/autonavi/aps/amapapi/trans/a;

    sget v6, Lcom/autonavi/aps/amapapi/trans/a;->a:I

    invoke-static {v5, v6}, Lcom/autonavi/aps/amapapi/trans/a;->a(Lcom/autonavi/aps/amapapi/trans/a;I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v5

    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/d;->a()[Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/trans/a;->a([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/trans/a$1;->b:Lcom/autonavi/aps/amapapi/trans/a;

    .line 324
    sget v6, Lcom/autonavi/aps/amapapi/trans/a;->a:I

    invoke-static {v5, v6}, Lcom/autonavi/aps/amapapi/trans/a;->a(Lcom/autonavi/aps/amapapi/trans/a;I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/autonavi/aps/amapapi/d;->a([Ljava/lang/String;)V

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/trans/a$1;->b:Lcom/autonavi/aps/amapapi/trans/a;

    .line 325
    sget v5, Lcom/autonavi/aps/amapapi/trans/a;->a:I

    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/trans/a;->b(Lcom/autonavi/aps/amapapi/trans/a;I)V

    .line 328
    :cond_1
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    sget v5, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/trans/a;->a(Lorg/json/JSONArray;I)[Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 329
    array-length v5, v4

    if-lez v5, :cond_2

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/trans/a$1;->b:Lcom/autonavi/aps/amapapi/trans/a;

    sget v6, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    invoke-static {v5, v6}, Lcom/autonavi/aps/amapapi/trans/a;->a(Lcom/autonavi/aps/amapapi/trans/a;I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v5

    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/d;->a()[Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/trans/a;->a([Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_2

    iget-object v5, p0, Lcom/autonavi/aps/amapapi/trans/a$1;->b:Lcom/autonavi/aps/amapapi/trans/a;

    .line 330
    sget v6, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    invoke-static {v5, v6}, Lcom/autonavi/aps/amapapi/trans/a;->a(Lcom/autonavi/aps/amapapi/trans/a;I)Lcom/autonavi/aps/amapapi/d;

    move-result-object v5

    invoke-virtual {v5, v4}, Lcom/autonavi/aps/amapapi/d;->a([Ljava/lang/String;)V

    iget-object v4, p0, Lcom/autonavi/aps/amapapi/trans/a$1;->b:Lcom/autonavi/aps/amapapi/trans/a;

    .line 331
    sget v5, Lcom/autonavi/aps/amapapi/trans/a;->b:I

    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/trans/a;->b(Lcom/autonavi/aps/amapapi/trans/a;I)V

    .line 335
    :cond_2
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 336
    :cond_3
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 337
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x1e

    if-le v0, v1, :cond_4

    iget-object v1, p0, Lcom/autonavi/aps/amapapi/trans/a$1;->b:Lcom/autonavi/aps/amapapi/trans/a;

    mul-int/lit16 v0, v0, 0x3e8

    int-to-long v2, v0

    .line 340
    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/trans/a;->a(Lcom/autonavi/aps/amapapi/trans/a;J)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    return-void

    :catchall_0
    move-exception v0

    .line 347
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    const-string v2, "key"

    const-string v3, "dnsError"

    .line 349
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "reason"

    .line 350
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/trans/a$1;->b:Lcom/autonavi/aps/amapapi/trans/a;

    .line 355
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/trans/a;->a(Lcom/autonavi/aps/amapapi/trans/a;)Landroid/content/Context;

    move-result-object v0

    const-string v2, "O018"

    invoke-static {v0, v2, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

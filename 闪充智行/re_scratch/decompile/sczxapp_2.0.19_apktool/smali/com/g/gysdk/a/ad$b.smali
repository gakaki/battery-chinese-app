.class public Lcom/g/gysdk/a/ad$b;
.super Lcom/g/gysdk/a/ai$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/g/gysdk/a/ad;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field private b:Lcom/g/gysdk/a/ae$a;

.field private c:Lcom/g/gysdk/a/ae$a;

.field private d:Lcom/g/gysdk/a/ae$a;

.field private e:J


# direct methods
.method private constructor <init>(Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    const-string v0, "parameterCacheTtl"

    invoke-direct {p0, p1}, Lcom/g/gysdk/a/ai$d;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/g/gysdk/a/ad$b;->e()I

    move-result p1

    const/16 v1, 0x4e20

    if-eq p1, v1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/g/gysdk/a/ad$b;->f()Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "data"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "ct"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "agent"

    const-string v3, "key"

    const-string v4, "id"

    if-eqz v1, :cond_1

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/g/gysdk/a/ax;->d:Lcom/g/gysdk/a/ax;

    iget-object v7, v7, Lcom/g/gysdk/a/ax;->i:Ljava/lang/String;

    invoke-virtual {v1, v2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v6, v1}, Lcom/g/gysdk/a/ae$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/a/ae$a;

    move-result-object v1

    iput-object v1, p0, Lcom/g/gysdk/a/ad$b;->b:Lcom/g/gysdk/a/ae$a;

    :cond_1
    const-string v1, "cu2"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/g/gysdk/a/ax;->c:Lcom/g/gysdk/a/ax;

    iget-object v7, v7, Lcom/g/gysdk/a/ax;->i:Ljava/lang/String;

    invoke-virtual {v1, v2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v6, v1}, Lcom/g/gysdk/a/ae$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/a/ae$a;

    move-result-object v1

    iput-object v1, p0, Lcom/g/gysdk/a/ad$b;->d:Lcom/g/gysdk/a/ae$a;

    :cond_2
    const-string v1, "cm"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lcom/g/gysdk/a/ax;->b:Lcom/g/gysdk/a/ax;

    iget-object v5, v5, Lcom/g/gysdk/a/ax;->i:Ljava/lang/String;

    invoke-virtual {v1, v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v3, v1}, Lcom/g/gysdk/a/ae$a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/a/ae$a;

    move-result-object v1

    iput-object v1, p0, Lcom/g/gysdk/a/ad$b;->c:Lcom/g/gysdk/a/ae$a;

    :cond_3
    const-wide/32 v1, 0x278d00

    iput-wide v1, p0, Lcom/g/gysdk/a/ad$b;->e:J

    :try_start_0
    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    iput-wide v1, p0, Lcom/g/gysdk/a/ad$b;->e:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    invoke-static {v0, p1}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;Lcom/g/gysdk/a/ad$1;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/g/gysdk/a/ad$b;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a()Lcom/g/gysdk/a/ae$a;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/ad$b;->b:Lcom/g/gysdk/a/ae$a;

    return-object v0
.end method

.method public b()Lcom/g/gysdk/a/ae$a;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/ad$b;->d:Lcom/g/gysdk/a/ae$a;

    return-object v0
.end method

.method public c()Lcom/g/gysdk/a/ae$a;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/ad$b;->c:Lcom/g/gysdk/a/ae$a;

    return-object v0
.end method

.method public d()J
    .locals 2

    iget-wide v0, p0, Lcom/g/gysdk/a/ad$b;->e:J

    return-wide v0
.end method

.method public bridge synthetic e()I
    .locals 1

    invoke-super {p0}, Lcom/g/gysdk/a/ai$d;->e()I

    move-result v0

    return v0
.end method

.method public bridge synthetic f()Lorg/json/JSONObject;
    .locals 1

    invoke-super {p0}, Lcom/g/gysdk/a/ai$d;->f()Lorg/json/JSONObject;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic g()Ljava/lang/String;
    .locals 1

    invoke-super {p0}, Lcom/g/gysdk/a/ai$d;->g()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.class public Lc/t/m/g/q7;
.super Ljava/lang/Object;
.source "TML"


# instance fields
.field public a:I

.field public final b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/tencent/map/geolocation/TencentPoi;",
            ">;"
        }
    .end annotation
.end field

.field public c:Lc/t/m/g/u7;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/q7;->b:Ljava/util/ArrayList;

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/q7;->b:Ljava/util/ArrayList;

    const-string v0, "stat"

    .line 30
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lc/t/m/g/q7;->a:I

    .line 32
    const-string v0, "subnation"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "DetailsData"

    if-eqz v1, :cond_0

    .line 33
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 34
    new-instance v1, Lc/t/m/g/u7;

    invoke-direct {v1, v0}, Lc/t/m/g/u7;-><init>(Lorg/json/JSONObject;)V

    iput-object v1, p0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    goto :goto_0

    .line 35
    :cond_0
    const-string v0, "results"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 36
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc/t/m/g/q7;->a(Lorg/json/JSONArray;)Lc/t/m/g/u7;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    goto :goto_0

    .line 38
    :cond_1
    sget-object v0, Lc/t/m/g/u7;->n:Lc/t/m/g/u7;

    iput-object v0, p0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    .line 39
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DetailsData: unknown json "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 40
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 41
    invoke-static {v2, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    const-string v0, "poilist"

    .line 45
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 48
    :try_start_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_1
    if-ge v1, v0, :cond_3

    .line 50
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 51
    new-instance v4, Lc/t/m/g/t7;

    invoke-direct {v4, v3}, Lc/t/m/g/t7;-><init>(Lorg/json/JSONObject;)V

    .line 52
    iget-object v3, p0, Lc/t/m/g/q7;->b:Ljava/util/ArrayList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 55
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "json error"

    invoke-static {v2, v0, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    return-void
.end method

.method public static a(Lc/t/m/g/q7;)Lc/t/m/g/q7;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 1
    :cond_0
    new-instance v0, Lc/t/m/g/q7;

    invoke-direct {v0}, Lc/t/m/g/q7;-><init>()V

    .line 2
    iget v1, p0, Lc/t/m/g/q7;->a:I

    iput v1, v0, Lc/t/m/g/q7;->a:I

    .line 3
    iget-object v1, p0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    invoke-static {v1}, Lc/t/m/g/u7;->a(Lc/t/m/g/u7;)Lc/t/m/g/u7;

    move-result-object v1

    iput-object v1, v0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    .line 4
    iget-object p0, p0, Lc/t/m/g/q7;->b:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/tencent/map/geolocation/TencentPoi;

    .line 5
    iget-object v2, v0, Lc/t/m/g/q7;->b:Ljava/util/ArrayList;

    new-instance v3, Lc/t/m/g/t7;

    invoke-direct {v3, v1}, Lc/t/m/g/t7;-><init>(Lcom/tencent/map/geolocation/TencentPoi;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method


# virtual methods
.method public final a(Lorg/json/JSONArray;)Lc/t/m/g/u7;
    .locals 7

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 6
    :cond_0
    sget-object v1, Lc/t/m/g/u7;->n:Lc/t/m/g/u7;

    invoke-static {v1}, Lc/t/m/g/u7;->a(Lc/t/m/g/u7;)Lc/t/m/g/u7;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    .line 10
    :cond_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_2

    const/4 v3, 0x0

    .line 13
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_2

    const-string v4, "n"

    .line 15
    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lc/t/m/g/u7;->a:Ljava/lang/String;

    const-string v4, "p"

    .line 16
    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lc/t/m/g/u7;->e:Ljava/lang/String;

    const-string v4, "c"

    .line 17
    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lc/t/m/g/u7;->f:Ljava/lang/String;

    const-string v4, "d"

    .line 18
    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lc/t/m/g/u7;->g:Ljava/lang/String;

    const-string v4, "adcode"

    .line 19
    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lc/t/m/g/u7;->c:Ljava/lang/String;

    :cond_2
    const/4 v0, 0x1

    if-le v2, v0, :cond_4

    .line 25
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    const-string v3, "address_name"

    .line 26
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 28
    iget-object v4, v1, Lc/t/m/g/u7;->m:Landroid/os/Bundle;

    const-string v5, "addrdesp.name"

    invoke-virtual {v4, v5, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "landmark"

    .line 30
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "second_landmark"

    .line 32
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v3, :cond_3

    .line 35
    iget-object v4, v1, Lc/t/m/g/u7;->m:Landroid/os/Bundle;

    new-instance v5, Lc/t/m/g/p7;

    invoke-direct {v5, v3}, Lc/t/m/g/p7;-><init>(Lorg/json/JSONObject;)V

    const-string v3, "addrdesp.landmark"

    invoke-virtual {v4, v3, v5}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    :cond_3
    if-eqz v0, :cond_4

    .line 39
    iget-object v3, v1, Lc/t/m/g/u7;->m:Landroid/os/Bundle;

    new-instance v4, Lc/t/m/g/p7;

    invoke-direct {v4, v0}, Lc/t/m/g/p7;-><init>(Lorg/json/JSONObject;)V

    const-string v0, "addrdesp.second_landmark"

    invoke-virtual {v3, v0, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    :cond_4
    const/4 v0, 0x2

    if-le v2, v0, :cond_8

    .line 46
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    if-ge v0, v2, :cond_7

    .line 48
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 49
    new-instance v5, Lc/t/m/g/p7;

    invoke-direct {v5, v4}, Lc/t/m/g/p7;-><init>(Lorg/json/JSONObject;)V

    .line 50
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 52
    iget-object v4, v5, Lc/t/m/g/p7;->b:Ljava/lang/String;

    const-string v6, "ST"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 53
    iget-object v4, v5, Lc/t/m/g/p7;->a:Ljava/lang/String;

    iput-object v4, v1, Lc/t/m/g/u7;->j:Ljava/lang/String;

    goto :goto_1

    .line 54
    :cond_5
    iget-object v4, v5, Lc/t/m/g/p7;->b:Ljava/lang/String;

    const-string v6, "ST_NO"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 55
    iget-object v4, v5, Lc/t/m/g/p7;->a:Ljava/lang/String;

    iput-object v4, v1, Lc/t/m/g/u7;->k:Ljava/lang/String;

    :cond_6
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 58
    :cond_7
    iget-object p1, v1, Lc/t/m/g/u7;->m:Landroid/os/Bundle;

    const-string v0, "addrdesp.results"

    invoke-virtual {p1, v0, v3}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_8
    return-object v1
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DetailsData{subnation="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2
    iget-object v1, p0, Lc/t/m/g/q7;->c:Lc/t/m/g/u7;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",poilist=["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4
    iget-object v1, p0, Lc/t/m/g/q7;->b:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/tencent/map/geolocation/TencentPoi;

    .line 5
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const-string v1, "]}"

    .line 7
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

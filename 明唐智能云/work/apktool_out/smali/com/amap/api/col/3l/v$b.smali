.class final Lcom/amap/api/col/3l/v$b;
.super Lcom/amap/api/col/3l/fb;
.source "AuthTerrainTask.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/v;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/amap/api/col/3l/fb<",
        "Ljava/lang/String;",
        "Lcom/amap/api/col/3l/v$c;",
        ">;"
    }
.end annotation


# instance fields
.field private f:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 161
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/fb;-><init>(Landroid/content/Context;Ljava/lang/Object;)V

    const/4 p1, 0x1

    .line 158
    iput-boolean p1, p0, Lcom/amap/api/col/3l/v$b;->f:Z

    const-string p2, "/rest/feedback/terrain"

    .line 162
    iput-object p2, p0, Lcom/amap/api/col/3l/v$b;->d:Ljava/lang/String;

    const/4 p2, 0x0

    .line 163
    iput-boolean p2, p0, Lcom/amap/api/col/3l/v$b;->isPostFlag:Z

    .line 164
    iput-boolean p1, p0, Lcom/amap/api/col/3l/v$b;->f:Z

    return-void
.end method

.method private static b(Ljava/lang/String;)Lcom/amap/api/col/3l/v$c;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fa;
        }
    .end annotation

    .line 210
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "info"

    .line 211
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "infocode"

    .line 212
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "status"

    .line 213
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 215
    new-instance v2, Lcom/amap/api/col/3l/v$c;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/amap/api/col/3l/v$c;-><init>(B)V

    .line 216
    iput-object p0, v2, Lcom/amap/api/col/3l/v$c;->a:Ljava/lang/String;

    .line 217
    iput-object v1, v2, Lcom/amap/api/col/3l/v$c;->b:Ljava/lang/String;

    .line 218
    iput-object v0, v2, Lcom/amap/api/col/3l/v$c;->c:Ljava/lang/String;

    .line 219
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_0

    const-string p0, "10000"

    invoke-static {v1, p0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v3, 0x1

    .line 220
    :cond_0
    iput-boolean v3, v2, Lcom/amap/api/col/3l/v$c;->d:Z
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v2

    :catch_0
    move-exception p0

    .line 223
    invoke-virtual {p0}, Lorg/json/JSONException;->printStackTrace()V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static b([B)Lcom/amap/api/col/3l/v$c;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fa;
        }
    .end annotation

    const/4 v0, 0x0

    .line 184
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const-string v2, "utf-8"

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 186
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    move-object v1, v0

    :goto_0
    if-eqz v1, :cond_1

    const-string p0, ""

    .line 188
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_1

    .line 191
    :cond_0
    invoke-static {v1}, Lcom/amap/api/col/3l/v$b;->b(Ljava/lang/String;)Lcom/amap/api/col/3l/v$c;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_1
    return-object v0
.end method


# virtual methods
.method protected final synthetic a(Ljava/lang/String;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fa;
        }
    .end annotation

    .line 157
    invoke-static {p1}, Lcom/amap/api/col/3l/v$b;->b(Ljava/lang/String;)Lcom/amap/api/col/3l/v$c;

    move-result-object p1

    return-object p1
.end method

.method protected final synthetic a([B)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/amap/api/col/3l/fa;
        }
    .end annotation

    .line 157
    invoke-static {p1}, Lcom/amap/api/col/3l/v$b;->b([B)Lcom/amap/api/col/3l/v$c;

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

    .line 253
    invoke-virtual {p0}, Lcom/amap/api/col/3l/v$b;->getURL()Ljava/lang/String;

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

    .line 231
    new-instance v0, Ljava/util/Hashtable;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/Hashtable;-><init>(I)V

    .line 232
    iget-object v1, p0, Lcom/amap/api/col/3l/v$b;->c:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3l/fj;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "key"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    iget-boolean v1, p0, Lcom/amap/api/col/3l/v$b;->f:Z

    if-eqz v1, :cond_0

    const-string v1, "pname"

    const-string v2, "3dmap"

    .line 235
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    :cond_0
    invoke-static {}, Lcom/amap/api/col/3l/fl;->a()Ljava/lang/String;

    move-result-object v1

    .line 239
    iget-object v2, p0, Lcom/amap/api/col/3l/v$b;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/fv;->b(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v1, v3}, Lcom/amap/api/col/3l/fl;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "ts"

    .line 241
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "scode"

    .line 242
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public final getURL()Ljava/lang/String;
    .locals 2

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "http://restsdk.amap.com"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/amap/api/col/3l/v$b;->d:Ljava/lang/String;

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

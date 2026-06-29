.class public final Lcom/amap/api/col/3l/k;
.super Ljava/lang/Object;
.source "AMapCustomStyleManager.java"

# interfaces
.implements Lcom/amap/api/col/3l/cs$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/k$a;
    }
.end annotation


# instance fields
.field private A:Z

.field private B:Z

.field private C:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "[B>;"
        }
    .end annotation
.end field

.field private D:Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;

.field private E:Lcom/amap/api/maps/model/MyTrafficStyle;

.field private F:Lcom/amap/api/col/3l/k$a;

.field private final a:Ljava/lang/String;

.field private b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field private c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

.field private d:Z

.field private e:Z

.field private f:Z

.field private g:Z

.field private h:Z

.field private i:I

.field private j:Landroid/content/Context;

.field private k:[B

.field private l:[B

.field private m:[B

.field private n:[B

.field private o:[B

.field private p:[B

.field private q:Z

.field private r:Z

.field private s:Z

.field private t:Z

.field private u:Z

.field private v:Lcom/amap/api/col/3l/cs;

.field private w:Lcom/amap/api/col/3l/cs;

.field private x:[B

.field private y:[B

.field private z:[B


# direct methods
.method public constructor <init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;Z)V
    .locals 2

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "__MACOSX"

    .line 85
    iput-object v0, p0, Lcom/amap/api/col/3l/k;->a:Ljava/lang/String;

    const/4 v0, 0x0

    .line 91
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->d:Z

    .line 93
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->e:Z

    .line 94
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->f:Z

    .line 97
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->g:Z

    .line 100
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->h:Z

    const/4 v1, -0x1

    .line 102
    iput v1, p0, Lcom/amap/api/col/3l/k;->i:I

    const/4 v1, 0x0

    .line 110
    iput-object v1, p0, Lcom/amap/api/col/3l/k;->k:[B

    .line 115
    iput-object v1, p0, Lcom/amap/api/col/3l/k;->l:[B

    .line 121
    iput-object v1, p0, Lcom/amap/api/col/3l/k;->m:[B

    .line 127
    iput-object v1, p0, Lcom/amap/api/col/3l/k;->n:[B

    .line 133
    iput-object v1, p0, Lcom/amap/api/col/3l/k;->o:[B

    .line 138
    iput-object v1, p0, Lcom/amap/api/col/3l/k;->p:[B

    .line 147
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->q:Z

    .line 149
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->r:Z

    .line 152
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->s:Z

    .line 158
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->t:Z

    .line 164
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->u:Z

    .line 174
    iput-object v1, p0, Lcom/amap/api/col/3l/k;->x:[B

    .line 177
    iput-object v1, p0, Lcom/amap/api/col/3l/k;->y:[B

    .line 179
    iput-object v1, p0, Lcom/amap/api/col/3l/k;->z:[B

    .line 181
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->A:Z

    .line 189
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->B:Z

    .line 205
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/k;->C:Ljava/util/HashMap;

    .line 429
    new-instance v1, Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-direct {v1}, Lcom/amap/api/maps/model/MyTrafficStyle;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/k;->E:Lcom/amap/api/maps/model/MyTrafficStyle;

    .line 214
    iput-object p1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 215
    iput-object p2, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    .line 216
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->q:Z

    .line 217
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->r:Z

    .line 219
    iput-boolean p3, p0, Lcom/amap/api/col/3l/k;->B:Z

    .line 221
    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getEngineIDWithType(I)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3l/k;->i:I

    return-void
.end method

.method private a(Lcom/autonavi/base/amap/mapcore/MapConfig;)V
    .locals 4

    .line 1045
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 1046
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->C:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    return-void

    .line 1050
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResDataPath()Ljava/lang/String;

    move-result-object v0

    .line 1051
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object v1

    if-nez v1, :cond_1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1052
    invoke-static {v0}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContents(Ljava/lang/String;)[B

    move-result-object v0

    .line 1053
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1, v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleResData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1056
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3l/k;->z:[B

    if-eqz v0, :cond_6

    .line 1058
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->z:[B

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_6

    const/4 v1, 0x1

    .line 1062
    invoke-virtual {p1, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setUseProFunction(Z)V

    .line 1064
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->C:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    const/4 p1, 0x0

    .line 1065
    invoke-static {v0, p1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->uncompressToByteWithKeys([B[Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 1067
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_4

    const-string v2, "__MACOSX"

    .line 1069
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 1072
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    if-eqz v2, :cond_4

    .line 1076
    invoke-static {v2}, Lcom/autonavi/base/amap/mapcore/FileUtil;->isGzip([B)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 1077
    iget-object v3, p0, Lcom/amap/api/col/3l/k;->C:Ljava/util/HashMap;

    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1079
    :cond_5
    iget-object v3, p0, Lcom/amap/api/col/3l/k;->C:Ljava/util/HashMap;

    invoke-static {v2}, Lcom/autonavi/base/amap/mapcore/FileUtil;->compress([B)[B

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_6
    return-void
.end method

.method private a(Ljava/lang/String;Z)V
    .locals 4

    .line 589
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/high16 v1, -0x80000000

    if-nez v0, :cond_0

    .line 590
    invoke-static {p1}, Lcom/amap/api/col/3l/cz;->a(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    const/high16 p1, -0x80000000

    .line 592
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_4

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 593
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->m:[B

    if-nez v0, :cond_1

    .line 594
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "map_assets"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "bktile.data"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssets(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/k;->m:[B

    .line 596
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->m:[B

    if-eqz v0, :cond_4

    const/4 v0, 0x0

    if-nez p2, :cond_2

    const/4 p1, 0x0

    goto :goto_1

    :cond_2
    if-ne p1, v1, :cond_3

    const/4 p2, 0x1

    goto :goto_2

    :cond_3
    :goto_1
    const/4 p2, 0x0

    .line 613
    :goto_2
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->m:[B

    invoke-virtual {v1}, [B->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    invoke-static {v1, v0, p1, p2}, Lcom/amap/api/col/3l/dx;->a([BIIZ)[B

    move-result-object p1

    .line 614
    iget-object p2, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {p2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object p2

    iget v0, p0, Lcom/amap/api/col/3l/k;->i:I

    invoke-virtual {p2, v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setBackgroundTexture(I[B)V

    :cond_4
    return-void
.end method

.method private a(Lorg/json/JSONObject;)V
    .locals 2

    .line 557
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    iget v1, p0, Lcom/amap/api/col/3l/k;->i:I

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setCustomThirdLayerStyle(ILjava/lang/String;)V

    return-void
.end method

.method private a([B)V
    .locals 5

    if-eqz p1, :cond_5

    .line 433
    invoke-static {p1}, Lcom/amap/api/col/3l/cz;->a([B)Lcom/amap/api/col/3l/cw;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 434
    invoke-virtual {p1}, Lcom/amap/api/col/3l/cw;->a()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 436
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/cw;->a()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "mapStyle"

    .line 471
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "visible"

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_0

    :try_start_1
    const-string v4, "bg"

    .line 474
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 478
    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v3

    const-string v4, "lineColor"

    .line 479
    invoke-virtual {p1, v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 482
    :cond_0
    invoke-direct {p0, v2, v3}, Lcom/amap/api/col/3l/k;->a(Ljava/lang/String;Z)V

    const-string p1, "layer"

    .line 486
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v2, "traffic"

    .line 488
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_2

    const-string v2, "multiFillColors"

    .line 491
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 493
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    if-eqz v2, :cond_2

    const-string p1, "smooth"

    .line 497
    invoke-virtual {v2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3l/cz;->a(Ljava/lang/String;)I

    move-result p1

    const-string v1, "slow"

    .line 499
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3l/cz;->a(Ljava/lang/String;)I

    move-result v1

    const-string v3, "congested"

    .line 501
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/amap/api/col/3l/cz;->a(Ljava/lang/String;)I

    move-result v3

    const-string v4, "seriousCongested"

    .line 503
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3l/cz;->a(Ljava/lang/String;)I

    move-result v2

    .line 506
    iget-object v4, p0, Lcom/amap/api/col/3l/k;->E:Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-virtual {v4, p1}, Lcom/amap/api/maps/model/MyTrafficStyle;->setSmoothColor(I)V

    .line 507
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->E:Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/MyTrafficStyle;->setSlowColor(I)V

    .line 508
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->E:Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-virtual {p1, v3}, Lcom/amap/api/maps/model/MyTrafficStyle;->setCongestedColor(I)V

    .line 509
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->E:Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-virtual {p1, v2}, Lcom/amap/api/maps/model/MyTrafficStyle;->setSeriousCongestedColor(I)V

    .line 511
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->p:[B

    if-nez p1, :cond_1

    .line 512
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "map_assets"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "tmc_allinone.data"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssets(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/k;->p:[B

    .line 514
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget-object v1, p0, Lcom/amap/api/col/3l/k;->p:[B

    iget-object v2, p0, Lcom/amap/api/col/3l/k;->E:Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-interface {p1, v1, v2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setTrafficStyleWithTexture([BLcom/amap/api/maps/model/MyTrafficStyle;)V

    :cond_2
    const-string p1, "third_layer"

    .line 520
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 522
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/k;->a(Lorg/json/JSONObject;)V

    :cond_3
    const-string p1, "model_layer"

    .line 526
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_4

    const-string v0, "id"

    .line 542
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 543
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/k;->b(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapCustomStyleManager"

    const-string v1, "setExtraStyle"

    .line 549
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_5
    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 2

    .line 562
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://restapi.amap.com/rest/lbs/geohub/3d/tiles?z=%d&x=%d&y=%d"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "&id="

    .line 563
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 564
    new-instance p1, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;

    invoke-direct {p1}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;-><init>()V

    .line 565
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileProvider;->setUrl(Ljava/lang/String;)V

    .line 566
    new-instance v0, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;-><init>()V

    .line 567
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;->setTileProvider(Lcom/amap/api/maps/model/TileProvider;)V

    .line 570
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->add3DModelTileOverlay(Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;)Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/k;->D:Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 572
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private static b([B)Z
    .locals 6

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 664
    :cond_0
    :try_start_0
    array-length v1, p0

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-ge v1, v3, :cond_1

    return v2

    :cond_1
    const/4 v1, 0x7

    .line 668
    aget-byte v1, p0, v1

    shl-int/lit8 v1, v1, 0x18

    const/high16 v4, -0x1000000

    and-int/2addr v1, v4

    const/4 v4, 0x6

    aget-byte v4, p0, v4

    shl-int/lit8 v4, v4, 0x10

    const/high16 v5, 0xff0000

    and-int/2addr v4, v5

    or-int/2addr v1, v4

    const/4 v4, 0x5

    aget-byte v4, p0, v4

    shl-int/lit8 v3, v4, 0x8

    const v4, 0xff00

    and-int/2addr v3, v4

    or-int/2addr v1, v3

    const/4 v3, 0x4

    aget-byte p0, p0, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    and-int/lit16 p0, p0, 0xff

    or-int/2addr p0, v1

    const/16 v1, 0x7d1

    if-eq p0, v1, :cond_2

    return v2

    :catchall_0
    move-exception p0

    const-string v1, "AMapCustomStyleManager"

    const-string v2, "checkData"

    .line 680
    invoke-static {p0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 681
    invoke-static {p0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_2
    return v0
.end method

.method private static c(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    return-object p0

    :cond_0
    const-string v0, "99999_"

    .line 1033
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    return-object p0

    :cond_1
    const/4 v2, 0x0

    .line 1038
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v1, ""

    .line 1039
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static c([B)[B
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 932
    array-length v1, p0

    if-nez v1, :cond_0

    goto :goto_2

    .line 935
    :cond_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 936
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 939
    :try_start_0
    new-instance p0, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p0, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v3, 0x100

    :try_start_1
    new-array v3, v3, [B

    .line 942
    :goto_0
    invoke-virtual {p0, v3}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v4

    if-ltz v4, :cond_1

    const/4 v5, 0x0

    .line 943
    invoke-virtual {v1, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 945
    :cond_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 950
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 951
    invoke-static {v2}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 952
    invoke-static {p0}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    return-object v0

    :catchall_0
    move-exception v3

    goto :goto_1

    :catchall_1
    move-exception v3

    move-object p0, v0

    .line 947
    :goto_1
    :try_start_2
    invoke-static {v3}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 948
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 950
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 951
    invoke-static {v2}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 952
    invoke-static {p0}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    return-object v0

    :catchall_2
    move-exception v0

    .line 950
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 951
    invoke-static {v2}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 952
    invoke-static {p0}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 953
    throw v0

    :cond_2
    :goto_2
    return-object v0
.end method

.method private f()V
    .locals 4

    .line 625
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 626
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->p:[B

    if-eqz v0, :cond_0

    .line 628
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    iget v1, p0, Lcom/amap/api/col/3l/k;->i:I

    iget-object v2, p0, Lcom/amap/api/col/3l/k;->p:[B

    new-instance v3, Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-direct {v3}, Lcom/amap/api/maps/model/MyTrafficStyle;-><init>()V

    invoke-virtual {v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setTrafficStyleWithTexture(I[BLcom/amap/api/maps/model/MyTrafficStyle;)V

    .line 632
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 633
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->m:[B

    if-eqz v0, :cond_1

    .line 634
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    iget v1, p0, Lcom/amap/api/col/3l/k;->i:I

    iget-object v2, p0, Lcom/amap/api/col/3l/k;->m:[B

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setBackgroundTexture(I[B)V

    .line 639
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->D:Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;

    if-eqz v0, :cond_2

    .line 640
    invoke-virtual {v0}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;->remove()V

    :cond_2
    const/4 v0, 0x0

    .line 643
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->u:Z

    return-void
.end method

.method private g()V
    .locals 4

    .line 689
    iget-boolean v0, p0, Lcom/amap/api/col/3l/k;->B:Z

    const-string v1, "map_assets"

    if-eqz v0, :cond_0

    .line 690
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->l:[B

    if-nez v0, :cond_1

    .line 692
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "style_1_16_3569740208.data"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssets(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3l/k;->c([B)[B

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/k;->l:[B

    goto :goto_0

    .line 695
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->l:[B

    if-nez v0, :cond_1

    .line 697
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "style_1_18_1627443174.data"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssets(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3l/k;->c([B)[B

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/k;->l:[B

    .line 708
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    iget v1, p0, Lcom/amap/api/col/3l/k;->i:I

    iget-object v2, p0, Lcom/amap/api/col/3l/k;->l:[B

    iget-object v3, p0, Lcom/amap/api/col/3l/k;->k:[B

    invoke-virtual {v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setCustomStyleData(I[B[B)V

    const/4 v0, 0x0

    .line 709
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->t:Z

    .line 712
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->C:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method private h()V
    .locals 3

    .line 724
    iget-boolean v0, p0, Lcom/amap/api/col/3l/k;->s:Z

    if-eqz v0, :cond_1

    .line 726
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->n:[B

    if-nez v0, :cond_0

    .line 727
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "map_assets"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "icons-for-custom_5_18_1616413149.data"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssets(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/k;->n:[B

    :cond_0
    const/4 v0, 0x0

    .line 730
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->s:Z

    .line 732
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    iget v1, p0, Lcom/amap/api/col/3l/k;->i:I

    iget-object v2, p0, Lcom/amap/api/col/3l/k;->n:[B

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setCustomStyleTexture(I[B)V

    :cond_1
    return-void
.end method

.method private i()V
    .locals 2

    .line 1170
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1171
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleId(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1172
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleDataPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1173
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1174
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleTexturePath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1175
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleTextureData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1176
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleExtraData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1177
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleExtraPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    :cond_0
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 7

    .line 229
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-nez v0, :cond_0

    return-void

    .line 232
    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/k;->r:Z

    if-eqz v0, :cond_1

    return-void

    .line 238
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    .line 244
    :cond_2
    monitor-enter p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 248
    :try_start_1
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isHideLogoEnable()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_5

    .line 249
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 251
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v1

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->isLogoEnable()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 252
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 254
    iget-boolean v1, p0, Lcom/amap/api/col/3l/k;->t:Z

    if-eqz v1, :cond_5

    .line 255
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v1

    invoke-interface {v1, v3}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->setLogoEnable(Z)V

    goto :goto_0

    .line 258
    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v1

    invoke-interface {v1, v2}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->setLogoEnable(Z)V

    goto :goto_0

    .line 264
    :cond_4
    iget-boolean v1, p0, Lcom/amap/api/col/3l/k;->t:Z

    if-nez v1, :cond_5

    .line 265
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v1

    invoke-interface {v1, v2}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->setLogoEnable(Z)V

    .line 272
    :cond_5
    :goto_0
    iget-boolean v1, p0, Lcom/amap/api/col/3l/k;->d:Z

    if-eqz v1, :cond_a

    .line 274
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 275
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v1

    iget v4, p0, Lcom/amap/api/col/3l/k;->i:I

    invoke-virtual {v1, v4, v3, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setNativeMapModeAndStyle(III)Z

    .line 277
    invoke-virtual {v0, v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomStyleEnable(Z)V

    .line 278
    iput-boolean v3, p0, Lcom/amap/api/col/3l/k;->d:Z

    goto :goto_1

    .line 280
    :cond_6
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v1

    iget v2, p0, Lcom/amap/api/col/3l/k;->i:I

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapStyleMode()I

    move-result v4

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapStyleTime()I

    move-result v5

    invoke-virtual {v1, v2, v4, v5}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setNativeMapModeAndStyle(III)Z

    .line 281
    iput-boolean v3, p0, Lcom/amap/api/col/3l/k;->t:Z

    .line 284
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 287
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapStyleMode()I

    move-result v1

    if-nez v1, :cond_7

    .line 288
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapStyleTime()I

    move-result v1

    if-nez v1, :cond_7

    .line 291
    invoke-direct {p0}, Lcom/amap/api/col/3l/k;->g()V

    .line 296
    :cond_7
    invoke-direct {p0}, Lcom/amap/api/col/3l/k;->h()V

    .line 298
    iget-boolean v1, p0, Lcom/amap/api/col/3l/k;->u:Z

    if-eqz v1, :cond_8

    .line 299
    invoke-direct {p0}, Lcom/amap/api/col/3l/k;->f()V

    .line 302
    :cond_8
    invoke-virtual {v0, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomStyleEnable(Z)V

    .line 305
    :cond_9
    iput-boolean v3, p0, Lcom/amap/api/col/3l/k;->d:Z

    .line 306
    monitor-exit p0

    return-void

    .line 310
    :cond_a
    :goto_1
    iget-boolean v1, p0, Lcom/amap/api/col/3l/k;->f:Z

    if-eqz v1, :cond_e

    .line 311
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTexturePath()Ljava/lang/String;

    move-result-object v1

    .line 313
    iget-object v4, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v4}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v4

    if-nez v4, :cond_b

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 314
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContents(Ljava/lang/String;)[B

    move-result-object v1

    .line 315
    iget-object v4, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v4, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleTextureData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 319
    :cond_b
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v1

    if-eqz v1, :cond_d

    .line 322
    iput-boolean v2, p0, Lcom/amap/api/col/3l/k;->A:Z

    .line 325
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 327
    iput-boolean v2, p0, Lcom/amap/api/col/3l/k;->s:Z

    .line 328
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v1

    iget v4, p0, Lcom/amap/api/col/3l/k;->i:I

    iget-object v5, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v5}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setCustomStyleTexture(I[B)V

    .line 331
    invoke-virtual {v0, v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setUseProFunction(Z)V

    goto :goto_2

    .line 334
    :cond_c
    invoke-direct {p0}, Lcom/amap/api/col/3l/k;->h()V

    goto :goto_2

    .line 338
    :cond_d
    invoke-direct {p0}, Lcom/amap/api/col/3l/k;->h()V

    .line 341
    iput-boolean v3, p0, Lcom/amap/api/col/3l/k;->A:Z

    .line 345
    :goto_2
    iput-boolean v3, p0, Lcom/amap/api/col/3l/k;->f:Z

    .line 349
    :cond_e
    iget-boolean v1, p0, Lcom/amap/api/col/3l/k;->e:Z

    if-eqz v1, :cond_16

    .line 350
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleDataPath()Ljava/lang/String;

    move-result-object v1

    .line 351
    iget-object v4, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v4}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleData()[B

    move-result-object v4

    if-nez v4, :cond_f

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_f

    .line 352
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContents(Ljava/lang/String;)[B

    move-result-object v1

    .line 353
    iget-object v4, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v4, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 356
    :cond_f
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleData()[B

    move-result-object v1

    if-nez v1, :cond_11

    iget-object v1, p0, Lcom/amap/api/col/3l/k;->x:[B

    if-eqz v1, :cond_10

    goto :goto_3

    .line 385
    :cond_10
    iget-boolean v1, p0, Lcom/amap/api/col/3l/k;->t:Z

    if-eqz v1, :cond_15

    .line 387
    iput-boolean v2, p0, Lcom/amap/api/col/3l/k;->d:Z

    .line 388
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1, v3}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setEnable(Z)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    goto :goto_5

    .line 357
    :cond_11
    :goto_3
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->o:[B

    if-nez v1, :cond_12

    .line 358
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "map_assets"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "style-for-custom_0_18_1641525834.data"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssets(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3l/k;->c([B)[B

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/k;->o:[B

    .line 362
    :cond_12
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->x:[B

    if-eqz v1, :cond_13

    iget-object v1, p0, Lcom/amap/api/col/3l/k;->x:[B

    goto :goto_4

    :cond_13
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleData()[B

    move-result-object v1

    .line 364
    :goto_4
    invoke-static {v1}, Lcom/amap/api/col/3l/k;->b([B)Z

    move-result v4

    if-nez v4, :cond_14

    .line 366
    invoke-static {}, Lcom/amap/api/col/3l/dd;->a()V

    goto :goto_5

    .line 371
    :cond_14
    iget-object v4, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v4}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v4

    iget v5, p0, Lcom/amap/api/col/3l/k;->i:I

    iget-object v6, p0, Lcom/amap/api/col/3l/k;->o:[B

    invoke-virtual {v4, v5, v1, v6}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setCustomStyleData(I[B[B)V

    .line 374
    iput-boolean v2, p0, Lcom/amap/api/col/3l/k;->t:Z

    .line 377
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v1, :cond_15

    .line 378
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->resetRenderTime()V

    .line 393
    :cond_15
    :goto_5
    iput-boolean v3, p0, Lcom/amap/api/col/3l/k;->e:Z

    .line 398
    :cond_16
    iget-boolean v1, p0, Lcom/amap/api/col/3l/k;->g:Z

    if-eqz v1, :cond_1b

    .line 399
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraPath()Ljava/lang/String;

    move-result-object v1

    .line 400
    iget-object v4, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v4}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraData()[B

    move-result-object v4

    if-nez v4, :cond_17

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_17

    .line 401
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContents(Ljava/lang/String;)[B

    move-result-object v1

    .line 402
    iget-object v4, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v4, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleExtraData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 405
    :cond_17
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraData()[B

    move-result-object v1

    if-nez v1, :cond_18

    iget-object v1, p0, Lcom/amap/api/col/3l/k;->y:[B

    if-eqz v1, :cond_1a

    .line 407
    :cond_18
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->y:[B

    if-eqz v1, :cond_19

    iget-object v1, p0, Lcom/amap/api/col/3l/k;->y:[B

    goto :goto_6

    :cond_19
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraData()[B

    move-result-object v1

    :goto_6
    if-eqz v1, :cond_1a

    .line 409
    invoke-direct {p0, v1}, Lcom/amap/api/col/3l/k;->a([B)V

    .line 410
    iput-boolean v2, p0, Lcom/amap/api/col/3l/k;->u:Z

    .line 414
    :cond_1a
    iput-boolean v3, p0, Lcom/amap/api/col/3l/k;->g:Z

    .line 417
    :cond_1b
    iget-boolean v1, p0, Lcom/amap/api/col/3l/k;->h:Z

    if-eqz v1, :cond_1c

    .line 418
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/k;->a(Lcom/autonavi/base/amap/mapcore/MapConfig;)V

    .line 419
    iput-boolean v3, p0, Lcom/amap/api/col/3l/k;->h:Z

    .line 421
    :cond_1c
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    const-string v1, "AMapCustomStyleManager"

    const-string v2, "updateStyle"

    .line 424
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final a(Lcom/amap/api/col/3l/k$a;)V
    .locals 0

    .line 1135
    iput-object p1, p0, Lcom/amap/api/col/3l/k;->F:Lcom/amap/api/col/3l/k$a;

    return-void
.end method

.method public final a(Lcom/amap/api/maps/model/CustomMapStyleOptions;)V
    .locals 7

    .line 743
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 750
    :cond_1
    monitor-enter p0

    .line 751
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/k;->q:Z

    const/4 v1, 0x1

    if-nez v0, :cond_2

    .line 752
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->q:Z

    .line 753
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 755
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->d:Z

    .line 761
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v2

    if-eq v0, v2, :cond_3

    .line 762
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setEnable(Z)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 763
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->d:Z

    .line 764
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v2

    invoke-static {v0, v2}, Lcom/amap/api/col/3l/du;->b(Landroid/content/Context;Z)V

    .line 767
    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    .line 772
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 773
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleId(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 774
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v0

    .line 775
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 776
    iget-object v3, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v3, :cond_7

    iget-object v3, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 777
    iget-object v3, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 779
    iget-object v3, p0, Lcom/amap/api/col/3l/k;->v:Lcom/amap/api/col/3l/cs;

    if-nez v3, :cond_5

    .line 781
    iget-boolean v3, p0, Lcom/amap/api/col/3l/k;->B:Z

    if-eqz v3, :cond_4

    .line 782
    new-instance v3, Lcom/amap/api/col/3l/cs;

    iget-object v4, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    const/4 v5, 0x2

    const-string v6, "abroad_sdk_json_sdk_780_zip"

    invoke-direct {v3, v4, p0, v5, v6}, Lcom/amap/api/col/3l/cs;-><init>(Landroid/content/Context;Lcom/amap/api/col/3l/cs$a;ILjava/lang/String;)V

    iput-object v3, p0, Lcom/amap/api/col/3l/k;->v:Lcom/amap/api/col/3l/cs;

    goto :goto_0

    .line 784
    :cond_4
    new-instance v3, Lcom/amap/api/col/3l/cs;

    iget-object v4, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    const-string v5, "sdk_780"

    invoke-direct {v3, v4, p0, v1, v5}, Lcom/amap/api/col/3l/cs;-><init>(Landroid/content/Context;Lcom/amap/api/col/3l/cs$a;ILjava/lang/String;)V

    iput-object v3, p0, Lcom/amap/api/col/3l/k;->v:Lcom/amap/api/col/3l/cs;

    .line 790
    :cond_5
    :goto_0
    iget-object v3, p0, Lcom/amap/api/col/3l/k;->v:Lcom/amap/api/col/3l/cs;

    invoke-virtual {v3, v0}, Lcom/amap/api/col/3l/cs;->a(Ljava/lang/String;)V

    .line 791
    iget-object v3, p0, Lcom/amap/api/col/3l/k;->v:Lcom/amap/api/col/3l/cs;

    invoke-virtual {v3}, Lcom/amap/api/col/3l/cs;->b()V

    .line 795
    iget-object v3, p0, Lcom/amap/api/col/3l/k;->w:Lcom/amap/api/col/3l/cs;

    if-nez v3, :cond_6

    .line 797
    new-instance v3, Lcom/amap/api/col/3l/cs;

    iget-object v4, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    const/4 v5, 0x0

    invoke-direct {v3, v4, p0, v2, v5}, Lcom/amap/api/col/3l/cs;-><init>(Landroid/content/Context;Lcom/amap/api/col/3l/cs$a;ILjava/lang/String;)V

    iput-object v3, p0, Lcom/amap/api/col/3l/k;->w:Lcom/amap/api/col/3l/cs;

    .line 799
    :cond_6
    iget-object v2, p0, Lcom/amap/api/col/3l/k;->w:Lcom/amap/api/col/3l/cs;

    invoke-virtual {v2, v0}, Lcom/amap/api/col/3l/cs;->a(Ljava/lang/String;)V

    .line 800
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->w:Lcom/amap/api/col/3l/cs;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/cs;->b()V

    .line 811
    :cond_7
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleDataPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleDataPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 812
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleDataPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleDataPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 814
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->e:Z

    .line 818
    :cond_8
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleData()[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleData()[B

    move-result-object v2

    if-eq v0, v2, :cond_9

    .line 819
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleData()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 821
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->e:Z

    .line 825
    :cond_9
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTexturePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTexturePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    .line 826
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTexturePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleTexturePath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 827
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->f:Z

    .line 831
    :cond_a
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v2

    if-eq v0, v2, :cond_b

    .line 832
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleTextureData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 833
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->f:Z

    .line 838
    :cond_b
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 839
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleExtraPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 840
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->g:Z

    .line 844
    :cond_c
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraData()[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraData()[B

    move-result-object v2

    if-eq v0, v2, :cond_d

    .line 845
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraData()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleExtraData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 846
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->g:Z

    .line 850
    :cond_d
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResDataPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResDataPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 851
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResDataPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleResDataPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 852
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->h:Z

    .line 856
    :cond_e
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object v2

    if-eq v0, v2, :cond_f

    .line 857
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleResData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 858
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->h:Z

    .line 862
    :cond_f
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    invoke-static {p1, v1}, Lcom/amap/api/col/3l/du;->a(Landroid/content/Context;Z)V

    goto :goto_1

    .line 865
    :cond_10
    invoke-direct {p0}, Lcom/amap/api/col/3l/k;->i()V

    .line 867
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    invoke-static {p1, v2}, Lcom/amap/api/col/3l/du;->a(Landroid/content/Context;Z)V

    .line 869
    :goto_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final a([BI)V
    .locals 0

    .line 971
    invoke-virtual {p0, p1, p2}, Lcom/amap/api/col/3l/k;->b([BI)V

    return-void
.end method

.method public final a(Ljava/lang/String;)[B
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1099
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    .line 1104
    :cond_1
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1105
    invoke-static {p1}, Lcom/amap/api/col/3l/k;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1106
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->j:Landroid/content/Context;

    const-string v1, "map_assets"

    invoke-static {v0, v1, p1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssetsByPreName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p1

    return-object p1

    .line 1109
    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/3l/k;->C:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 1110
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1111
    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1112
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->C:Ljava/util/HashMap;

    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1

    :cond_4
    return-object v0
.end method

.method public final b()V
    .locals 2

    .line 877
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-nez v0, :cond_0

    return-void

    .line 880
    :cond_0
    monitor-enter p0

    .line 882
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 883
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v0

    if-nez v0, :cond_1

    .line 887
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleId(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 888
    iput-object v1, p0, Lcom/amap/api/col/3l/k;->x:[B

    .line 889
    iput-object v1, p0, Lcom/amap/api/col/3l/k;->y:[B

    .line 890
    iput-object v1, p0, Lcom/amap/api/col/3l/k;->z:[B

    :cond_1
    const/4 v0, 0x1

    .line 894
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->f:Z

    .line 895
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->e:Z

    .line 896
    iget-boolean v1, p0, Lcom/amap/api/col/3l/k;->u:Z

    if-eqz v1, :cond_2

    .line 897
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->g:Z

    .line 900
    :cond_2
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->d:Z

    .line 901
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->h:Z

    .line 902
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public final b([BI)V
    .locals 4

    .line 977
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-eqz v0, :cond_4

    .line 978
    monitor-enter p0

    .line 979
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_3

    .line 980
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 981
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x1

    .line 984
    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setUseProFunction(Z)V

    if-ne p2, v1, :cond_0

    .line 988
    iput-object p1, p0, Lcom/amap/api/col/3l/k;->x:[B

    .line 989
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->e:Z

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    .line 992
    iput-object p1, p0, Lcom/amap/api/col/3l/k;->y:[B

    .line 993
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->g:Z

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p2, v0, :cond_3

    .line 997
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_sdk_780.data"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 998
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v3}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_abroad_sdk.json"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p2, v0, v3

    aput-object v2, v0, v1

    .line 1001
    invoke-static {p1, v0}, Lcom/autonavi/base/amap/mapcore/FileUtil;->uncompressToByteWithKeys([B[Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1004
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    if-eqz p2, :cond_2

    .line 1007
    iput-object p2, p0, Lcom/amap/api/col/3l/k;->x:[B

    .line 1008
    iput-boolean v1, p0, Lcom/amap/api/col/3l/k;->e:Z

    .line 1010
    :cond_2
    invoke-interface {p1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    if-eqz p1, :cond_3

    .line 1011
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->F:Lcom/amap/api/col/3l/k$a;

    if-eqz p1, :cond_3

    .line 1012
    iget-object p1, p0, Lcom/amap/api/col/3l/k;->F:Lcom/amap/api/col/3l/k$a;

    invoke-interface {p1}, Lcom/amap/api/col/3l/k$a;->a()V

    .line 1020
    :cond_3
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_4
    return-void
.end method

.method public final c()V
    .locals 1

    .line 1143
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-nez v0, :cond_0

    .line 1144
    new-instance v0, Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    :cond_0
    return-void
.end method

.method public final d()Z
    .locals 1

    .line 1149
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final e()V
    .locals 2

    .line 1156
    monitor-enter p0

    .line 1157
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-eqz v0, :cond_0

    .line 1158
    iget-object v0, p0, Lcom/amap/api/col/3l/k;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setEnable(Z)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1159
    invoke-direct {p0}, Lcom/amap/api/col/3l/k;->i()V

    const/4 v0, 0x1

    .line 1160
    iput-boolean v0, p0, Lcom/amap/api/col/3l/k;->d:Z

    .line 1162
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

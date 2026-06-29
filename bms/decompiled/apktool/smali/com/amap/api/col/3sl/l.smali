.class public final Lcom/amap/api/col/3sl/l;
.super Ljava/lang/Object;
.source "AMapCustomStyleManager.java"

# interfaces
.implements Lcom/amap/api/col/3sl/ct$a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/l$a;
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

.field private F:Lcom/amap/api/col/3sl/l$a;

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

.field private v:Lcom/amap/api/col/3sl/ct;

.field private w:Lcom/amap/api/col/3sl/ct;

.field private x:[B

.field private y:[B

.field private z:[B


# direct methods
.method public constructor <init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;Z)V
    .locals 2

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "__MACOSX"

    iput-object v0, p0, Lcom/amap/api/col/3sl/l;->a:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->d:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->e:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->f:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->g:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->h:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/amap/api/col/3sl/l;->i:I

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->k:[B

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->l:[B

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->m:[B

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->n:[B

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->o:[B

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->p:[B

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->q:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->r:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->s:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->t:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->u:Z

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->x:[B

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->y:[B

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->z:[B

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->A:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->B:Z

    .line 205
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->C:Ljava/util/HashMap;

    .line 429
    new-instance v1, Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-direct {v1}, Lcom/amap/api/maps/model/MyTrafficStyle;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->E:Lcom/amap/api/maps/model/MyTrafficStyle;

    iput-object p1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iput-object p2, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->q:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->r:Z

    iput-boolean p3, p0, Lcom/amap/api/col/3sl/l;->B:Z

    .line 221
    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getEngineIDWithType(I)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/l;->i:I

    return-void
.end method

.method private a(Lcom/autonavi/base/amap/mapcore/MapConfig;)V
    .locals 4

    .line 1025
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->C:Ljava/util/HashMap;

    .line 1026
    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1030
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResDataPath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1031
    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object v1

    if-nez v1, :cond_1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 1032
    invoke-static {v0}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContents(Ljava/lang/String;)[B

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1033
    invoke-virtual {v1, v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleResData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1036
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->z:[B

    if-eqz v0, :cond_6

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->z:[B

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1038
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_6

    const/4 v1, 0x1

    .line 1042
    invoke-virtual {p1, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setUseProFunction(Z)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->C:Ljava/util/HashMap;

    .line 1044
    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    const/4 p1, 0x0

    .line 1045
    invoke-static {v0, p1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->uncompressToByteWithKeys([B[Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 1047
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

    .line 1049
    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 1052
    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    if-eqz v2, :cond_4

    .line 1056
    invoke-static {v2}, Lcom/autonavi/base/amap/mapcore/FileUtil;->isGzip([B)Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/amap/api/col/3sl/l;->C:Ljava/util/HashMap;

    .line 1057
    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_5
    iget-object v3, p0, Lcom/amap/api/col/3sl/l;->C:Ljava/util/HashMap;

    .line 1059
    invoke-static {v2}, Lcom/autonavi/base/amap/mapcore/FileUtil;->compress([B)[B

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_6
    return-void
.end method

.method private a(Ljava/lang/String;Z)V
    .locals 4

    .line 590
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/high16 v1, -0x80000000

    if-nez v0, :cond_0

    .line 591
    invoke-static {p1}, Lcom/amap/api/col/3sl/da;->a(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    const/high16 p1, -0x80000000

    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_4

    .line 593
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->m:[B

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    .line 595
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "map_custom"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "custom_bktile.data"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssets(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/l;->m:[B

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->m:[B

    if-eqz v0, :cond_4

    const/4 v2, 0x0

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

    .line 614
    :goto_2
    invoke-virtual {v0}, [B->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [B

    invoke-static {v0, v2, p1, p2}, Lcom/amap/api/col/3sl/dy;->a([BIIZ)[B

    move-result-object p1

    iget-object p2, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 615
    invoke-interface {p2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object p2

    iget v0, p0, Lcom/amap/api/col/3sl/l;->i:I

    invoke-virtual {p2, v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setBackgroundTexture(I[B)V

    :cond_4
    return-void
.end method

.method private a(Lorg/json/JSONObject;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 557
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    iget v1, p0, Lcom/amap/api/col/3sl/l;->i:I

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setCustomThirdLayerStyle(ILjava/lang/String;)V

    return-void
.end method

.method private a([B)V
    .locals 5

    if-eqz p1, :cond_5

    .line 433
    invoke-static {p1}, Lcom/amap/api/col/3sl/da;->a([B)Lcom/amap/api/col/3sl/cx;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 434
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/cx;->a()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 436
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/cx;->a()Ljava/lang/String;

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
    invoke-direct {p0, v2, v3}, Lcom/amap/api/col/3sl/l;->a(Ljava/lang/String;Z)V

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

    invoke-static {p1}, Lcom/amap/api/col/3sl/da;->a(Ljava/lang/String;)I

    move-result p1

    const-string v1, "slow"

    .line 499
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/da;->a(Ljava/lang/String;)I

    move-result v1

    const-string v3, "congested"

    .line 501
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/amap/api/col/3sl/da;->a(Ljava/lang/String;)I

    move-result v3

    const-string v4, "seriousCongested"

    .line 503
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/amap/api/col/3sl/da;->a(Ljava/lang/String;)I

    move-result v2

    iget-object v4, p0, Lcom/amap/api/col/3sl/l;->E:Lcom/amap/api/maps/model/MyTrafficStyle;

    .line 506
    invoke-virtual {v4, p1}, Lcom/amap/api/maps/model/MyTrafficStyle;->setSmoothColor(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->E:Lcom/amap/api/maps/model/MyTrafficStyle;

    .line 507
    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/MyTrafficStyle;->setSlowColor(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->E:Lcom/amap/api/maps/model/MyTrafficStyle;

    .line 508
    invoke-virtual {p1, v3}, Lcom/amap/api/maps/model/MyTrafficStyle;->setCongestedColor(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->E:Lcom/amap/api/maps/model/MyTrafficStyle;

    .line 509
    invoke-virtual {p1, v2}, Lcom/amap/api/maps/model/MyTrafficStyle;->setSeriousCongestedColor(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->p:[B

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    .line 512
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

    iput-object p1, p0, Lcom/amap/api/col/3sl/l;->p:[B

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->p:[B

    iget-object v2, p0, Lcom/amap/api/col/3sl/l;->E:Lcom/amap/api/maps/model/MyTrafficStyle;

    .line 514
    invoke-interface {p1, v1, v2}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setTrafficStyleWithTexture([BLcom/amap/api/maps/model/MyTrafficStyle;)V

    :cond_2
    const-string p1, "third_layer"

    .line 520
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 522
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/l;->a(Lorg/json/JSONObject;)V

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
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/l;->b(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapCustomStyleManager"

    const-string v1, "setExtraStyle"

    .line 549
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_5
    return-void
.end method

.method private b(Ljava/lang/String;)V
    .locals 2

    .line 562
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://restapi.amap.com/rest/lbs/geohub/3d/tiles?z=%d&x=%d&y=%d&id="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 563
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

    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 570
    invoke-interface {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->add3DModelTileOverlay(Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;)Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/l;->D:Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 572
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private b([B)Z
    .locals 3

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 658
    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v1

    iget v2, p0, Lcom/amap/api/col/3sl/l;->i:I

    invoke-virtual {v1, v2, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->checkCustomStyleData(I[B)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    const-string v1, "AMapCustomStyleManager"

    const-string v2, "checkData"

    .line 660
    invoke-static {p1, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 661
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return v0
.end method

.method private static c(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    return-object p0

    :cond_0
    const-string v0, "99999_"

    .line 1013
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_1

    return-object p0

    :cond_1
    const/4 v2, 0x0

    .line 1018
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    const-string v1, ""

    .line 1019
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static c([B)[B
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    .line 912
    array-length v1, p0

    if-nez v1, :cond_0

    goto :goto_2

    .line 915
    :cond_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 916
    new-instance v2, Ljava/io/ByteArrayInputStream;

    invoke-direct {v2, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 919
    :try_start_0
    new-instance p0, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p0, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v3, 0x100

    :try_start_1
    new-array v3, v3, [B

    .line 922
    :goto_0
    invoke-virtual {p0, v3}, Ljava/util/zip/GZIPInputStream;->read([B)I

    move-result v4

    if-ltz v4, :cond_1

    const/4 v5, 0x0

    .line 923
    invoke-virtual {v1, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 925
    :cond_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 930
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 931
    invoke-static {v2}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 932
    invoke-static {p0}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    return-object v0

    :catchall_0
    move-exception v3

    goto :goto_1

    :catchall_1
    move-exception v3

    move-object p0, v0

    .line 927
    :goto_1
    :try_start_2
    invoke-static {v3}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 928
    invoke-virtual {v3}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 930
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 931
    invoke-static {v2}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 932
    invoke-static {p0}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    return-object v0

    :catchall_2
    move-exception v0

    .line 930
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 931
    invoke-static {v2}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 932
    invoke-static {p0}, Lcom/autonavi/base/amap/mapcore/tools/GLFileUtil;->closeQuietly(Ljava/io/Closeable;)V

    .line 933
    throw v0

    :cond_2
    :goto_2
    return-object v0
.end method

.method private f()V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_0

    .line 626
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->p:[B

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 629
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    iget v1, p0, Lcom/amap/api/col/3sl/l;->i:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/l;->p:[B

    new-instance v3, Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-direct {v3}, Lcom/amap/api/maps/model/MyTrafficStyle;-><init>()V

    invoke-virtual {v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setTrafficStyleWithTexture(I[BLcom/amap/api/maps/model/MyTrafficStyle;)V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_1

    .line 633
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->m:[B

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 635
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    iget v1, p0, Lcom/amap/api/col/3sl/l;->i:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/l;->m:[B

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setBackgroundTexture(I[B)V

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->D:Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;

    if-eqz v0, :cond_2

    .line 641
    invoke-virtual {v0}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;->remove()V

    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->u:Z

    return-void
.end method

.method private g()V
    .locals 4

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/l;->B:Z

    const-string v1, "map_assets"

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->l:[B

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    .line 672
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

    invoke-static {v0}, Lcom/amap/api/col/3sl/l;->c([B)[B

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/l;->l:[B

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->l:[B

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    .line 677
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "style_1_s_21_1680092748.data"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssets(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/amap/api/col/3sl/l;->c([B)[B

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/l;->l:[B

    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 688
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    iget v1, p0, Lcom/amap/api/col/3sl/l;->i:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/l;->l:[B

    iget-object v3, p0, Lcom/amap/api/col/3sl/l;->k:[B

    invoke-virtual {v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setCustomStyleData(I[B[B)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->t:Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->C:Ljava/util/HashMap;

    .line 692
    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    return-void
.end method

.method private h()V
    .locals 3

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/l;->s:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->n:[B

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    .line 707
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "map_custom"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "icons-for-custom_5_18_1616413149.data"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssets(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/l;->n:[B

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->s:Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 712
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v0

    iget v1, p0, Lcom/amap/api/col/3sl/l;->i:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/l;->n:[B

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setCustomStyleTexture(I[B)V

    :cond_1
    return-void
.end method

.method private i()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1151
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleId(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1152
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleDataPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1153
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1154
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleTexturePath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1155
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleTextureData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1156
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleExtraData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1157
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleExtraPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    :cond_0
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 7

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/l;->r:Z

    if-eqz v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 238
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

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v1, :cond_5

    .line 249
    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 251
    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v1

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->isLogoEnable()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 252
    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/l;->t:Z

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 255
    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v1

    invoke-interface {v1, v3}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->setLogoEnable(Z)V

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 258
    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v1

    invoke-interface {v1, v2}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->setLogoEnable(Z)V

    goto :goto_0

    :cond_4
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/l;->t:Z

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 265
    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v1

    invoke-interface {v1, v2}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->setLogoEnable(Z)V

    :cond_5
    :goto_0
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/l;->d:Z

    if-eqz v1, :cond_a

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 274
    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 275
    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v1

    iget v4, p0, Lcom/amap/api/col/3sl/l;->i:I

    invoke-virtual {v1, v4, v3, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setNativeMapModeAndStyle(III)Z

    .line 277
    invoke-virtual {v0, v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomStyleEnable(Z)V

    iput-boolean v3, p0, Lcom/amap/api/col/3sl/l;->d:Z

    goto :goto_1

    :cond_6
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 280
    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v1

    iget v2, p0, Lcom/amap/api/col/3sl/l;->i:I

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapStyleMode()I

    move-result v4

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapStyleTime()I

    move-result v5

    invoke-virtual {v1, v2, v4, v5}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setNativeMapModeAndStyle(III)Z

    iput-boolean v3, p0, Lcom/amap/api/col/3sl/l;->t:Z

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
    invoke-direct {p0}, Lcom/amap/api/col/3sl/l;->g()V

    .line 296
    :cond_7
    invoke-direct {p0}, Lcom/amap/api/col/3sl/l;->h()V

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/l;->u:Z

    if-eqz v1, :cond_8

    .line 299
    invoke-direct {p0}, Lcom/amap/api/col/3sl/l;->f()V

    .line 302
    :cond_8
    invoke-virtual {v0, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomStyleEnable(Z)V

    :cond_9
    iput-boolean v3, p0, Lcom/amap/api/col/3sl/l;->d:Z

    .line 306
    monitor-exit p0

    return-void

    :cond_a
    :goto_1
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/l;->f:Z

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 311
    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTexturePath()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 313
    invoke-virtual {v4}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v4

    if-nez v4, :cond_b

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_b

    .line 314
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContents(Ljava/lang/String;)[B

    move-result-object v1

    iget-object v4, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 315
    invoke-virtual {v4, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleTextureData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    :cond_b
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 319
    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v1

    if-eqz v1, :cond_d

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/l;->A:Z

    .line 325
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v1

    if-eqz v1, :cond_c

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/l;->s:Z

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 328
    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v1

    iget v4, p0, Lcom/amap/api/col/3sl/l;->i:I

    iget-object v5, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v5}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setCustomStyleTexture(I[B)V

    .line 331
    invoke-virtual {v0, v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setUseProFunction(Z)V

    goto :goto_2

    .line 334
    :cond_c
    invoke-direct {p0}, Lcom/amap/api/col/3sl/l;->h()V

    goto :goto_2

    .line 338
    :cond_d
    invoke-direct {p0}, Lcom/amap/api/col/3sl/l;->h()V

    iput-boolean v3, p0, Lcom/amap/api/col/3sl/l;->A:Z

    :goto_2
    iput-boolean v3, p0, Lcom/amap/api/col/3sl/l;->f:Z

    :cond_e
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/l;->e:Z

    if-eqz v1, :cond_16

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 350
    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleDataPath()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 351
    invoke-virtual {v4}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleData()[B

    move-result-object v4

    if-nez v4, :cond_f

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_f

    .line 352
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContents(Ljava/lang/String;)[B

    move-result-object v1

    iget-object v4, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 353
    invoke-virtual {v4, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    :cond_f
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 356
    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleData()[B

    move-result-object v1

    if-nez v1, :cond_11

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->x:[B

    if-eqz v1, :cond_10

    goto :goto_3

    :cond_10
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/l;->t:Z

    if-eqz v1, :cond_15

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/l;->d:Z

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 388
    invoke-virtual {v1, v3}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setEnable(Z)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    goto :goto_5

    :cond_11
    :goto_3
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->o:[B

    if-nez v1, :cond_12

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    .line 358
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "map_custom"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v5, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "style-for-custom_0_18_1641525834.data"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssets(Landroid/content/Context;Ljava/lang/String;)[B

    move-result-object v1

    invoke-static {v1}, Lcom/amap/api/col/3sl/l;->c([B)[B

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->o:[B

    :cond_12
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->x:[B

    if-eqz v1, :cond_13

    goto :goto_4

    :cond_13
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 362
    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleData()[B

    move-result-object v1

    .line 364
    :goto_4
    invoke-direct {p0, v1}, Lcom/amap/api/col/3sl/l;->b([B)Z

    move-result v4

    if-nez v4, :cond_14

    .line 366
    invoke-static {}, Lcom/amap/api/col/3sl/de;->a()V

    goto :goto_5

    :cond_14
    iget-object v4, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 371
    invoke-interface {v4}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;

    move-result-object v4

    iget v5, p0, Lcom/amap/api/col/3sl/l;->i:I

    iget-object v6, p0, Lcom/amap/api/col/3sl/l;->o:[B

    invoke-virtual {v4, v5, v1, v6}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setCustomStyleData(I[B[B)V

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/l;->t:Z

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v1, :cond_15

    .line 378
    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->resetRenderTime()V

    :cond_15
    :goto_5
    iput-boolean v3, p0, Lcom/amap/api/col/3sl/l;->e:Z

    :cond_16
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/l;->g:Z

    if-eqz v1, :cond_1b

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 399
    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraPath()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 400
    invoke-virtual {v4}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraData()[B

    move-result-object v4

    if-nez v4, :cond_17

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_17

    .line 401
    invoke-static {v1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContents(Ljava/lang/String;)[B

    move-result-object v1

    iget-object v4, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 402
    invoke-virtual {v4, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleExtraData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    :cond_17
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 405
    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraData()[B

    move-result-object v1

    if-nez v1, :cond_18

    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->y:[B

    if-eqz v1, :cond_1a

    :cond_18
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->y:[B

    if-eqz v1, :cond_19

    goto :goto_6

    :cond_19
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 407
    invoke-virtual {v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraData()[B

    move-result-object v1

    :goto_6
    if-eqz v1, :cond_1a

    .line 409
    invoke-direct {p0, v1}, Lcom/amap/api/col/3sl/l;->a([B)V

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/l;->u:Z

    :cond_1a
    iput-boolean v3, p0, Lcom/amap/api/col/3sl/l;->g:Z

    :cond_1b
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/l;->h:Z

    if-eqz v1, :cond_1c

    .line 418
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/l;->a(Lcom/autonavi/base/amap/mapcore/MapConfig;)V

    iput-boolean v3, p0, Lcom/amap/api/col/3sl/l;->h:Z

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
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 425
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final a(Lcom/amap/api/col/3sl/l$a;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/l;->F:Lcom/amap/api/col/3sl/l$a;

    return-void
.end method

.method public final a(Lcom/amap/api/maps/model/CustomMapStyleOptions;)V
    .locals 7

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 730
    :cond_1
    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/l;->q:Z

    const/4 v1, 0x1

    if-nez v0, :cond_2

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->q:Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 733
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_2

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->d:Z

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 741
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v2

    if-eq v0, v2, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 742
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setEnable(Z)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->d:Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    .line 744
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v2

    invoke-static {v0, v2}, Lcom/amap/api/col/3sl/dv;->b(Landroid/content/Context;Z)V

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 747
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 752
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 753
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleId(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 754
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v0

    .line 755
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    iget-object v3, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v3, :cond_7

    .line 756
    invoke-interface {v3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v3

    if-eqz v3, :cond_7

    iget-object v3, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 757
    invoke-interface {v3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v3

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, p0, Lcom/amap/api/col/3sl/l;->v:Lcom/amap/api/col/3sl/ct;

    if-nez v3, :cond_5

    iget-boolean v3, p0, Lcom/amap/api/col/3sl/l;->B:Z

    if-eqz v3, :cond_4

    .line 762
    new-instance v3, Lcom/amap/api/col/3sl/ct;

    iget-object v4, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    const-string v5, "abroad_sdk_json_sdk_1000_zip"

    const/4 v6, 0x2

    invoke-direct {v3, v4, p0, v6, v5}, Lcom/amap/api/col/3sl/ct;-><init>(Landroid/content/Context;Lcom/amap/api/col/3sl/ct$a;ILjava/lang/String;)V

    iput-object v3, p0, Lcom/amap/api/col/3sl/l;->v:Lcom/amap/api/col/3sl/ct;

    goto :goto_0

    .line 764
    :cond_4
    new-instance v3, Lcom/amap/api/col/3sl/ct;

    iget-object v4, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    const-string v5, "sdk_1000"

    invoke-direct {v3, v4, p0, v1, v5}, Lcom/amap/api/col/3sl/ct;-><init>(Landroid/content/Context;Lcom/amap/api/col/3sl/ct$a;ILjava/lang/String;)V

    iput-object v3, p0, Lcom/amap/api/col/3sl/l;->v:Lcom/amap/api/col/3sl/ct;

    :cond_5
    :goto_0
    iget-object v3, p0, Lcom/amap/api/col/3sl/l;->v:Lcom/amap/api/col/3sl/ct;

    .line 770
    invoke-virtual {v3, v0}, Lcom/amap/api/col/3sl/ct;->a(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/l;->v:Lcom/amap/api/col/3sl/ct;

    .line 771
    invoke-virtual {v3}, Lcom/amap/api/col/3sl/ct;->b()V

    iget-object v3, p0, Lcom/amap/api/col/3sl/l;->w:Lcom/amap/api/col/3sl/ct;

    if-nez v3, :cond_6

    .line 777
    new-instance v3, Lcom/amap/api/col/3sl/ct;

    iget-object v4, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    const/4 v5, 0x0

    invoke-direct {v3, v4, p0, v2, v5}, Lcom/amap/api/col/3sl/ct;-><init>(Landroid/content/Context;Lcom/amap/api/col/3sl/ct$a;ILjava/lang/String;)V

    iput-object v3, p0, Lcom/amap/api/col/3sl/l;->w:Lcom/amap/api/col/3sl/ct;

    :cond_6
    iget-object v2, p0, Lcom/amap/api/col/3sl/l;->w:Lcom/amap/api/col/3sl/ct;

    .line 779
    invoke-virtual {v2, v0}, Lcom/amap/api/col/3sl/ct;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->w:Lcom/amap/api/col/3sl/ct;

    .line 780
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ct;->b()V

    :cond_7
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 791
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleDataPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleDataPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 792
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleDataPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleDataPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->e:Z

    :cond_8
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 798
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleData()[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleData()[B

    move-result-object v2

    if-eq v0, v2, :cond_9

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 799
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleData()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->e:Z

    :cond_9
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 805
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTexturePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTexturePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 806
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTexturePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleTexturePath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->f:Z

    :cond_a
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 811
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v2

    if-eq v0, v2, :cond_b

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 812
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleTextureData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->f:Z

    :cond_b
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 818
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 819
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleExtraPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->g:Z

    :cond_c
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 824
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraData()[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraData()[B

    move-result-object v2

    if-eq v0, v2, :cond_d

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 825
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleExtraData()[B

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleExtraData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->g:Z

    :cond_d
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 830
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResDataPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResDataPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 831
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResDataPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleResDataPath(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->h:Z

    :cond_e
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 836
    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object v2

    if-eq v0, v2, :cond_f

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 837
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleResData([B)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->h:Z

    :cond_f
    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    .line 842
    invoke-static {p1, v1}, Lcom/amap/api/col/3sl/dv;->a(Landroid/content/Context;Z)V

    goto :goto_1

    .line 845
    :cond_10
    invoke-direct {p0}, Lcom/amap/api/col/3sl/l;->i()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    .line 847
    invoke-static {p1, v2}, Lcom/amap/api/col/3sl/dv;->a(Landroid/content/Context;Z)V

    .line 849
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

    .line 951
    invoke-virtual {p0, p1, p2}, Lcom/amap/api/col/3sl/l;->b([BI)V

    return-void
.end method

.method public final a(Ljava/lang/String;)[B
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 1079
    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v1

    if-nez v1, :cond_1

    return-object v0

    .line 1084
    :cond_1
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1085
    invoke-static {p1}, Lcom/amap/api/col/3sl/l;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->j:Landroid/content/Context;

    const-string v1, "map_assets"

    .line 1086
    invoke-static {v0, v1, p1}, Lcom/autonavi/base/amap/mapcore/FileUtil;->readFileContentsFromAssetsByPreName(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object p1

    return-object p1

    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/3sl/l;->C:Ljava/util/HashMap;

    .line 1089
    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    .line 1090
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1091
    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->C:Ljava/util/HashMap;

    .line 1092
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1

    :cond_4
    return-object v0
.end method

.method public final b()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-nez v0, :cond_0

    return-void

    .line 860
    :cond_0
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_1

    .line 862
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 863
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    const/4 v1, 0x0

    .line 867
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setStyleId(Ljava/lang/String;)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->x:[B

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->y:[B

    iput-object v1, p0, Lcom/amap/api/col/3sl/l;->z:[B

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->f:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->e:Z

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/l;->u:Z

    if-eqz v1, :cond_2

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->g:Z

    :cond_2
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->d:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->h:Z

    .line 882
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
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-eqz v0, :cond_4

    .line 958
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->b:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_3

    .line 960
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 961
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x1

    .line 964
    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setUseProFunction(Z)V

    if-ne p2, v1, :cond_0

    iput-object p1, p0, Lcom/amap/api/col/3sl/l;->x:[B

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->e:Z

    goto :goto_0

    :cond_0
    if-nez p2, :cond_1

    iput-object p1, p0, Lcom/amap/api/col/3sl/l;->y:[B

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->g:Z

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p2, v0, :cond_3

    .line 977
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_sdk_1000.data"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 978
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "_abroad_sdk.json"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 981
    filled-new-array {p2, v0}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2}, Lcom/autonavi/base/amap/mapcore/FileUtil;->uncompressToByteWithKeys([B[Ljava/lang/String;)Ljava/util/Map;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 984
    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [B

    if-eqz p2, :cond_2

    iput-object p2, p0, Lcom/amap/api/col/3sl/l;->x:[B

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/l;->e:Z

    .line 990
    :cond_2
    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3sl/l;->F:Lcom/amap/api/col/3sl/l$a;

    if-eqz p1, :cond_3

    .line 992
    invoke-interface {p1}, Lcom/amap/api/col/3sl/l$a;->a()V

    .line 1000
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

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-nez v0, :cond_0

    .line 1124
    new-instance v0, Lcom/amap/api/maps/model/CustomMapStyleOptions;

    invoke-direct {v0}, Lcom/amap/api/maps/model/CustomMapStyleOptions;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    :cond_0
    return-void
.end method

.method public final d()Z
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final e()V
    .locals 2

    .line 1136
    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/l;->c:Lcom/amap/api/maps/model/CustomMapStyleOptions;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1138
    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->setEnable(Z)Lcom/amap/api/maps/model/CustomMapStyleOptions;

    .line 1139
    invoke-direct {p0}, Lcom/amap/api/col/3sl/l;->i()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/l;->d:Z

    .line 1142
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

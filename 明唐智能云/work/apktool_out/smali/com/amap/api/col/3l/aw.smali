.class public final Lcom/amap/api/col/3l/aw;
.super Ljava/lang/Object;
.source "AMapReflectionLocationSource.java"

# interfaces
.implements Lcom/amap/api/maps/LocationSource;


# instance fields
.field private A:Ljava/lang/reflect/Method;

.field private B:Ljava/lang/reflect/Method;

.field private C:Ljava/lang/reflect/Method;

.field private D:Ljava/lang/reflect/Method;

.field private E:Ljava/lang/reflect/Method;

.field private F:Ljava/lang/reflect/Method;

.field private G:Ljava/lang/reflect/Method;

.field private H:Ljava/lang/reflect/Method;

.field private I:Ljava/lang/reflect/Method;

.field private J:Z

.field private K:J

.field private L:Ljava/lang/reflect/InvocationHandler;

.field private a:Landroid/content/Context;

.field private b:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

.field private c:Ljava/lang/Object;

.field private d:Ljava/lang/Object;

.field private e:Ljava/lang/Object;

.field private f:Ljava/lang/reflect/Method;

.field private g:Ljava/lang/reflect/Method;

.field private h:Ljava/lang/reflect/Method;

.field private i:Ljava/lang/reflect/Method;

.field private j:Ljava/lang/reflect/Method;

.field private k:Ljava/lang/reflect/Method;

.field private l:Ljava/lang/reflect/Method;

.field private m:Ljava/lang/reflect/Method;

.field private n:Ljava/lang/reflect/Method;

.field private o:Ljava/lang/reflect/Method;

.field private p:Ljava/lang/reflect/Method;

.field private q:Ljava/lang/reflect/Method;

.field private r:Ljava/lang/reflect/Method;

.field private s:Ljava/lang/reflect/Method;

.field private t:Ljava/lang/reflect/Method;

.field private u:Ljava/lang/reflect/Method;

.field private v:Ljava/lang/reflect/Method;

.field private w:Ljava/lang/reflect/Method;

.field private x:Ljava/lang/reflect/Method;

.field private y:Ljava/lang/reflect/Method;

.field private z:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 187
    iput-boolean v0, p0, Lcom/amap/api/col/3l/aw;->J:Z

    const-wide/16 v0, 0x7d0

    .line 190
    iput-wide v0, p0, Lcom/amap/api/col/3l/aw;->K:J

    .line 192
    new-instance v0, Lcom/amap/api/col/3l/aw$1;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3l/aw$1;-><init>(Lcom/amap/api/col/3l/aw;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/aw;->L:Ljava/lang/reflect/InvocationHandler;

    .line 313
    iput-object p1, p0, Lcom/amap/api/col/3l/aw;->a:Landroid/content/Context;

    .line 315
    invoke-direct {p0}, Lcom/amap/api/col/3l/aw;->a()V

    .line 316
    invoke-direct {p0}, Lcom/amap/api/col/3l/aw;->b()V

    .line 317
    invoke-direct {p0}, Lcom/amap/api/col/3l/aw;->c()V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/aw;)Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->b:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    return-object p0
.end method

.method private a()V
    .locals 6

    const-string v0, "com.amap.api.location.AMapLocationClient"

    :try_start_0
    const-string v1, "setLocationListener"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-string v4, "com.amap.api.location.AMapLocationListener"

    .line 450
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/4 v5, 0x0

    aput-object v4, v3, v5

    .line 449
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->f:Ljava/lang/reflect/Method;

    const-string v1, "setLocationOption"

    new-array v2, v2, [Ljava/lang/Class;

    const-string v3, "com.amap.api.location.AMapLocationClientOption"

    .line 452
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    aput-object v3, v2, v5

    .line 451
    invoke-static {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->g:Ljava/lang/reflect/Method;

    const-string v1, "startLocation"

    new-array v2, v5, [Ljava/lang/Class;

    .line 453
    invoke-static {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->h:Ljava/lang/reflect/Method;

    const-string v1, "stopLocation"

    new-array v2, v5, [Ljava/lang/Class;

    .line 454
    invoke-static {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->i:Ljava/lang/reflect/Method;

    const-string v1, "onDestroy"

    new-array v2, v5, [Ljava/lang/Class;

    .line 455
    invoke-static {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/aw;->j:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 457
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method private a(Z)V
    .locals 7

    .line 420
    iget-object v0, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    if-eqz v0, :cond_1

    .line 422
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/aw;->j:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "com.amap.api.location.AMapLocationClient"

    const/4 v1, 0x1

    new-array v3, v1, [Ljava/lang/Class;

    .line 424
    const-class v4, Landroid/content/Context;

    aput-object v4, v3, v2

    new-array v4, v1, [Ljava/lang/Object;

    iget-object v5, p0, Lcom/amap/api/col/3l/aw;->a:Landroid/content/Context;

    aput-object v5, v4, v2

    invoke-static {v0, v3, v4}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->newInstance(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    .line 426
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    new-array v3, v1, [Ljava/lang/Class;

    const-string v4, "com.amap.api.location.AMapLocationListener"

    .line 427
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    aput-object v4, v3, v2

    iget-object v4, p0, Lcom/amap/api/col/3l/aw;->L:Ljava/lang/reflect/InvocationHandler;

    .line 426
    invoke-static {v0, v3, v4}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/aw;->e:Ljava/lang/Object;

    .line 428
    iget-object v3, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    iget-object v4, p0, Lcom/amap/api/col/3l/aw;->f:Ljava/lang/reflect/Method;

    new-array v5, v1, [Ljava/lang/Object;

    aput-object v0, v5, v2

    invoke-static {v3, v4, v5}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 430
    iget-object v0, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    iget-object v3, p0, Lcom/amap/api/col/3l/aw;->l:Ljava/lang/reflect/Method;

    new-array v4, v1, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-static {v0, v3, v4}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 433
    iget-object v0, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    iget-object v3, p0, Lcom/amap/api/col/3l/aw;->n:Ljava/lang/reflect/Method;

    new-array v4, v1, [Ljava/lang/Object;

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v5, v4, v2

    invoke-static {v0, v3, v4}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    if-nez p1, :cond_0

    .line 436
    iget-object v0, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    iget-object v3, p0, Lcom/amap/api/col/3l/aw;->k:Ljava/lang/reflect/Method;

    new-array v4, v1, [Ljava/lang/Object;

    iget-wide v5, p0, Lcom/amap/api/col/3l/aw;->K:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-static {v0, v3, v4}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 438
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    iget-object v3, p0, Lcom/amap/api/col/3l/aw;->g:Ljava/lang/reflect/Method;

    new-array v1, v1, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    aput-object v4, v1, v2

    invoke-static {v0, v3, v1}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 439
    iget-object v0, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    iget-object v1, p0, Lcom/amap/api/col/3l/aw;->h:Ljava/lang/reflect/Method;

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 441
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 444
    :cond_1
    :goto_0
    iput-boolean p1, p0, Lcom/amap/api/col/3l/aw;->J:Z

    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->p:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method private b()V
    .locals 6

    const-string v0, "com.amap.api.location.AMapLocationClientOption"

    :try_start_0
    const-string v1, "setInterval"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    .line 463
    sget-object v4, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->k:Ljava/lang/reflect/Method;

    const-string v1, "setOnceLocation"

    new-array v3, v2, [Ljava/lang/Class;

    .line 465
    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v4, v3, v5

    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->l:Ljava/lang/reflect/Method;

    const-string v1, "setLocationMode"

    new-array v3, v2, [Ljava/lang/Class;

    const-string v4, "com.amap.api.location.AMapLocationClientOption$AMapLocationMode"

    .line 468
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    aput-object v4, v3, v5

    .line 467
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->m:Ljava/lang/reflect/Method;

    const-string v1, "setNeedAddress"

    new-array v2, v2, [Ljava/lang/Class;

    .line 469
    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    aput-object v3, v2, v5

    invoke-static {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->n:Ljava/lang/reflect/Method;

    const-string v1, "getInterval"

    new-array v2, v5, [Ljava/lang/Class;

    .line 471
    invoke-static {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/aw;->o:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 474
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method static synthetic c(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->q:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method private c()V
    .locals 4

    const-string v0, "com.amap.api.location.AMapLocation"

    :try_start_0
    const-string v1, "getErrorCode"

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Class;

    .line 480
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->p:Ljava/lang/reflect/Method;

    const-string v1, "getErrorInfo"

    new-array v3, v2, [Ljava/lang/Class;

    .line 481
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->q:Ljava/lang/reflect/Method;

    const-string v1, "getLocationType"

    new-array v3, v2, [Ljava/lang/Class;

    .line 482
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->r:Ljava/lang/reflect/Method;

    const-string v1, "getAccuracy"

    new-array v3, v2, [Ljava/lang/Class;

    .line 483
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->s:Ljava/lang/reflect/Method;

    const-string v1, "getAdCode"

    new-array v3, v2, [Ljava/lang/Class;

    .line 484
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->t:Ljava/lang/reflect/Method;

    const-string v1, "getAddress"

    new-array v3, v2, [Ljava/lang/Class;

    .line 485
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->u:Ljava/lang/reflect/Method;

    const-string v1, "getAoiName"

    new-array v3, v2, [Ljava/lang/Class;

    .line 486
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->v:Ljava/lang/reflect/Method;

    const-string v1, "getCity"

    new-array v3, v2, [Ljava/lang/Class;

    .line 487
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->w:Ljava/lang/reflect/Method;

    const-string v1, "getCityCode"

    new-array v3, v2, [Ljava/lang/Class;

    .line 488
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->x:Ljava/lang/reflect/Method;

    const-string v1, "getCountry"

    new-array v3, v2, [Ljava/lang/Class;

    .line 489
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->y:Ljava/lang/reflect/Method;

    const-string v1, "getDistrict"

    new-array v3, v2, [Ljava/lang/Class;

    .line 490
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->z:Ljava/lang/reflect/Method;

    const-string v1, "getStreet"

    new-array v3, v2, [Ljava/lang/Class;

    .line 491
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->A:Ljava/lang/reflect/Method;

    const-string v1, "getStreetNum"

    new-array v3, v2, [Ljava/lang/Class;

    .line 492
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->B:Ljava/lang/reflect/Method;

    const-string v1, "getPoiName"

    new-array v3, v2, [Ljava/lang/Class;

    .line 493
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->C:Ljava/lang/reflect/Method;

    const-string v1, "getProvince"

    new-array v3, v2, [Ljava/lang/Class;

    .line 494
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->D:Ljava/lang/reflect/Method;

    const-string v1, "getSpeed"

    new-array v3, v2, [Ljava/lang/Class;

    .line 495
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->E:Ljava/lang/reflect/Method;

    const-string v1, "getFloor"

    new-array v3, v2, [Ljava/lang/Class;

    .line 496
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->F:Ljava/lang/reflect/Method;

    const-string v1, "getBearing"

    new-array v3, v2, [Ljava/lang/Class;

    .line 497
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->G:Ljava/lang/reflect/Method;

    const-string v1, "getBuildingId"

    new-array v3, v2, [Ljava/lang/Class;

    .line 498
    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/aw;->H:Ljava/lang/reflect/Method;

    const-string v1, "getAltitude"

    new-array v2, v2, [Ljava/lang/Class;

    .line 499
    invoke-static {v0, v1, v2}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getMethod(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/aw;->I:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 501
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method static synthetic d(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->r:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic e(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->s:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic f(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->t:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic g(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->u:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic h(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->v:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic i(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->w:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic j(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->x:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic k(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->y:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic l(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->z:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic m(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->A:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic n(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->B:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic o(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->C:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic p(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->D:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic q(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->E:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic r(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->F:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic s(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->G:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic t(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->H:Ljava/lang/reflect/Method;

    return-object p0
.end method

.method static synthetic u(Lcom/amap/api/col/3l/aw;)Ljava/lang/reflect/Method;
    .locals 0

    .line 22
    iget-object p0, p0, Lcom/amap/api/col/3l/aw;->I:Ljava/lang/reflect/Method;

    return-object p0
.end method


# virtual methods
.method public final a(I)V
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 409
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/aw;->a(Z)V

    return-void

    .line 407
    :cond_1
    :goto_0
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/aw;->a(Z)V

    return-void
.end method

.method public final a(J)V
    .locals 6

    .line 386
    iget-object v0, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 387
    iget-object v1, p0, Lcom/amap/api/col/3l/aw;->o:Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Object;

    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 388
    instance-of v1, v0, Ljava/lang/Long;

    if-eqz v1, :cond_0

    .line 389
    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v3, v0, p1

    if-eqz v3, :cond_0

    .line 391
    iget-object v0, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    iget-object v1, p0, Lcom/amap/api/col/3l/aw;->k:Ljava/lang/reflect/Method;

    const/4 v3, 0x1

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v2

    invoke-static {v0, v1, v4}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 392
    iget-object v0, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    iget-object v1, p0, Lcom/amap/api/col/3l/aw;->g:Ljava/lang/reflect/Method;

    new-array v3, v3, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    aput-object v4, v3, v2

    invoke-static {v0, v1, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 397
    :cond_0
    iput-wide p1, p0, Lcom/amap/api/col/3l/aw;->K:J

    return-void
.end method

.method public final activate(Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;)V
    .locals 7

    .line 322
    iput-object p1, p0, Lcom/amap/api/col/3l/aw;->b:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    .line 325
    iget-object p1, p0, Lcom/amap/api/col/3l/aw;->a:Landroid/content/Context;

    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/fs;

    move-result-object p1

    .line 326
    iget-object p1, p1, Lcom/amap/api/col/3l/fs;->a:Lcom/amap/api/col/3l/fr$c;

    sget-object v0, Lcom/amap/api/col/3l/fr$c;->a:Lcom/amap/api/col/3l/fr$c;

    if-eq p1, v0, :cond_0

    return-void

    .line 330
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    if-eqz p1, :cond_1

    return-void

    :cond_1
    :try_start_0
    const-string p1, "com.amap.api.location.AMapLocationClient"

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Class;

    .line 335
    const-class v2, Landroid/content/Context;

    const/4 v3, 0x0

    aput-object v2, v1, v3

    new-array v2, v0, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/amap/api/col/3l/aw;->a:Landroid/content/Context;

    aput-object v4, v2, v3

    invoke-static {p1, v1, v2}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->newInstance(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    if-nez p1, :cond_2

    return-void

    :cond_2
    const-string p1, "com.amap.api.location.AMapLocationClientOption"

    const/4 v1, 0x0

    .line 340
    invoke-static {p1, v1, v1}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->newInstance(Ljava/lang/String;[Ljava/lang/Class;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    .line 343
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    new-array v2, v0, [Ljava/lang/Class;

    const-string v4, "com.amap.api.location.AMapLocationListener"

    .line 344
    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    aput-object v4, v2, v3

    iget-object v4, p0, Lcom/amap/api/col/3l/aw;->L:Ljava/lang/reflect/InvocationHandler;

    .line 343
    invoke-static {p1, v2, v4}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/aw;->e:Ljava/lang/Object;

    .line 345
    iget-object v2, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    iget-object v4, p0, Lcom/amap/api/col/3l/aw;->f:Ljava/lang/reflect/Method;

    new-array v5, v0, [Ljava/lang/Object;

    aput-object p1, v5, v3

    invoke-static {v2, v4, v5}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 347
    iget-object p1, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    iget-object v2, p0, Lcom/amap/api/col/3l/aw;->k:Ljava/lang/reflect/Method;

    new-array v4, v0, [Ljava/lang/Object;

    iget-wide v5, p0, Lcom/amap/api/col/3l/aw;->K:J

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {p1, v2, v4}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    iget-object p1, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    iget-object v2, p0, Lcom/amap/api/col/3l/aw;->l:Ljava/lang/reflect/Method;

    new-array v4, v0, [Ljava/lang/Object;

    iget-boolean v5, p0, Lcom/amap/api/col/3l/aw;->J:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    aput-object v5, v4, v3

    invoke-static {p1, v2, v4}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "com.amap.api.location.AMapLocationClientOption$AMapLocationMode"

    const-string v2, "Hight_Accuracy"

    .line 351
    invoke-static {p1, v1, v2}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->getField(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    .line 352
    iget-object v1, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    iget-object v2, p0, Lcom/amap/api/col/3l/aw;->m:Ljava/lang/reflect/Method;

    new-array v4, v0, [Ljava/lang/Object;

    aput-object p1, v4, v3

    invoke-static {v1, v2, v4}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 355
    iget-object p1, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    iget-object v1, p0, Lcom/amap/api/col/3l/aw;->n:Ljava/lang/reflect/Method;

    new-array v2, v0, [Ljava/lang/Object;

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v4, v2, v3

    invoke-static {p1, v1, v2}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 358
    iget-object p1, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    iget-object v1, p0, Lcom/amap/api/col/3l/aw;->g:Ljava/lang/reflect/Method;

    new-array v0, v0, [Ljava/lang/Object;

    iget-object v2, p0, Lcom/amap/api/col/3l/aw;->d:Ljava/lang/Object;

    aput-object v2, v0, v3

    invoke-static {p1, v1, v0}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 365
    iget-object p1, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    iget-object v0, p0, Lcom/amap/api/col/3l/aw;->h:Ljava/lang/reflect/Method;

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {p1, v0, v1}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 367
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public final deactivate()V
    .locals 5

    const/4 v0, 0x0

    .line 373
    iput-object v0, p0, Lcom/amap/api/col/3l/aw;->b:Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;

    .line 374
    iget-object v1, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    if-eqz v1, :cond_0

    .line 375
    iget-object v2, p0, Lcom/amap/api/col/3l/aw;->i:Ljava/lang/reflect/Method;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v4}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    iget-object v1, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    iget-object v2, p0, Lcom/amap/api/col/3l/aw;->j:Ljava/lang/reflect/Method;

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1, v2, v3}, Lcom/autonavi/base/ae/gmap/glyph/ReflectUtil;->invokeMethod(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 378
    :cond_0
    iput-object v0, p0, Lcom/amap/api/col/3l/aw;->c:Ljava/lang/Object;

    return-void
.end method

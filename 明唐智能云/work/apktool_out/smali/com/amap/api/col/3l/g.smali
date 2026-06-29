.class public final Lcom/amap/api/col/3l/g;
.super Ljava/lang/Object;
.source "CoarseLocation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/g$a;
    }
.end annotation


# static fields
.field public static volatile a:Lcom/amap/api/location/AMapLocation; = null

.field private static b:Ljava/lang/String; = "CoarseLocation"

.field private static q:J = 0x0L

.field private static r:Z = false

.field private static s:Z = false

.field private static t:Z = false

.field private static u:Z = false


# instance fields
.field private c:J

.field private d:Z

.field private e:I

.field private f:Lcom/autonavi/aps/amapapi/filters/a;

.field private g:I

.field private h:I

.field private i:I

.field private j:Landroid/os/Handler;

.field private k:Landroid/content/Context;

.field private l:J

.field private m:I

.field private n:Landroid/location/LocationManager;

.field private o:Lcom/amap/api/location/AMapLocationClientOption;

.field private p:Ljava/lang/Object;

.field private v:Z

.field private w:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

.field private x:Landroid/location/LocationListener;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 5

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    .line 44
    iput-wide v0, p0, Lcom/amap/api/col/3l/g;->c:J

    const/4 v2, 0x0

    .line 49
    iput-boolean v2, p0, Lcom/amap/api/col/3l/g;->d:Z

    .line 54
    iput v2, p0, Lcom/amap/api/col/3l/g;->e:I

    const/4 v3, 0x0

    .line 64
    iput-object v3, p0, Lcom/amap/api/col/3l/g;->f:Lcom/autonavi/aps/amapapi/filters/a;

    const/16 v4, 0xf0

    .line 69
    iput v4, p0, Lcom/amap/api/col/3l/g;->g:I

    const/16 v4, 0x50

    .line 74
    iput v4, p0, Lcom/amap/api/col/3l/g;->h:I

    .line 79
    iput v2, p0, Lcom/amap/api/col/3l/g;->i:I

    .line 82
    iput-wide v0, p0, Lcom/amap/api/col/3l/g;->l:J

    .line 83
    iput v2, p0, Lcom/amap/api/col/3l/g;->m:I

    .line 86
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/g;->p:Ljava/lang/Object;

    const/4 v0, 0x1

    .line 92
    iput-boolean v0, p0, Lcom/amap/api/col/3l/g;->v:Z

    .line 93
    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->DEFAULT:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iput-object v0, p0, Lcom/amap/api/col/3l/g;->w:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    .line 95
    iput-object v3, p0, Lcom/amap/api/col/3l/g;->x:Landroid/location/LocationListener;

    .line 98
    iput-object p1, p0, Lcom/amap/api/col/3l/g;->k:Landroid/content/Context;

    .line 99
    iput-object p2, p0, Lcom/amap/api/col/3l/g;->j:Landroid/os/Handler;

    :try_start_0
    const-string p2, "location"

    .line 101
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    iput-object p1, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 103
    sget-object p2, Lcom/amap/api/col/3l/g;->b:Ljava/lang/String;

    const-string v0, "<init>"

    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    :goto_0
    new-instance p1, Lcom/autonavi/aps/amapapi/filters/a;

    invoke-direct {p1}, Lcom/autonavi/aps/amapapi/filters/a;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/g;->f:Lcom/autonavi/aps/amapapi/filters/a;

    return-void
.end method

.method private static a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 2

    .line 188
    new-instance v0, Lcom/autonavi/aps/amapapi/model/a;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/model/a;-><init>(Ljava/lang/String;)V

    .line 189
    invoke-virtual {v0, p0}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    .line 190
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    return-object v0
.end method

.method private a(I)V
    .locals 0

    if-nez p1, :cond_0

    const/4 p1, 0x0

    .line 493
    :try_start_0
    iput p1, p0, Lcom/amap/api/col/3l/g;->i:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_0
    return-void
.end method

.method private a(ILjava/lang/String;J)V
    .locals 3

    .line 360
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->j:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 361
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 362
    new-instance v1, Lcom/amap/api/location/AMapLocation;

    const-string v2, ""

    invoke-direct {v1, v2}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x14

    .line 363
    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    .line 364
    invoke-virtual {v1, p2}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    const/16 p2, 0xb

    .line 365
    invoke-virtual {v1, p2}, Lcom/amap/api/location/AMapLocation;->setLocationType(I)V

    .line 366
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 367
    iput p1, v0, Landroid/os/Message;->what:I

    .line 368
    iget-object p1, p0, Lcom/amap/api/col/3l/g;->j:Landroid/os/Handler;

    invoke-virtual {p1, v0, p3, p4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private a(Landroid/location/Location;)V
    .locals 9

    .line 379
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->j:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/16 v1, 0x64

    .line 380
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 387
    :cond_1
    :try_start_0
    new-instance v0, Lcom/amap/api/location/AMapLocation;

    invoke-direct {v0, p1}, Lcom/amap/api/location/AMapLocation;-><init>(Landroid/location/Location;)V

    .line 388
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    const-string v1, "gps"

    .line 396
    invoke-virtual {p1}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "gps_coarse"

    .line 397
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setProvider(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const-string v1, "network_coarse"

    .line 399
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setProvider(Ljava/lang/String;)V

    :goto_0
    const/16 v1, 0xb

    .line 402
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setLocationType(I)V

    .line 403
    iget-boolean v1, p0, Lcom/amap/api/col/3l/g;->d:Z

    const/4 v2, 0x1

    if-nez v1, :cond_4

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 404
    iget-object v1, p0, Lcom/amap/api/col/3l/g;->k:Landroid/content/Context;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/amap/api/col/3l/g;->c:J

    sub-long/2addr v3, v5

    .line 405
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v5

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Lcom/autonavi/aps/amapapi/utils/b;->a(DD)Z

    move-result v5

    .line 404
    invoke-static {v1, v3, v4, v5}, Lcom/autonavi/aps/amapapi/utils/g;->b(Landroid/content/Context;JZ)V

    .line 406
    iput-boolean v2, p0, Lcom/amap/api/col/3l/g;->d:Z

    .line 409
    :cond_4
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 411
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/16 v4, 0x12

    const/4 v5, 0x0

    if-lt v3, v4, :cond_5

    :try_start_1
    const-string v3, "isFromMockProvider"

    new-array v4, v5, [Ljava/lang/Object;

    .line 413
    invoke-static {p1, v3, v4}, Lcom/autonavi/aps/amapapi/utils/e;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    const-string v1, "CoarseLocation | isFromMock="

    .line 414
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-object v1, v3

    .line 418
    :catchall_1
    :cond_5
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 419
    invoke-virtual {v0, v2}, Lcom/amap/api/location/AMapLocation;->setMock(Z)V

    const/4 v1, 0x4

    .line 420
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setTrustedLevel(I)V

    .line 421
    iget-object v1, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->isMockEnable()Z

    move-result v1

    if-nez v1, :cond_8

    .line 422
    iget p1, p0, Lcom/amap/api/col/3l/g;->m:I

    const/4 v1, 0x3

    if-le p1, v1, :cond_6

    const/16 p1, 0x868

    const/4 v1, 0x0

    .line 423
    invoke-static {v1, p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    const/16 p1, 0xf

    .line 424
    invoke-virtual {v0, p1}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    const-string p1, "CoarseLocation has been mocked!#2007"

    .line 425
    invoke-virtual {v0, p1}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    const-wide/16 v2, 0x0

    .line 426
    invoke-virtual {v0, v2, v3}, Lcom/amap/api/location/AMapLocation;->setLatitude(D)V

    .line 427
    invoke-virtual {v0, v2, v3}, Lcom/amap/api/location/AMapLocation;->setLongitude(D)V

    .line 428
    invoke-virtual {v0, v2, v3}, Lcom/amap/api/location/AMapLocation;->setAltitude(D)V

    const/4 p1, 0x0

    .line 429
    invoke-virtual {v0, p1}, Lcom/amap/api/location/AMapLocation;->setSpeed(F)V

    .line 430
    invoke-virtual {v0, p1}, Lcom/amap/api/location/AMapLocation;->setAccuracy(F)V

    .line 431
    invoke-virtual {v0, p1}, Lcom/amap/api/location/AMapLocation;->setBearing(F)V

    .line 432
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setExtras(Landroid/os/Bundle;)V

    .line 433
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/g;->c(Lcom/amap/api/location/AMapLocation;)V

    return-void

    .line 436
    :cond_6
    iget p1, p0, Lcom/amap/api/col/3l/g;->m:I

    add-int/2addr p1, v2

    iput p1, p0, Lcom/amap/api/col/3l/g;->m:I

    return-void

    .line 441
    :cond_7
    iput v5, p0, Lcom/amap/api/col/3l/g;->m:I

    .line 444
    :cond_8
    invoke-static {p1}, Lcom/amap/api/col/3l/g;->b(Landroid/location/Location;)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3l/g;->i:I

    .line 445
    invoke-virtual {v0, p1}, Lcom/amap/api/location/AMapLocation;->setSatellites(I)V

    .line 447
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/g;->e(Lcom/amap/api/location/AMapLocation;)V

    .line 449
    invoke-static {v0}, Lcom/amap/api/col/3l/g;->g(Lcom/amap/api/location/AMapLocation;)V

    .line 451
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/g;->f(Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;

    move-result-object p1

    .line 452
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/g;->a(Lcom/amap/api/location/AMapLocation;)V

    .line 453
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/g;->b(Lcom/amap/api/location/AMapLocation;)V

    .line 454
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->p:Ljava/lang/Object;

    monitor-enter v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 455
    :try_start_4
    sget-object v1, Lcom/amap/api/col/3l/g;->a:Lcom/amap/api/location/AMapLocation;

    invoke-direct {p0, p1, v1}, Lcom/amap/api/col/3l/g;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V

    .line 456
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 457
    :try_start_5
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/g;->c(Lcom/amap/api/location/AMapLocation;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    return-void

    :catchall_2
    move-exception p1

    .line 456
    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :try_start_7
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catchall_3
    move-exception p1

    const-string v0, "CoarseLocation"

    const-string v1, "onLocationChanged"

    .line 459
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/g;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/amap/api/col/3l/g;->g()V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/g;I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/g;->a(I)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/g;Landroid/location/Location;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/g;->a(Landroid/location/Location;)V

    return-void
.end method

.method private a(Lcom/amap/api/location/AMapLocation;)V
    .locals 0

    .line 562
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 565
    :cond_0
    iget p1, p0, Lcom/amap/api/col/3l/g;->e:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/amap/api/col/3l/g;->e:I

    return-void
.end method

.method private a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V
    .locals 2

    if-eqz p2, :cond_0

    .line 724
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 725
    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)F

    move-result v0

    .line 726
    iget v1, p0, Lcom/amap/api/col/3l/g;->g:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 727
    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;

    :cond_0
    return-void
.end method

.method private static a(Landroid/location/LocationManager;)Z
    .locals 1

    .line 324
    :try_start_0
    sget-boolean v0, Lcom/amap/api/col/3l/g;->r:Z

    if-eqz v0, :cond_0

    .line 325
    sget-boolean p0, Lcom/amap/api/col/3l/g;->s:Z

    return p0

    .line 327
    :cond_0
    invoke-virtual {p0}, Landroid/location/LocationManager;->getAllProviders()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 328
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const-string v0, "gps"

    .line 329
    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    sput-boolean p0, Lcom/amap/api/col/3l/g;->s:Z

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 331
    sput-boolean p0, Lcom/amap/api/col/3l/g;->s:Z

    :goto_0
    const/4 p0, 0x1

    .line 333
    sput-boolean p0, Lcom/amap/api/col/3l/g;->r:Z

    .line 334
    sget-boolean p0, Lcom/amap/api/col/3l/g;->s:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 336
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 338
    sget-boolean p0, Lcom/amap/api/col/3l/g;->s:Z

    return p0
.end method

.method private static b(Landroid/location/Location;)I
    .locals 1

    .line 464
    invoke-virtual {p0}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v0, "satellites"

    .line 467
    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private b(Lcom/amap/api/location/AMapLocation;)V
    .locals 7

    .line 574
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 577
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->j:Landroid/os/Handler;

    if-eqz v0, :cond_4

    .line 578
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    .line 580
    iget-object v2, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v2

    const-wide/16 v4, 0x1f40

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    iget-wide v2, p0, Lcom/amap/api/col/3l/g;->l:J

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v2

    sub-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-lez v4, :cond_4

    .line 582
    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 583
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v1

    const-string v3, "lat"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 584
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v1

    const-string v3, "lon"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 585
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v1

    const-string v2, "radius"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 586
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v1

    const-string v3, "time"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 587
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 588
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    const/16 v0, 0x66

    .line 589
    iput v0, v1, Landroid/os/Message;->what:I

    .line 590
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->p:Ljava/lang/Object;

    monitor-enter v0

    .line 592
    :try_start_0
    sget-object v2, Lcom/amap/api/col/3l/g;->a:Lcom/amap/api/location/AMapLocation;

    if-nez v2, :cond_2

    .line 594
    iget-object p1, p0, Lcom/amap/api/col/3l/g;->j:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    .line 596
    :cond_2
    sget-object v2, Lcom/amap/api/col/3l/g;->a:Lcom/amap/api/location/AMapLocation;

    invoke-static {p1, v2}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)F

    move-result p1

    .line 598
    iget v2, p0, Lcom/amap/api/col/3l/g;->h:I

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_3

    .line 599
    iget-object p1, p0, Lcom/amap/api/col/3l/g;->j:Landroid/os/Handler;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 602
    :cond_3
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_4
    return-void
.end method

.method private static b(Landroid/location/LocationManager;)Z
    .locals 1

    .line 344
    :try_start_0
    sget-boolean v0, Lcom/amap/api/col/3l/g;->t:Z

    if-eqz v0, :cond_0

    .line 345
    sget-boolean p0, Lcom/amap/api/col/3l/g;->u:Z

    return p0

    :cond_0
    const-string v0, "network"

    .line 347
    invoke-virtual {p0, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p0

    sput-boolean p0, Lcom/amap/api/col/3l/g;->u:Z

    const/4 v0, 0x1

    .line 348
    sput-boolean v0, Lcom/amap/api/col/3l/g;->t:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 351
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 353
    sget-boolean p0, Lcom/amap/api/col/3l/g;->u:Z

    return p0
.end method

.method private c(Lcom/amap/api/location/AMapLocation;)V
    .locals 6

    .line 614
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Device_Sensors:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 615
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getDeviceModeDistanceFilter()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 616
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/g;->d(Lcom/amap/api/location/AMapLocation;)V

    return-void

    .line 619
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/amap/api/col/3l/g;->l:J

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v2

    const-wide/16 v4, 0xc8

    sub-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    .line 620
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3l/g;->l:J

    .line 621
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/g;->d(Lcom/amap/api/location/AMapLocation;)V

    :cond_1
    return-void
.end method

.method private c()Z
    .locals 6

    const/4 v0, 0x1

    .line 138
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->c()I

    move-result v1

    const/16 v2, 0x1c

    const/4 v3, 0x0

    if-lt v1, v2, :cond_1

    .line 139
    iget-object v1, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;

    if-nez v1, :cond_0

    .line 140
    iget-object v1, p0, Lcom/amap/api/col/3l/g;->k:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v4, "location"

    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/LocationManager;

    iput-object v1, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;

    .line 143
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;

    const-string v4, "isLocationEnabled"

    new-array v5, v3, [Ljava/lang/Object;

    invoke-static {v1, v4, v5}, Lcom/autonavi/aps/amapapi/utils/e;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 146
    :cond_1
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->c()I

    move-result v1

    const/16 v4, 0x18

    if-lt v1, v4, :cond_2

    .line 147
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->c()I

    move-result v1

    if-ge v1, v2, :cond_2

    .line 148
    iget-object v1, p0, Lcom/amap/api/col/3l/g;->k:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "location_mode"

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_2

    goto :goto_0

    :catchall_0
    :cond_2
    move v3, v0

    :goto_0
    return v3
.end method

.method private d()V
    .locals 2

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5b9a\u4f4d\u670d\u52a1\u6ca1\u6709\u5f00\u542f\uff0c\u8bf7\u5728\u8bbe\u7f6e\u4e2d\u6253\u5f00\u5b9a\u4f4d\u670d\u52a1\u5f00\u5173#1206"

    .line 169
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 170
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0xc

    invoke-static {v1, v0}, Lcom/amap/api/col/3l/g;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    .line 171
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/g;->c(Lcom/amap/api/location/AMapLocation;)V

    return-void
.end method

.method private d(Lcom/amap/api/location/AMapLocation;)V
    .locals 1

    .line 627
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->j:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 629
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 630
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/16 p1, 0x65

    .line 631
    iput p1, v0, Landroid/os/Message;->what:I

    .line 632
    iget-object p1, p0, Lcom/amap/api/col/3l/g;->j:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method private e()V
    .locals 2

    .line 181
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u6a21\u7cca\u6743\u9650\u4e0b\u4e0d\u652f\u6301\u8fde\u7eed\u5b9a\u4f4d#2006"

    .line 182
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x14

    invoke-static {v1, v0}, Lcom/amap/api/col/3l/g;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    .line 184
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/g;->c(Lcom/amap/api/location/AMapLocation;)V

    return-void
.end method

.method private e(Lcom/amap/api/location/AMapLocation;)V
    .locals 8

    const-string v0, "WGS84"

    const/4 v1, 0x0

    .line 643
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v2

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lcom/autonavi/aps/amapapi/utils/b;->a(DD)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 644
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 645
    iget-object v2, p0, Lcom/amap/api/col/3l/g;->k:Landroid/content/Context;

    new-instance v3, Lcom/amap/api/location/DPoint;

    .line 646
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v4

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v6

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/amap/api/location/DPoint;-><init>(DD)V

    .line 645
    invoke-static {v2, v3}, Lcom/autonavi/aps/amapapi/utils/d;->a(Landroid/content/Context;Lcom/amap/api/location/DPoint;)Lcom/amap/api/location/DPoint;

    move-result-object v2

    .line 647
    invoke-virtual {v2}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Lcom/amap/api/location/AMapLocation;->setLatitude(D)V

    .line 648
    invoke-virtual {v2}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Lcom/amap/api/location/AMapLocation;->setLongitude(D)V

    .line 649
    iget-object v2, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v2

    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocation;->setOffset(Z)V

    const-string v2, "GCJ02"

    .line 651
    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocation;->setCoordType(Ljava/lang/String;)V

    return-void

    .line 653
    :cond_0
    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocation;->setOffset(Z)V

    .line 655
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setCoordType(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v2

    .line 658
    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocation;->setOffset(Z)V

    .line 660
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setCoordType(Ljava/lang/String;)V

    .line 661
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    return-void
.end method

.method private f(Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;
    .locals 3

    .line 671
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 675
    :cond_0
    iget v0, p0, Lcom/amap/api/col/3l/g;->e:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    return-object p1

    .line 680
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_2

    .line 681
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_3

    .line 682
    :cond_2
    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocation;->setAccuracy(F)V

    .line 686
    :cond_3
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v0

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_4

    .line 687
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_5

    .line 688
    :cond_4
    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocation;->setSpeed(F)V

    .line 691
    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->f:Lcom/autonavi/aps/amapapi/filters/a;

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/filters/a;->a(Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;

    move-result-object p1

    return-object p1
.end method

.method private f()V
    .locals 11

    .line 249
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    .line 254
    :try_start_0
    iput-boolean v0, p0, Lcom/amap/api/col/3l/g;->v:Z

    .line 255
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_1

    .line 257
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->k:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 259
    :cond_1
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/amap/api/col/3l/g;->c:J

    .line 261
    iget-object v4, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;

    invoke-static {v4}, Lcom/amap/api/col/3l/g;->b(Landroid/location/LocationManager;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 262
    iget-object v4, p0, Lcom/amap/api/col/3l/g;->x:Landroid/location/LocationListener;

    if-nez v4, :cond_2

    .line 263
    new-instance v4, Lcom/amap/api/col/3l/g$a;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/g$a;-><init>(Lcom/amap/api/col/3l/g;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/g;->x:Landroid/location/LocationListener;

    .line 265
    :cond_2
    iget-object v4, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;

    const-string v5, "network"

    iget-object v6, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 266
    invoke-virtual {v6}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v6

    iget-object v8, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v8}, Lcom/amap/api/location/AMapLocationClientOption;->getDeviceModeDistanceFilter()F

    move-result v8

    iget-object v9, p0, Lcom/amap/api/col/3l/g;->x:Landroid/location/LocationListener;

    move-object v10, v0

    .line 265
    invoke-virtual/range {v4 .. v10}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    .line 270
    :cond_3
    iget-object v4, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;

    invoke-static {v4}, Lcom/amap/api/col/3l/g;->a(Landroid/location/LocationManager;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v4, :cond_7

    .line 273
    :try_start_1
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide v4

    sget-wide v6, Lcom/amap/api/col/3l/g;->q:J

    sub-long/2addr v4, v6

    const-wide/32 v6, 0xf731400

    cmp-long v8, v4, v6

    if-ltz v8, :cond_5

    .line 274
    iget-object v4, p0, Lcom/amap/api/col/3l/g;->k:Landroid/content/Context;

    const-string v5, "WYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19MT0NBVElPTl9FWFRSQV9DT01NQU5EUw=="

    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 275
    iget-object v4, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;

    const-string v5, "gps"

    const-string v6, "force_xtra_injection"

    invoke-virtual {v4, v5, v6, v3}, Landroid/location/LocationManager;->sendExtraCommand(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Z

    .line 277
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide v4

    sput-wide v4, Lcom/amap/api/col/3l/g;->q:J

    .line 278
    iget-object v4, p0, Lcom/amap/api/col/3l/g;->k:Landroid/content/Context;

    const-string v5, "pref"

    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "lagt"

    .line 279
    sget-wide v6, Lcom/amap/api/col/3l/g;->q:J

    invoke-static {v4, v5, v6, v7}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;J)V

    .line 280
    invoke-static {v4}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/SharedPreferences$Editor;)V

    goto :goto_0

    .line 283
    :cond_4
    new-instance v4, Ljava/lang/Exception;

    const-string v5, "n_alec"

    invoke-direct {v4, v5}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string v5, "OPENSDK_CL"

    const-string v6, "rlu_n_alec"

    invoke-static {v4, v5, v6}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v4

    .line 287
    :try_start_2
    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 289
    :cond_5
    :goto_0
    iget-object v4, p0, Lcom/amap/api/col/3l/g;->x:Landroid/location/LocationListener;

    if-nez v4, :cond_6

    .line 290
    new-instance v4, Lcom/amap/api/col/3l/g$a;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/g$a;-><init>(Lcom/amap/api/col/3l/g;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/g;->x:Landroid/location/LocationListener;

    .line 292
    :cond_6
    iget-object v4, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;

    const-string v5, "gps"

    iget-object v6, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 293
    invoke-virtual {v6}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v6

    iget-object v8, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v8}, Lcom/amap/api/location/AMapLocationClientOption;->getDeviceModeDistanceFilter()F

    move-result v8

    iget-object v9, p0, Lcom/amap/api/col/3l/g;->x:Landroid/location/LocationListener;

    move-object v10, v0

    .line 292
    invoke-virtual/range {v4 .. v10}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    .line 298
    :cond_7
    sget-boolean v0, Lcom/amap/api/col/3l/g;->s:Z

    const/16 v4, 0x64

    if-nez v0, :cond_8

    sget-boolean v0, Lcom/amap/api/col/3l/g;->u:Z

    if-eqz v0, :cond_9

    :cond_8
    const-string v0, "\u7cfb\u7edf\u8fd4\u56de\u5b9a\u4f4d\u7ed3\u679c\u8d85\u65f6#2002"

    .line 299
    iget-object v5, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 301
    invoke-virtual {v5}, Lcom/amap/api/location/AMapLocationClientOption;->getHttpTimeOut()J

    move-result-wide v5

    .line 299
    invoke-direct {p0, v4, v0, v5, v6}, Lcom/amap/api/col/3l/g;->a(ILjava/lang/String;J)V

    .line 303
    :cond_9
    sget-boolean v0, Lcom/amap/api/col/3l/g;->s:Z

    if-nez v0, :cond_a

    sget-boolean v0, Lcom/amap/api/col/3l/g;->u:Z

    if-nez v0, :cond_a

    const-string v0, "\u7cfb\u7edf\u5b9a\u4f4d\u5f53\u524d\u4e0d\u53ef\u7528#2003"

    .line 305
    invoke-direct {p0, v4, v0, v1, v2}, Lcom/amap/api/col/3l/g;->a(ILjava/lang/String;J)V
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_a
    return-void

    :catchall_1
    move-exception v0

    .line 317
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    const-string v1, "CoarseLocation"

    const-string v2, "requestLocationUpdates part2"

    .line 318
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception v0

    const/4 v4, 0x0

    .line 311
    iput-boolean v4, p0, Lcom/amap/api/col/3l/g;->v:Z

    const/16 v4, 0x849

    .line 312
    invoke-static {v3, v4}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    const/16 v3, 0x65

    .line 313
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 315
    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "#2004"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 313
    invoke-direct {p0, v3, v0, v1, v2}, Lcom/amap/api/col/3l/g;->a(ILjava/lang/String;J)V

    return-void
.end method

.method private g()V
    .locals 1

    const/4 v0, 0x0

    .line 478
    :try_start_0
    iput v0, p0, Lcom/amap/api/col/3l/g;->i:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static g(Lcom/amap/api/location/AMapLocation;)V
    .locals 7

    .line 770
    invoke-static {p0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 773
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->s()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 774
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v0

    .line 775
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 776
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->t()I

    move-result v4

    invoke-static {v0, v1, v2, v3, v4}, Lcom/autonavi/aps/amapapi/utils/c;->a(JJI)J

    move-result-wide v4

    cmp-long v6, v4, v0

    if-eqz v6, :cond_1

    .line 779
    invoke-virtual {p0, v4, v5}, Lcom/amap/api/location/AMapLocation;->setTime(J)V

    .line 780
    invoke-static {v0, v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/g;->a(JJ)V

    :cond_1
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 218
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    return-void

    .line 222
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/g;->x:Landroid/location/LocationListener;

    if-eqz v1, :cond_1

    .line 223
    iget-object v1, p0, Lcom/amap/api/col/3l/g;->x:Landroid/location/LocationListener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    .line 224
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->x:Landroid/location/LocationListener;

    check-cast v0, Lcom/amap/api/col/3l/g$a;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/g$a;->a()V

    const/4 v0, 0x0

    .line 225
    iput-object v0, p0, Lcom/amap/api/col/3l/g;->x:Landroid/location/LocationListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 229
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 232
    :cond_1
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->j:Landroid/os/Handler;

    if-eqz v0, :cond_2

    .line 233
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->j:Landroid/os/Handler;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_2
    const/4 v0, 0x0

    .line 237
    iput v0, p0, Lcom/amap/api/col/3l/g;->i:I

    const-wide/16 v1, 0x0

    .line 238
    iput-wide v1, p0, Lcom/amap/api/col/3l/g;->c:J

    .line 239
    iput-wide v1, p0, Lcom/amap/api/col/3l/g;->l:J

    .line 240
    iput v0, p0, Lcom/amap/api/col/3l/g;->e:I

    .line 241
    iput v0, p0, Lcom/amap/api/col/3l/g;->m:I

    .line 242
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->f:Lcom/autonavi/aps/amapapi/filters/a;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/filters/a;->a()V

    return-void
.end method

.method public final a(Landroid/os/Bundle;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 702
    :try_start_0
    const-class v0, Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v0, "I_MAX_GEO_DIS"

    .line 703
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3l/g;->g:I

    const-string v0, "I_MIN_GEO_DIS"

    .line 704
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3l/g;->h:I

    const-string v0, "loc"

    .line 705
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/amap/api/location/AMapLocation;

    .line 706
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAdCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 707
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->p:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 708
    :try_start_1
    sput-object p1, Lcom/amap/api/col/3l/g;->a:Lcom/amap/api/location/AMapLocation;

    .line 709
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception p1

    const-string v0, "CoarseLocation"

    const-string v1, "setLastGeoLocation"

    .line 713
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final a(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 4

    .line 109
    iput-object p1, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez p1, :cond_0

    .line 111
    new-instance p1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {p1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 113
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->toString()Ljava/lang/String;

    .line 114
    iget-object p1, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result p1

    if-nez p1, :cond_1

    .line 116
    invoke-direct {p0}, Lcom/amap/api/col/3l/g;->e()V

    return-void

    .line 119
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3l/g;->c()Z

    move-result p1

    if-nez p1, :cond_2

    .line 120
    invoke-direct {p0}, Lcom/amap/api/col/3l/g;->d()V

    return-void

    .line 124
    :cond_2
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/g;->k:Landroid/content/Context;

    const-string v0, "pref"

    const-string v1, "lagt"

    sget-wide v2, Lcom/amap/api/col/3l/g;->q:J

    invoke-static {p1, v0, v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lcom/amap/api/col/3l/g;->q:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    :catchall_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/g;->f()V

    return-void
.end method

.method public final b()I
    .locals 4

    .line 734
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 737
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3l/g;->a(Landroid/location/LocationManager;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 740
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-ge v0, v1, :cond_2

    .line 741
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->n:Landroid/location/LocationManager;

    const-string v1, "gps"

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    return v3

    .line 745
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/g;->k:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "location_mode"

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_3

    return v3

    :cond_3
    if-ne v0, v3, :cond_4

    const/4 v0, 0x3

    return v0

    .line 753
    :cond_4
    iget-boolean v0, p0, Lcom/amap/api/col/3l/g;->v:Z

    if-nez v0, :cond_5

    const/4 v0, 0x4

    return v0

    :cond_5
    return v2
.end method

.method public final b(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 1

    if-nez p1, :cond_0

    .line 199
    new-instance p1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {p1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    .line 201
    :cond_0
    iput-object p1, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 203
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->toString()Ljava/lang/String;

    .line 204
    iget-object p1, p0, Lcom/amap/api/col/3l/g;->j:Landroid/os/Handler;

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 205
    iget-object p1, p0, Lcom/amap/api/col/3l/g;->w:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iget-object v0, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v0

    if-eq p1, v0, :cond_1

    .line 206
    iget-object p1, p0, Lcom/amap/api/col/3l/g;->p:Ljava/lang/Object;

    monitor-enter p1

    const/4 v0, 0x0

    .line 207
    :try_start_0
    sput-object v0, Lcom/amap/api/col/3l/g;->a:Lcom/amap/api/location/AMapLocation;

    .line 208
    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 210
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/g;->w:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    return-void
.end method

.class public final Lcom/amap/api/col/3sl/g;
.super Ljava/lang/Object;
.source "CoarseLocation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/g$a;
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

    iput-wide v0, p0, Lcom/amap/api/col/3sl/g;->c:J

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/g;->d:Z

    iput v2, p0, Lcom/amap/api/col/3sl/g;->e:I

    const/4 v3, 0x0

    iput-object v3, p0, Lcom/amap/api/col/3sl/g;->f:Lcom/autonavi/aps/amapapi/filters/a;

    const/16 v4, 0xf0

    iput v4, p0, Lcom/amap/api/col/3sl/g;->g:I

    const/16 v4, 0x50

    iput v4, p0, Lcom/amap/api/col/3sl/g;->h:I

    iput v2, p0, Lcom/amap/api/col/3sl/g;->i:I

    iput-wide v0, p0, Lcom/amap/api/col/3sl/g;->l:J

    iput v2, p0, Lcom/amap/api/col/3sl/g;->m:I

    .line 86
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/g;->p:Ljava/lang/Object;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/g;->v:Z

    .line 93
    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->DEFAULT:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iput-object v0, p0, Lcom/amap/api/col/3sl/g;->w:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iput-object v3, p0, Lcom/amap/api/col/3sl/g;->x:Landroid/location/LocationListener;

    iput-object p1, p0, Lcom/amap/api/col/3sl/g;->k:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/g;->j:Landroid/os/Handler;

    :try_start_0
    const-string p2, "location"

    .line 101
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    iput-object p1, p0, Lcom/amap/api/col/3sl/g;->n:Landroid/location/LocationManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    sget-object p2, Lcom/amap/api/col/3sl/g;->b:Ljava/lang/String;

    const-string v0, "<init>"

    .line 103
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    :goto_0
    new-instance p1, Lcom/autonavi/aps/amapapi/filters/a;

    invoke-direct {p1}, Lcom/autonavi/aps/amapapi/filters/a;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/g;->f:Lcom/autonavi/aps/amapapi/filters/a;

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

    .line 492
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    const/4 p1, 0x0

    iput p1, p0, Lcom/amap/api/col/3sl/g;->i:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_0
    return-void
.end method

.method private a(ILjava/lang/String;J)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->j:Landroid/os/Handler;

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

    iget-object p1, p0, Lcom/amap/api/col/3sl/g;->j:Landroid/os/Handler;

    .line 368
    invoke-virtual {p1, v0, p3, p4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    .line 371
    :catchall_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->b()V

    return-void
.end method

.method private a(Landroid/location/Location;)V
    .locals 9

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->j:Landroid/os/Handler;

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
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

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

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/g;->d:Z

    const/4 v2, 0x1

    if-nez v1, :cond_4

    .line 403
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/amap/api/col/3sl/g;->k:Landroid/content/Context;

    .line 404
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/amap/api/col/3sl/g;->c:J

    sub-long/2addr v3, v5

    .line 405
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v5

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v7

    invoke-static {v5, v6, v7, v8}, Lcom/autonavi/aps/amapapi/utils/b;->a(DD)Z

    move-result v5

    .line 404
    invoke-static {v1, v3, v4, v5}, Lcom/autonavi/aps/amapapi/utils/h;->b(Landroid/content/Context;JZ)V

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/g;->d:Z

    .line 409
    :cond_4
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v3, 0x0

    :try_start_1
    const-string v4, "isFromMockProvider"

    new-array v5, v3, [Ljava/lang/Object;

    .line 413
    invoke-static {p1, v4, v5}, Lcom/autonavi/aps/amapapi/utils/f;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    const-string v1, "CoarseLocation | isFromMock="

    .line 414
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-object v1, v4

    :catchall_1
    move-object v4, v1

    .line 418
    :goto_1
    :try_start_3
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 419
    invoke-virtual {v0, v2}, Lcom/amap/api/location/AMapLocation;->setMock(Z)V

    const/4 v1, 0x4

    .line 420
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setTrustedLevel(I)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 421
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->isMockEnable()Z

    move-result v1

    if-nez v1, :cond_7

    iget p1, p0, Lcom/amap/api/col/3sl/g;->m:I

    const/4 v1, 0x3

    if-le p1, v1, :cond_5

    const/16 p1, 0x868

    const/4 v1, 0x0

    .line 423
    invoke-static {v1, p1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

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
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/g;->c(Lcom/amap/api/location/AMapLocation;)V

    return-void

    :cond_5
    add-int/2addr p1, v2

    iput p1, p0, Lcom/amap/api/col/3sl/g;->m:I

    return-void

    :cond_6
    iput v3, p0, Lcom/amap/api/col/3sl/g;->m:I

    .line 444
    :cond_7
    invoke-static {p1}, Lcom/amap/api/col/3sl/g;->b(Landroid/location/Location;)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/g;->i:I

    .line 445
    invoke-virtual {v0, p1}, Lcom/amap/api/location/AMapLocation;->setSatellites(I)V

    .line 447
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/g;->e(Lcom/amap/api/location/AMapLocation;)V

    .line 449
    invoke-static {v0}, Lcom/amap/api/col/3sl/g;->g(Lcom/amap/api/location/AMapLocation;)V

    .line 451
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/g;->f(Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;

    move-result-object p1

    .line 452
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/g;->a(Lcom/amap/api/location/AMapLocation;)V

    .line 453
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/g;->b(Lcom/amap/api/location/AMapLocation;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->p:Ljava/lang/Object;

    .line 454
    monitor-enter v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :try_start_4
    sget-object v1, Lcom/amap/api/col/3sl/g;->a:Lcom/amap/api/location/AMapLocation;

    .line 455
    invoke-direct {p0, p1, v1}, Lcom/amap/api/col/3sl/g;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V

    .line 456
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 457
    :try_start_5
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/g;->c(Lcom/amap/api/location/AMapLocation;)V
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

.method static synthetic a(Lcom/amap/api/col/3sl/g;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/amap/api/col/3sl/g;->g()V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/g;I)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/g;->a(I)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/g;Landroid/location/Location;)V
    .locals 0

    .line 37
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/g;->a(Landroid/location/Location;)V

    return-void
.end method

.method private a(Lcom/amap/api/location/AMapLocation;)V
    .locals 0

    .line 562
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget p1, p0, Lcom/amap/api/col/3sl/g;->e:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/amap/api/col/3sl/g;->e:I

    return-void
.end method

.method private a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V
    .locals 2

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 724
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 725
    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)F

    move-result v0

    iget v1, p0, Lcom/amap/api/col/3sl/g;->g:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 727
    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;

    :cond_0
    return-void
.end method

.method private static a(Landroid/location/LocationManager;)Z
    .locals 2

    :try_start_0
    sget-boolean v0, Lcom/amap/api/col/3sl/g;->r:Z

    if-eqz v0, :cond_0

    sget-boolean p0, Lcom/amap/api/col/3sl/g;->s:Z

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

    sput-boolean p0, Lcom/amap/api/col/3sl/g;->s:Z

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    sput-boolean p0, Lcom/amap/api/col/3sl/g;->s:Z

    :goto_0
    const/4 p0, 0x1

    sput-boolean p0, Lcom/amap/api/col/3sl/g;->r:Z

    sget-boolean p0, Lcom/amap/api/col/3sl/g;->s:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CoarseLocation | hasProvider error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    sget-boolean p0, Lcom/amap/api/col/3sl/g;->s:Z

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

    .line 469
    :goto_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->b()V

    return p0
.end method

.method private b(Lcom/amap/api/location/AMapLocation;)V
    .locals 7

    .line 574
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->j:Landroid/os/Handler;

    if-eqz v0, :cond_4

    .line 578
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iget-object v2, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 580
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v2

    const-wide/16 v4, 0x1f40

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    iget-wide v2, p0, Lcom/amap/api/col/3sl/g;->l:J

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v2

    sub-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-lez v4, :cond_4

    .line 582
    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "lat"

    .line 583
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v1, "lon"

    .line 584
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v1, "radius"

    .line 585
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    const-string v1, "time"

    .line 586
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 587
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 588
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    const/16 v0, 0x66

    .line 589
    iput v0, v1, Landroid/os/Message;->what:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->p:Ljava/lang/Object;

    .line 590
    monitor-enter v0

    :try_start_0
    sget-object v2, Lcom/amap/api/col/3sl/g;->a:Lcom/amap/api/location/AMapLocation;

    if-nez v2, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/g;->j:Landroid/os/Handler;

    .line 594
    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    :cond_2
    sget-object v2, Lcom/amap/api/col/3sl/g;->a:Lcom/amap/api/location/AMapLocation;

    .line 596
    invoke-static {p1, v2}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)F

    move-result p1

    iget v2, p0, Lcom/amap/api/col/3sl/g;->h:I

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3sl/g;->j:Landroid/os/Handler;

    .line 599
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
    .locals 2

    :try_start_0
    sget-boolean v0, Lcom/amap/api/col/3sl/g;->t:Z

    if-eqz v0, :cond_0

    sget-boolean p0, Lcom/amap/api/col/3sl/g;->u:Z

    return p0

    :cond_0
    const-string v0, "network"

    .line 347
    invoke-virtual {p0, v0}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result p0

    sput-boolean p0, Lcom/amap/api/col/3sl/g;->u:Z

    const/4 v0, 0x1

    sput-boolean v0, Lcom/amap/api/col/3sl/g;->t:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CoarseLocation | hasProvider error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    sget-boolean p0, Lcom/amap/api/col/3sl/g;->u:Z

    return p0
.end method

.method private c(Lcom/amap/api/location/AMapLocation;)V
    .locals 6

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 614
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Device_Sensors:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 615
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getDeviceModeDistanceFilter()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    .line 616
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/g;->d(Lcom/amap/api/location/AMapLocation;)V

    return-void

    .line 619
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/amap/api/col/3sl/g;->l:J

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v2

    const-wide/16 v4, 0xc8

    sub-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-ltz v4, :cond_1

    .line 620
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/g;->l:J

    .line 621
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/g;->d(Lcom/amap/api/location/AMapLocation;)V

    :cond_1
    return-void
.end method

.method private c()Z
    .locals 6

    const/4 v0, 0x1

    .line 138
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->c()I

    move-result v1

    const/16 v2, 0x1c

    const/4 v3, 0x0

    if-lt v1, v2, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/g;->n:Landroid/location/LocationManager;

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/g;->k:Landroid/content/Context;

    .line 140
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v4, "location"

    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/location/LocationManager;

    iput-object v1, p0, Lcom/amap/api/col/3sl/g;->n:Landroid/location/LocationManager;

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/g;->n:Landroid/location/LocationManager;

    const-string v4, "isLocationEnabled"

    new-array v5, v3, [Ljava/lang/Object;

    .line 143
    invoke-static {v1, v4, v5}, Lcom/autonavi/aps/amapapi/utils/f;->a(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 146
    :cond_1
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->c()I

    move-result v1

    const/16 v4, 0x18

    if-lt v1, v4, :cond_2

    .line 147
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->c()I

    move-result v1

    if-ge v1, v2, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3sl/g;->k:Landroid/content/Context;

    .line 148
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "location_mode"

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_2

    goto :goto_0

    .line 155
    :catchall_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    :cond_2
    move v3, v0

    :goto_0
    return v3
.end method

.method private d()V
    .locals 2

    const/16 v0, 0xc

    const-string v1, "\u5b9a\u4f4d\u670d\u52a1\u6ca1\u6709\u5f00\u542f\uff0c\u8bf7\u5728\u8bbe\u7f6e\u4e2d\u6253\u5f00\u5b9a\u4f4d\u670d\u52a1\u5f00\u5173#1206"

    .line 170
    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/g;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    .line 171
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/g;->c(Lcom/amap/api/location/AMapLocation;)V

    return-void
.end method

.method private d(Lcom/amap/api/location/AMapLocation;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->j:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 628
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    .line 629
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 630
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/16 p1, 0x65

    .line 631
    iput p1, v0, Landroid/os/Message;->what:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/g;->j:Landroid/os/Handler;

    .line 632
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method private e()V
    .locals 2

    const/16 v0, 0x14

    const-string v1, "\u6a21\u7cca\u6743\u9650\u4e0b\u4e0d\u652f\u6301\u8fde\u7eed\u5b9a\u4f4d#2006"

    .line 183
    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/g;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    .line 184
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/g;->c(Lcom/amap/api/location/AMapLocation;)V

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

    iget-object v2, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 644
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3sl/g;->k:Landroid/content/Context;

    .line 645
    new-instance v3, Lcom/amap/api/location/DPoint;

    .line 646
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v4

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v6

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/amap/api/location/DPoint;-><init>(DD)V

    .line 645
    invoke-static {v2, v3}, Lcom/autonavi/aps/amapapi/utils/e;->a(Landroid/content/Context;Lcom/amap/api/location/DPoint;)Lcom/amap/api/location/DPoint;

    move-result-object v2

    .line 647
    invoke-virtual {v2}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Lcom/amap/api/location/AMapLocation;->setLatitude(D)V

    .line 648
    invoke-virtual {v2}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Lcom/amap/api/location/AMapLocation;->setLongitude(D)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 649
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
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "CoarseLocation | offset error: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    return-void
.end method

.method private f(Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;
    .locals 3

    .line 671
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    iget v0, p0, Lcom/amap/api/col/3sl/g;->e:I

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

    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->f:Lcom/autonavi/aps/amapapi/filters/a;

    .line 691
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/filters/a;->a(Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;

    move-result-object p1

    return-object p1
.end method

.method private f()V
    .locals 11

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->n:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/g;->v:Z

    .line 255
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->k:Landroid/content/Context;

    .line 257
    invoke-virtual {v0}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 259
    :cond_1
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/amap/api/col/3sl/g;->c:J

    iget-object v4, p0, Lcom/amap/api/col/3sl/g;->n:Landroid/location/LocationManager;

    .line 261
    invoke-static {v4}, Lcom/amap/api/col/3sl/g;->b(Landroid/location/LocationManager;)Z

    move-result v4

    if-eqz v4, :cond_3

    iget-object v4, p0, Lcom/amap/api/col/3sl/g;->x:Landroid/location/LocationListener;

    if-nez v4, :cond_2

    .line 263
    new-instance v4, Lcom/amap/api/col/3sl/g$a;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/g$a;-><init>(Lcom/amap/api/col/3sl/g;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/g;->x:Landroid/location/LocationListener;

    :cond_2
    iget-object v4, p0, Lcom/amap/api/col/3sl/g;->n:Landroid/location/LocationManager;

    const-string v5, "network"

    iget-object v6, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 266
    invoke-virtual {v6}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v6

    iget-object v8, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v8}, Lcom/amap/api/location/AMapLocationClientOption;->getDeviceModeDistanceFilter()F

    move-result v8

    iget-object v9, p0, Lcom/amap/api/col/3sl/g;->x:Landroid/location/LocationListener;

    move-object v10, v0

    .line 265
    invoke-virtual/range {v4 .. v10}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    :cond_3
    iget-object v4, p0, Lcom/amap/api/col/3sl/g;->n:Landroid/location/LocationManager;

    .line 270
    invoke-static {v4}, Lcom/amap/api/col/3sl/g;->a(Landroid/location/LocationManager;)Z

    move-result v4
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v4, :cond_7

    .line 273
    :try_start_1
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->a()J

    move-result-wide v4

    sget-wide v6, Lcom/amap/api/col/3sl/g;->q:J

    sub-long/2addr v4, v6

    const-wide/32 v6, 0xf731400

    cmp-long v8, v4, v6

    if-ltz v8, :cond_5

    iget-object v4, p0, Lcom/amap/api/col/3sl/g;->k:Landroid/content/Context;

    const-string v5, "WYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19MT0NBVElPTl9FWFRSQV9DT01NQU5EUw=="

    .line 274
    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/amap/api/col/3sl/g;->n:Landroid/location/LocationManager;

    const-string v5, "gps"

    const-string v6, "force_xtra_injection"

    .line 275
    invoke-virtual {v4, v5, v6, v3}, Landroid/location/LocationManager;->sendExtraCommand(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Z

    .line 277
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->a()J

    move-result-wide v4

    sput-wide v4, Lcom/amap/api/col/3sl/g;->q:J

    iget-object v4, p0, Lcom/amap/api/col/3sl/g;->k:Landroid/content/Context;

    const-string v5, "pref"

    .line 278
    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "lagt"

    sget-wide v6, Lcom/amap/api/col/3sl/g;->q:J

    .line 279
    invoke-static {v4, v5, v6, v7}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;J)V

    .line 280
    invoke-static {v4}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/SharedPreferences$Editor;)V

    .line 281
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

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
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "CoarseLocation | sendExtraCommand error: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    :cond_5
    :goto_0
    iget-object v4, p0, Lcom/amap/api/col/3sl/g;->x:Landroid/location/LocationListener;

    if-nez v4, :cond_6

    .line 290
    new-instance v4, Lcom/amap/api/col/3sl/g$a;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/g$a;-><init>(Lcom/amap/api/col/3sl/g;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/g;->x:Landroid/location/LocationListener;

    :cond_6
    iget-object v4, p0, Lcom/amap/api/col/3sl/g;->n:Landroid/location/LocationManager;

    const-string v5, "gps"

    iget-object v6, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 293
    invoke-virtual {v6}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v6

    iget-object v8, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v8}, Lcom/amap/api/location/AMapLocationClientOption;->getDeviceModeDistanceFilter()F

    move-result v8

    iget-object v9, p0, Lcom/amap/api/col/3sl/g;->x:Landroid/location/LocationListener;

    move-object v10, v0

    .line 292
    invoke-virtual/range {v4 .. v10}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    .line 296
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    :cond_7
    sget-boolean v0, Lcom/amap/api/col/3sl/g;->s:Z

    const/16 v4, 0x64

    if-nez v0, :cond_8

    sget-boolean v0, Lcom/amap/api/col/3sl/g;->u:Z

    if-eqz v0, :cond_9

    :cond_8
    const-string v0, "\u7cfb\u7edf\u8fd4\u56de\u5b9a\u4f4d\u7ed3\u679c\u8d85\u65f6#2002"

    iget-object v5, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 301
    invoke-virtual {v5}, Lcom/amap/api/location/AMapLocationClientOption;->getHttpTimeOut()J

    move-result-wide v5

    .line 299
    invoke-direct {p0, v4, v0, v5, v6}, Lcom/amap/api/col/3sl/g;->a(ILjava/lang/String;J)V

    :cond_9
    sget-boolean v0, Lcom/amap/api/col/3sl/g;->s:Z

    if-nez v0, :cond_a

    sget-boolean v0, Lcom/amap/api/col/3sl/g;->u:Z

    if-nez v0, :cond_a

    .line 304
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    const-string v0, "\u7cfb\u7edf\u5b9a\u4f4d\u5f53\u524d\u4e0d\u53ef\u7528#2003"

    .line 305
    invoke-direct {p0, v4, v0, v1, v2}, Lcom/amap/api/col/3sl/g;->a(ILjava/lang/String;J)V
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_a
    return-void

    :catchall_1
    move-exception v0

    .line 317
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CoarseLocation | requestLocationUpdates error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    const-string v1, "CoarseLocation"

    const-string v2, "requestLocationUpdates part2"

    .line 318
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception v0

    .line 310
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/amap/api/col/3sl/g;->v:Z

    const/16 v4, 0x849

    .line 312
    invoke-static {v3, v4}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    .line 313
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 315
    invoke-virtual {v0}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "#2004"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x65

    .line 313
    invoke-direct {p0, v3, v0, v1, v2}, Lcom/amap/api/col/3sl/g;->a(ILjava/lang/String;J)V

    return-void
.end method

.method private g()V
    .locals 1

    .line 477
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/g;->i:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static g(Lcom/amap/api/location/AMapLocation;)V
    .locals 7

    .line 770
    invoke-static {p0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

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
    invoke-static {v0, v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/h;->a(JJ)V

    :cond_1
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 217
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->n:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/g;->x:Landroid/location/LocationListener;

    if-eqz v1, :cond_1

    .line 223
    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->x:Landroid/location/LocationListener;

    .line 224
    check-cast v0, Lcom/amap/api/col/3sl/g$a;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/g$a;->a()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/g;->x:Landroid/location/LocationListener;

    .line 226
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 229
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CoarseLocation | removeUpdates error "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    :cond_1
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->j:Landroid/os/Handler;

    if-eqz v0, :cond_2

    const/16 v1, 0x64

    .line 233
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_2
    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/g;->i:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/amap/api/col/3sl/g;->c:J

    iput-wide v1, p0, Lcom/amap/api/col/3sl/g;->l:J

    iput v0, p0, Lcom/amap/api/col/3sl/g;->e:I

    iput v0, p0, Lcom/amap/api/col/3sl/g;->m:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->f:Lcom/autonavi/aps/amapapi/filters/a;

    .line 242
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

    iput v0, p0, Lcom/amap/api/col/3sl/g;->g:I

    const-string v0, "I_MIN_GEO_DIS"

    .line 704
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/g;->h:I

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

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->p:Ljava/lang/Object;

    .line 707
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sput-object p1, Lcom/amap/api/col/3sl/g;->a:Lcom/amap/api/location/AMapLocation;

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

    iput-object p1, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez p1, :cond_0

    .line 111
    new-instance p1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {p1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 113
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "option: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 114
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result p1

    if-nez p1, :cond_1

    .line 116
    invoke-direct {p0}, Lcom/amap/api/col/3sl/g;->e()V

    return-void

    .line 119
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3sl/g;->c()Z

    move-result p1

    if-nez p1, :cond_2

    .line 120
    invoke-direct {p0}, Lcom/amap/api/col/3sl/g;->d()V

    return-void

    :cond_2
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/g;->k:Landroid/content/Context;

    const-string v0, "pref"

    const-string v1, "lagt"

    sget-wide v2, Lcom/amap/api/col/3sl/g;->q:J

    .line 124
    invoke-static {p1, v0, v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lcom/amap/api/col/3sl/g;->q:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 128
    :catchall_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/g;->f()V

    return-void
.end method

.method public final b()I
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->n:Landroid/location/LocationManager;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 737
    :cond_0
    invoke-static {v0}, Lcom/amap/api/col/3sl/g;->a(Landroid/location/LocationManager;)Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->k:Landroid/content/Context;

    .line 745
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "location_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x2

    if-nez v0, :cond_2

    return v1

    :cond_2
    if-ne v0, v1, :cond_3

    const/4 v0, 0x3

    return v0

    :cond_3
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/g;->v:Z

    if-nez v0, :cond_4

    const/4 v0, 0x4

    return v0

    :cond_4
    return v2
.end method

.method public final b(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 1

    if-nez p1, :cond_0

    .line 199
    new-instance p1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {p1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    :cond_0
    iput-object p1, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 203
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "option: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/g;->j:Landroid/os/Handler;

    const/16 v0, 0x64

    .line 204
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/g;->w:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iget-object v0, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 205
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v0

    if-eq p1, v0, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/g;->p:Ljava/lang/Object;

    .line 206
    monitor-enter p1

    const/4 v0, 0x0

    :try_start_0
    sput-object v0, Lcom/amap/api/col/3sl/g;->a:Lcom/amap/api/location/AMapLocation;

    .line 208
    monitor-exit p1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/g;->o:Lcom/amap/api/location/AMapLocationClientOption;

    .line 210
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/g;->w:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    return-void
.end method

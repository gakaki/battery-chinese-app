.class public final Lcom/amap/api/col/3sl/k;
.super Ljava/lang/Object;
.source "NetworkLocation.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/k$a;
    }
.end annotation


# static fields
.field static j:Lcom/amap/api/location/AMapLocation; = null

.field static k:J = 0x0L

.field static l:Ljava/lang/Object; = null

.field static q:J = 0x0L

.field static t:Z = false

.field static u:Z = false

.field public static volatile y:Lcom/amap/api/location/AMapLocation;


# instance fields
.field private A:Ljava/lang/String;

.field private B:I

.field private C:Z

.field private D:J

.field private E:I

.field a:Landroid/os/Handler;

.field b:Landroid/location/LocationManager;

.field c:Lcom/amap/api/location/AMapLocationClientOption;

.field d:J

.field e:Z

.field f:Lcom/autonavi/aps/amapapi/filters/a;

.field g:I

.field h:I

.field i:Lcom/amap/api/location/AMapLocation;

.field m:J

.field n:F

.field o:Ljava/lang/Object;

.field p:Ljava/lang/Object;

.field r:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

.field s:Z

.field v:J

.field w:I

.field x:Landroid/location/LocationListener;

.field private z:Landroid/content/Context;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 141
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/k;->l:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;)V
    .locals 5

    .line 150
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/k;->A:Ljava/lang/String;

    const/4 v1, 0x0

    iput v1, p0, Lcom/amap/api/col/3sl/k;->B:I

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/k;->C:Z

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/amap/api/col/3sl/k;->D:J

    iput-wide v2, p0, Lcom/amap/api/col/3sl/k;->d:J

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/k;->e:Z

    iput v1, p0, Lcom/amap/api/col/3sl/k;->E:I

    iput-object v0, p0, Lcom/amap/api/col/3sl/k;->f:Lcom/autonavi/aps/amapapi/filters/a;

    const/16 v4, 0xf0

    iput v4, p0, Lcom/amap/api/col/3sl/k;->g:I

    const/16 v4, 0x50

    iput v4, p0, Lcom/amap/api/col/3sl/k;->h:I

    iput-object v0, p0, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    iput-wide v2, p0, Lcom/amap/api/col/3sl/k;->m:J

    const/4 v4, 0x0

    iput v4, p0, Lcom/amap/api/col/3sl/k;->n:F

    .line 146
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object v4, p0, Lcom/amap/api/col/3sl/k;->o:Ljava/lang/Object;

    .line 147
    new-instance v4, Ljava/lang/Object;

    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    iput-object v4, p0, Lcom/amap/api/col/3sl/k;->p:Ljava/lang/Object;

    .line 183
    sget-object v4, Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;->DEFAULT:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    iput-object v4, p0, Lcom/amap/api/col/3sl/k;->r:Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/amap/api/col/3sl/k;->s:Z

    iput-wide v2, p0, Lcom/amap/api/col/3sl/k;->v:J

    iput v1, p0, Lcom/amap/api/col/3sl/k;->w:I

    iput-object v0, p0, Lcom/amap/api/col/3sl/k;->x:Landroid/location/LocationListener;

    iput-object p1, p0, Lcom/amap/api/col/3sl/k;->z:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/k;->a:Landroid/os/Handler;

    :try_start_0
    const-string p2, "location"

    .line 157
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/location/LocationManager;

    iput-object p1, p0, Lcom/amap/api/col/3sl/k;->b:Landroid/location/LocationManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string p2, "NetworkLocation"

    const-string v0, "<init>"

    .line 159
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    :goto_0
    new-instance p1, Lcom/autonavi/aps/amapapi/filters/a;

    invoke-direct {p1}, Lcom/autonavi/aps/amapapi/filters/a;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/k;->f:Lcom/autonavi/aps/amapapi/filters/a;

    return-void
.end method

.method private a(I)V
    .locals 2

    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    :try_start_0
    iput-wide v0, p0, Lcom/amap/api/col/3sl/k;->d:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :catchall_0
    :cond_0
    return-void
.end method

.method private a(IILjava/lang/String;J)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->a:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 371
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Battery_Saving:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    if-ne v0, v1, :cond_0

    .line 372
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 373
    new-instance v1, Lcom/amap/api/location/AMapLocation;

    const-string v2, ""

    invoke-direct {v1, v2}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const-string v2, "network"

    .line 374
    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocation;->setProvider(Ljava/lang/String;)V

    .line 375
    invoke-virtual {v1, p2}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    .line 376
    invoke-virtual {v1, p3}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    const/16 p2, 0xc

    .line 377
    invoke-virtual {v1, p2}, Lcom/amap/api/location/AMapLocation;->setLocationType(I)V

    .line 378
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 379
    iput p1, v0, Landroid/os/Message;->what:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/k;->a:Landroid/os/Handler;

    .line 380
    invoke-virtual {p1, v0, p4, p5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private a(Landroid/location/Location;)V
    .locals 8

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->a:Landroid/os/Handler;

    if-eqz v0, :cond_0

    const/16 v1, 0x11

    .line 395
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 402
    :cond_1
    :try_start_0
    new-instance v0, Lcom/amap/api/location/AMapLocation;

    invoke-direct {v0, p1}, Lcom/amap/api/location/AMapLocation;-><init>(Landroid/location/Location;)V

    .line 403
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    const-string v1, "network"

    .line 411
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setProvider(Ljava/lang/String;)V

    const/16 v1, 0xc

    .line 415
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setLocationType(I)V

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/k;->e:Z

    if-nez v1, :cond_3

    .line 416
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->z:Landroid/content/Context;

    .line 417
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/amap/api/col/3sl/k;->D:J

    sub-long/2addr v2, v4

    .line 418
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v4

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Lcom/autonavi/aps/amapapi/utils/b;->a(DD)Z

    move-result v4

    .line 417
    invoke-static {v1, v2, v3, v4}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;JZ)V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/k;->e:Z

    .line 422
    :cond_3
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/k;->e(Lcom/amap/api/location/AMapLocation;)V

    .line 424
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/k;->f(Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    .line 425
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/k;->a(Lcom/amap/api/location/AMapLocation;)V

    .line 426
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/k;->b(Lcom/amap/api/location/AMapLocation;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->o:Ljava/lang/Object;

    .line 427
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    sget-object v2, Lcom/amap/api/col/3sl/k;->y:Lcom/amap/api/location/AMapLocation;

    .line 428
    invoke-direct {p0, v0, v2}, Lcom/amap/api/col/3sl/k;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V

    .line 429
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 431
    :try_start_2
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    if-eqz v1, :cond_4

    .line 433
    invoke-virtual {p1}, Landroid/location/Location;->getTime()J

    move-result-wide v1

    iget-object p1, p0, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v3

    sub-long/2addr v1, v3

    iput-wide v1, p0, Lcom/amap/api/col/3sl/k;->m:J

    iget-object p1, p0, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    .line 434
    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)F

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/k;->n:F

    :cond_4
    iget-object p1, p0, Lcom/amap/api/col/3sl/k;->p:Ljava/lang/Object;

    .line 436
    monitor-enter p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 437
    :try_start_3
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->clone()Lcom/amap/api/location/AMapLocation;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    .line 438
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 p1, 0x0

    :try_start_4
    iput-object p1, p0, Lcom/amap/api/col/3sl/k;->A:Ljava/lang/String;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/k;->C:Z

    iput p1, p0, Lcom/amap/api/col/3sl/k;->B:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_5
    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :catchall_1
    move-exception p1

    :try_start_7
    const-string v1, "NetworkLocation"

    const-string v2, "onLocationChangedLast"

    .line 444
    invoke-static {p1, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 446
    :cond_5
    :goto_0
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/k;->c(Lcom/amap/api/location/AMapLocation;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    return-void

    :catchall_2
    move-exception p1

    .line 429
    :try_start_8
    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :try_start_9
    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    move-exception p1

    const-string v0, "NetworkLocation"

    const-string v1, "onLocationChanged"

    .line 448
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/k;I)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/k;->a(I)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/k;Landroid/location/Location;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/k;->a(Landroid/location/Location;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/k;Ljava/lang/String;)V
    .locals 0

    .line 35
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/k;->a(Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/amap/api/location/AMapLocation;)V
    .locals 3

    .line 555
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 559
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/k;->d:J

    sget-object v0, Lcom/amap/api/col/3sl/k;->l:Ljava/lang/Object;

    .line 560
    monitor-enter v0

    .line 561
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v1

    sput-wide v1, Lcom/amap/api/col/3sl/k;->k:J

    .line 562
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->clone()Lcom/amap/api/location/AMapLocation;

    move-result-object p1

    sput-object p1, Lcom/amap/api/col/3sl/k;->j:Lcom/amap/api/location/AMapLocation;

    .line 563
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget p1, p0, Lcom/amap/api/col/3sl/k;->E:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/amap/api/col/3sl/k;->E:I

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method private a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V
    .locals 2

    if-eqz p2, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 740
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 741
    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)F

    move-result v0

    iget v1, p0, Lcom/amap/api/col/3sl/k;->g:I

    int-to-float v1, v1

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    .line 743
    invoke-static {p1, p2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;

    :cond_0
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 2

    :try_start_0
    const-string v0, "network"

    .line 457
    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/k;->d:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method private static a(Landroid/location/LocationManager;)Z
    .locals 2

    :try_start_0
    sget-boolean v0, Lcom/amap/api/col/3sl/k;->t:Z

    if-eqz v0, :cond_0

    sget-boolean p0, Lcom/amap/api/col/3sl/k;->u:Z

    return p0

    .line 353
    :cond_0
    invoke-virtual {p0}, Landroid/location/LocationManager;->getAllProviders()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 354
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    const-string v0, "network"

    .line 355
    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    sput-boolean p0, Lcom/amap/api/col/3sl/k;->u:Z

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    sput-boolean p0, Lcom/amap/api/col/3sl/k;->u:Z

    :goto_0
    const/4 p0, 0x1

    sput-boolean p0, Lcom/amap/api/col/3sl/k;->t:Z

    sget-boolean p0, Lcom/amap/api/col/3sl/k;->u:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 362
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "NetworkLocation | hasProvider error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    sget-boolean p0, Lcom/amap/api/col/3sl/k;->u:Z

    return p0
.end method

.method private b(Lcom/amap/api/location/AMapLocation;)V
    .locals 7

    .line 572
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->a:Landroid/os/Handler;

    if-eqz v0, :cond_4

    .line 576
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iget-object v2, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 578
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v2

    const-wide/16 v4, 0x1f40

    cmp-long v6, v2, v4

    if-lez v6, :cond_1

    iget-wide v2, p0, Lcom/amap/api/col/3sl/k;->v:J

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v2

    sub-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-lez v4, :cond_4

    .line 580
    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "lat"

    .line 581
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v1, "lon"

    .line 582
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string v1, "radius"

    .line 583
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    const-string v1, "time"

    .line 584
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    .line 585
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 586
    invoke-virtual {v1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    const/16 v0, 0xe

    .line 587
    iput v0, v1, Landroid/os/Message;->what:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->o:Ljava/lang/Object;

    .line 588
    monitor-enter v0

    :try_start_0
    sget-object v2, Lcom/amap/api/col/3sl/k;->y:Lcom/amap/api/location/AMapLocation;

    if-nez v2, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/k;->a:Landroid/os/Handler;

    .line 592
    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    :cond_2
    sget-object v2, Lcom/amap/api/col/3sl/k;->y:Lcom/amap/api/location/AMapLocation;

    .line 594
    invoke-static {p1, v2}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)F

    move-result p1

    iget v2, p0, Lcom/amap/api/col/3sl/k;->h:I

    int-to-float v2, v2

    cmpl-float p1, p1, v2

    if-lez p1, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3sl/k;->a:Landroid/os/Handler;

    .line 597
    invoke-virtual {p1, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 600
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

.method private b(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    .line 899
    :try_start_0
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->b(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/k;->A:Ljava/lang/String;

    .line 900
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/j;->b(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    .line 902
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v3, 0x8

    if-lt v1, v3, :cond_0

    .line 904
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v1, v3, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->A:Ljava/lang/String;

    .line 905
    invoke-static {v1, p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move v0, p1

    :catchall_0
    :cond_0
    return v0
.end method

.method private c(Lcom/amap/api/location/AMapLocation;)V
    .locals 6

    .line 613
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    const/16 v1, 0xf

    if-ne v0, v1, :cond_0

    .line 614
    sget-object v0, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Battery_Saving:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 619
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Battery_Saving:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 620
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getDeviceModeDistanceFilter()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 621
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/k;->d(Lcom/amap/api/location/AMapLocation;)V

    return-void

    .line 624
    :cond_1
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/amap/api/col/3sl/k;->v:J

    sub-long/2addr v0, v2

    iget-object v2, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v2

    const-wide/16 v4, 0xc8

    sub-long/2addr v2, v4

    cmp-long v4, v0, v2

    if-ltz v4, :cond_2

    .line 625
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/k;->v:J

    .line 626
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/k;->d(Lcom/amap/api/location/AMapLocation;)V

    :cond_2
    return-void
.end method

.method private d()V
    .locals 15

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->b:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 270
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/k;->e()V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/k;->s:Z

    .line 272
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->z:Landroid/content/Context;

    .line 274
    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    :cond_1
    move-object v8, v1

    .line 276
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/amap/api/col/3sl/k;->D:J

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->b:Landroid/location/LocationManager;

    .line 277
    invoke-static {v1}, Lcom/amap/api/col/3sl/k;->a(Landroid/location/LocationManager;)Z

    move-result v1
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_6

    .line 286
    :try_start_1
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->a()J

    move-result-wide v1

    sget-wide v3, Lcom/amap/api/col/3sl/k;->q:J

    sub-long/2addr v1, v3

    const-wide/32 v3, 0xf731400

    cmp-long v5, v1, v3

    if-ltz v5, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->z:Landroid/content/Context;

    const-string v2, "WYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19MT0NBVElPTl9FWFRSQV9DT01NQU5EUw=="

    .line 287
    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/utils/j;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->b:Landroid/location/LocationManager;

    const-string v2, "gps"

    const-string v3, "force_xtra_injection"

    .line 288
    invoke-virtual {v1, v2, v3, v0}, Landroid/location/LocationManager;->sendExtraCommand(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Z

    .line 290
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->a()J

    move-result-wide v1

    sput-wide v1, Lcom/amap/api/col/3sl/k;->q:J

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->z:Landroid/content/Context;

    const-string v2, "pref"

    .line 291
    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "lagt"

    sget-wide v3, Lcom/amap/api/col/3sl/k;->q:J

    .line 292
    invoke-static {v1, v2, v3, v4}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;J)V

    .line 293
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/SharedPreferences$Editor;)V

    .line 295
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    goto :goto_0

    .line 297
    :cond_2
    new-instance v1, Ljava/lang/Exception;

    const-string v2, "n_alec"

    invoke-direct {v1, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    const-string v2, "OPENSDK_GL"

    const-string v3, "rlu_n_alec"

    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 302
    :try_start_2
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "GpsLocation | sendExtraCommand error: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    :cond_3
    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->x:Landroid/location/LocationListener;

    if-nez v1, :cond_4

    .line 305
    new-instance v1, Lcom/amap/api/col/3sl/k$a;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/k$a;-><init>(Lcom/amap/api/col/3sl/k;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/k;->x:Landroid/location/LocationListener;

    :cond_4
    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 308
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v1

    sget-object v2, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Battery_Saving:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 309
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->getDeviceModeDistanceFilter()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_5

    iget-object v2, p0, Lcom/amap/api/col/3sl/k;->b:Landroid/location/LocationManager;

    const-string v3, "network"

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 311
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v4

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->getDeviceModeDistanceFilter()F

    move-result v6

    iget-object v7, p0, Lcom/amap/api/col/3sl/k;->x:Landroid/location/LocationListener;

    .line 310
    invoke-virtual/range {v2 .. v8}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    goto :goto_1

    :cond_5
    iget-object v2, p0, Lcom/amap/api/col/3sl/k;->b:Landroid/location/LocationManager;

    const-string v3, "network"

    const-wide/16 v4, 0x384

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/amap/api/col/3sl/k;->x:Landroid/location/LocationListener;

    .line 314
    invoke-virtual/range {v2 .. v8}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;Landroid/os/Looper;)V

    :goto_1
    const/16 v10, 0x11

    const/16 v11, 0xd

    const-string v12, "no enough satellites#1401"

    iget-object v1, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 325
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->getHttpTimeOut()J

    move-result-wide v13

    move-object v9, p0

    .line 323
    invoke-direct/range {v9 .. v14}, Lcom/amap/api/col/3sl/k;->a(IILjava/lang/String;J)V

    return-void

    .line 327
    :cond_6
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    const/16 v3, 0x11

    const/16 v4, 0xd

    const-string v5, "no network provider#1402"

    const-wide/16 v6, 0x0

    move-object v2, p0

    .line 328
    invoke-direct/range {v2 .. v7}, Lcom/amap/api/col/3sl/k;->a(IILjava/lang/String;J)V
    :try_end_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    .line 340
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "NetworkLocation | requestLocationUpdates error: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    const-string v1, "NetworkLocation"

    const-string v2, "requestLocationUpdates part2"

    .line 341
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_0
    move-exception v1

    .line 333
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/k;->s:Z

    const/16 v2, 0x849

    .line 335
    invoke-static {v0, v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    const/16 v4, 0xf

    const/16 v5, 0xc

    .line 336
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 338
    invoke-virtual {v1}, Ljava/lang/SecurityException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#1201"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-wide/16 v7, 0x0

    move-object v3, p0

    .line 336
    invoke-direct/range {v3 .. v8}, Lcom/amap/api/col/3sl/k;->a(IILjava/lang/String;J)V

    return-void
.end method

.method private d(Lcom/amap/api/location/AMapLocation;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->a:Landroid/os/Handler;

    if-eqz v0, :cond_0

    .line 636
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 637
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    const/16 p1, 0xf

    .line 638
    iput p1, v0, Landroid/os/Message;->what:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/k;->a:Landroid/os/Handler;

    .line 639
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_0
    return-void
.end method

.method private e()V
    .locals 5

    .line 754
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    sget-wide v2, Lcom/amap/api/col/3sl/k;->k:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v4, v0, v2

    if-gtz v4, :cond_1

    sget-object v0, Lcom/amap/api/col/3sl/k;->j:Lcom/amap/api/location/AMapLocation;

    .line 755
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 756
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isMockEnable()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/amap/api/col/3sl/k;->j:Lcom/amap/api/location/AMapLocation;

    .line 757
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->isMock()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 760
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/k;->d:J

    sget-object v0, Lcom/amap/api/col/3sl/k;->j:Lcom/amap/api/location/AMapLocation;

    .line 761
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/k;->c(Lcom/amap/api/location/AMapLocation;)V

    :cond_1
    return-void
.end method

.method private e(Lcom/amap/api/location/AMapLocation;)V
    .locals 8

    const-string v0, "WGS84"

    const/4 v1, 0x0

    .line 652
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v2

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v4

    invoke-static {v2, v3, v4, v5}, Lcom/autonavi/aps/amapapi/utils/b;->a(DD)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 653
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3sl/k;->z:Landroid/content/Context;

    .line 654
    new-instance v3, Lcom/amap/api/location/DPoint;

    .line 655
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v4

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v6

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/amap/api/location/DPoint;-><init>(DD)V

    .line 654
    invoke-static {v2, v3}, Lcom/autonavi/aps/amapapi/utils/e;->a(Landroid/content/Context;Lcom/amap/api/location/DPoint;)Lcom/amap/api/location/DPoint;

    move-result-object v2

    .line 656
    invoke-virtual {v2}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Lcom/amap/api/location/AMapLocation;->setLatitude(D)V

    .line 657
    invoke-virtual {v2}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Lcom/amap/api/location/AMapLocation;->setLongitude(D)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 658
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v2

    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocation;->setOffset(Z)V

    const-string v2, "GCJ02"

    .line 660
    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocation;->setCoordType(Ljava/lang/String;)V

    return-void

    .line 662
    :cond_0
    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocation;->setOffset(Z)V

    .line 664
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setCoordType(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 667
    :catchall_0
    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocation;->setOffset(Z)V

    .line 669
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setCoordType(Ljava/lang/String;)V

    return-void
.end method

.method private f(Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;
    .locals 3

    .line 686
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    :cond_0
    iget v0, p0, Lcom/amap/api/col/3sl/k;->E:I

    const/4 v1, 0x3

    if-ge v0, v1, :cond_1

    return-object p1

    .line 695
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v2, 0x0

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_2

    .line 696
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_3

    .line 697
    :cond_2
    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocation;->setAccuracy(F)V

    .line 701
    :cond_3
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v0

    cmpg-float v0, v0, v2

    if-ltz v0, :cond_4

    .line 702
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_5

    .line 703
    :cond_4
    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocation;->setSpeed(F)V

    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->f:Lcom/autonavi/aps/amapapi/filters/a;

    .line 707
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/filters/a;->a(Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public final a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;)Lcom/amap/api/location/AMapLocation;
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p2

    iget-object v2, v1, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    if-nez v2, :cond_0

    return-object p1

    :cond_0
    iget-object v2, v1, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    .line 803
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->isMockEnable()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v2, v1, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    .line 804
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocation;->isMock()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object p1

    :cond_1
    iget-object v2, v1, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    .line 808
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v2

    if-nez v2, :cond_2

    return-object p1

    :cond_2
    iget-object v2, v1, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    .line 812
    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v2

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    cmpl-float v6, v2, v5

    if-nez v6, :cond_3

    iget-wide v6, v1, Lcom/amap/api/col/3sl/k;->m:J

    cmp-long v8, v6, v3

    if-lez v8, :cond_3

    const-wide/16 v8, 0x8

    cmp-long v10, v6, v8

    if-gez v10, :cond_3

    iget v8, v1, Lcom/amap/api/col/3sl/k;->n:F

    cmpl-float v9, v8, v5

    if-lez v9, :cond_3

    long-to-float v2, v6

    div-float v2, v8, v2

    :cond_3
    const/4 v6, 0x0

    const/4 v7, 0x2

    const-wide/16 v8, 0x7530

    if-eqz p1, :cond_8

    .line 824
    invoke-static/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 825
    invoke-virtual/range {p1 .. p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v10

    const/high16 v11, 0x43480000    # 200.0f

    const/high16 v12, 0x40a00000    # 5.0f

    cmpg-float v10, v10, v11

    if-gez v10, :cond_6

    iget v10, v1, Lcom/amap/api/col/3sl/k;->B:I

    const/4 v11, 0x1

    add-int/2addr v10, v11

    iput v10, v1, Lcom/amap/api/col/3sl/k;->B:I

    iget-object v13, v1, Lcom/amap/api/col/3sl/k;->A:Ljava/lang/String;

    if-nez v13, :cond_4

    if-lt v10, v7, :cond_4

    iput-boolean v11, v1, Lcom/amap/api/col/3sl/k;->C:Z

    :cond_4
    cmpl-float v2, v2, v12

    if-lez v2, :cond_5

    const-wide/16 v10, 0x2710

    goto :goto_0

    :cond_5
    const-wide/16 v10, 0x3a98

    goto :goto_0

    :cond_6
    iget-object v10, v1, Lcom/amap/api/col/3sl/k;->A:Ljava/lang/String;

    .line 839
    invoke-static {v10}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_7

    iput-boolean v6, v1, Lcom/amap/api/col/3sl/k;->C:Z

    iput v6, v1, Lcom/amap/api/col/3sl/k;->B:I

    :cond_7
    cmpl-float v2, v2, v12

    if-lez v2, :cond_8

    const-wide/16 v10, 0x4e20

    goto :goto_0

    :cond_8
    move-wide v10, v8

    .line 852
    :goto_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v12

    iget-wide v14, v1, Lcom/amap/api/col/3sl/k;->d:J

    sub-long/2addr v12, v14

    cmp-long v2, v12, v8

    if-lez v2, :cond_9

    return-object p1

    :cond_9
    cmp-long v2, v12, v10

    if-ltz v2, :cond_b

    iget-boolean v2, v1, Lcom/amap/api/col/3sl/k;->C:Z

    if-eqz v2, :cond_a

    .line 861
    invoke-direct {v1, v0}, Lcom/amap/api/col/3sl/k;->b(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    iget-object v0, v1, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    .line 862
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->clone()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    const/4 v2, 0x3

    .line 863
    invoke-virtual {v0, v2}, Lcom/amap/api/location/AMapLocation;->setTrustedLevel(I)V

    return-object v0

    :cond_a
    const/4 v0, 0x0

    iput-object v0, v1, Lcom/amap/api/col/3sl/k;->A:Ljava/lang/String;

    iput v6, v1, Lcom/amap/api/col/3sl/k;->B:I

    iget-object v2, v1, Lcom/amap/api/col/3sl/k;->p:Ljava/lang/Object;

    .line 869
    monitor-enter v2

    :try_start_0
    iput-object v0, v1, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    .line 871
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iput-wide v3, v1, Lcom/amap/api/col/3sl/k;->m:J

    iput v5, v1, Lcom/amap/api/col/3sl/k;->n:F

    return-object p1

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    :cond_b
    iget-object v2, v1, Lcom/amap/api/col/3sl/k;->A:Ljava/lang/String;

    if-nez v2, :cond_c

    iget v2, v1, Lcom/amap/api/col/3sl/k;->B:I

    if-lt v2, v7, :cond_c

    iput-object v0, v1, Lcom/amap/api/col/3sl/k;->A:Ljava/lang/String;

    :cond_c
    iget-object v0, v1, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    .line 881
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->clone()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    .line 882
    invoke-virtual {v0, v7}, Lcom/amap/api/location/AMapLocation;->setTrustedLevel(I)V

    return-object v0
.end method

.method public final a()V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->b:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/k;->x:Landroid/location/LocationListener;

    if-eqz v2, :cond_1

    .line 224
    invoke-virtual {v0, v2}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->x:Landroid/location/LocationListener;

    .line 225
    check-cast v0, Lcom/amap/api/col/3sl/k$a;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/k$a;->a()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/k;->x:Landroid/location/LocationListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->a:Landroid/os/Handler;

    if-eqz v0, :cond_2

    const/16 v2, 0x11

    .line 238
    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeMessages(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :catchall_1
    :cond_2
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/amap/api/col/3sl/k;->D:J

    iput-wide v2, p0, Lcom/amap/api/col/3sl/k;->v:J

    iput-wide v2, p0, Lcom/amap/api/col/3sl/k;->d:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/k;->E:I

    iput v0, p0, Lcom/amap/api/col/3sl/k;->w:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->f:Lcom/autonavi/aps/amapapi/filters/a;

    .line 247
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/filters/a;->a()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/k;->i:Lcom/amap/api/location/AMapLocation;

    iput-wide v2, p0, Lcom/amap/api/col/3sl/k;->m:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/k;->n:F

    iput-object v1, p0, Lcom/amap/api/col/3sl/k;->A:Ljava/lang/String;

    return-void
.end method

.method public final a(Landroid/os/Bundle;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 720
    :try_start_0
    const-class v0, Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v0, "I_MAX_GEO_DIS"

    .line 721
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/k;->g:I

    const-string v0, "I_MIN_GEO_DIS"

    .line 722
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/k;->h:I

    const-string v0, "loc"

    .line 723
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/amap/api/location/AMapLocation;

    .line 724
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAdCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->o:Ljava/lang/Object;

    .line 725
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    sput-object p1, Lcom/amap/api/col/3sl/k;->y:Lcom/amap/api/location/AMapLocation;

    .line 727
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

    const-string v0, "NetworkLocation"

    const-string v1, "setLastGeoLocation"

    .line 731
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final a(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 4

    iput-object p1, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez p1, :cond_0

    .line 170
    new-instance p1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {p1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/k;->z:Landroid/content/Context;

    const-string v0, "pref"

    const-string v1, "lagt"

    sget-wide v2, Lcom/amap/api/col/3sl/k;->q:J

    .line 176
    invoke-static {p1, v0, v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/i;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)J

    move-result-wide v0

    sput-wide v0, Lcom/amap/api/col/3sl/k;->q:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 180
    :catchall_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/k;->d()V

    return-void
.end method

.method public final b()Z
    .locals 6

    iget-object v0, p0, Lcom/amap/api/col/3sl/k;->c:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 770
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 773
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/amap/api/col/3sl/k;->d:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0x493e0

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_1
    :goto_0
    return v1
.end method

.method public final c()Z
    .locals 5

    .line 916
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/amap/api/col/3sl/k;->d:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0xaf0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

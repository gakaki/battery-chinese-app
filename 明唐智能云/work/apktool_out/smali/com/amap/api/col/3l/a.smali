.class public final Lcom/amap/api/col/3l/a;
.super Ljava/lang/Object;
.source "GeoFenceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/a$c;,
        Lcom/amap/api/col/3l/a$a;,
        Lcom/amap/api/col/3l/a$b;
    }
.end annotation


# static fields
.field private static A:Z = false


# instance fields
.field a:Lcom/autonavi/aps/amapapi/utils/g;

.field b:Landroid/content/Context;

.field c:Landroid/app/PendingIntent;

.field d:Ljava/lang/String;

.field e:Lcom/amap/api/fence/GeoFenceListener;

.field volatile f:I

.field g:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/fence/GeoFence;",
            ">;"
        }
    .end annotation
.end field

.field h:Lcom/amap/api/col/3l/a$c;

.field i:Ljava/lang/Object;

.field j:Ljava/lang/Object;

.field k:Lcom/amap/api/col/3l/a$a;

.field l:Lcom/amap/api/col/3l/a$b;

.field volatile m:Z

.field volatile n:Z

.field volatile o:Z

.field p:Lcom/amap/api/col/3l/b;

.field q:Lcom/amap/api/col/3l/c;

.field r:Lcom/amap/api/location/AMapLocationClient;

.field volatile s:Lcom/amap/api/location/AMapLocation;

.field t:J

.field u:Lcom/amap/api/location/AMapLocationClientOption;

.field v:I

.field w:Lcom/amap/api/location/AMapLocationListener;

.field final x:I

.field volatile y:Z

.field private z:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 349
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 286
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->a:Lcom/autonavi/aps/amapapi/utils/g;

    .line 288
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    .line 289
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    .line 290
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->d:Ljava/lang/String;

    .line 291
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->e:Lcom/amap/api/fence/GeoFenceListener;

    .line 292
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->z:Ljava/lang/Object;

    const/4 v1, 0x1

    .line 296
    iput v1, p0, Lcom/amap/api/col/3l/a;->f:I

    .line 303
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    .line 308
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->h:Lcom/amap/api/col/3l/a$c;

    .line 310
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->i:Ljava/lang/Object;

    .line 311
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->j:Ljava/lang/Object;

    .line 316
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->k:Lcom/amap/api/col/3l/a$a;

    .line 321
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->l:Lcom/amap/api/col/3l/a$b;

    const/4 v1, 0x0

    .line 326
    iput-boolean v1, p0, Lcom/amap/api/col/3l/a;->m:Z

    .line 332
    iput-boolean v1, p0, Lcom/amap/api/col/3l/a;->n:Z

    .line 335
    iput-boolean v1, p0, Lcom/amap/api/col/3l/a;->o:Z

    .line 337
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->p:Lcom/amap/api/col/3l/b;

    .line 338
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->q:Lcom/amap/api/col/3l/c;

    .line 339
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    .line 340
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->s:Lcom/amap/api/location/AMapLocation;

    const-wide/16 v2, 0x0

    .line 341
    iput-wide v2, p0, Lcom/amap/api/col/3l/a;->t:J

    .line 342
    iput-object v0, p0, Lcom/amap/api/col/3l/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2240
    iput v1, p0, Lcom/amap/api/col/3l/a;->v:I

    .line 2242
    new-instance v0, Lcom/amap/api/col/3l/a$1;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3l/a$1;-><init>(Lcom/amap/api/col/3l/a;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/a;->w:Lcom/amap/api/location/AMapLocationListener;

    const/4 v0, 0x3

    .line 2463
    iput v0, p0, Lcom/amap/api/col/3l/a;->x:I

    .line 2703
    iput-boolean v1, p0, Lcom/amap/api/col/3l/a;->y:Z

    .line 354
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    .line 359
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->j()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManger"

    const-string v1, "<init>"

    .line 361
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Lcom/amap/api/location/AMapLocation;Ljava/util/List;)F
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/location/AMapLocation;",
            "Ljava/util/List<",
            "Lcom/amap/api/fence/GeoFence;",
            ">;)F"
        }
    .end annotation

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    if-eqz p0, :cond_3

    .line 2356
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v1

    if-nez v1, :cond_3

    if-eqz p1, :cond_3

    .line 2357
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 2358
    new-instance v1, Lcom/amap/api/location/DPoint;

    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v2

    .line 2359
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v4

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/location/DPoint;-><init>(DD)V

    .line 2360
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/amap/api/fence/GeoFence;

    .line 2361
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->isAble()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2364
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getCenter()Lcom/amap/api/location/DPoint;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/DPoint;Lcom/amap/api/location/DPoint;)F

    move-result v2

    .line 2365
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getMinDis2Center()F

    move-result v3

    cmpl-float v3, v2, v3

    if-lez v3, :cond_1

    .line 2366
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getMaxDis2Center()F

    move-result v3

    cmpg-float v3, v2, v3

    if-gez v3, :cond_1

    const/4 p0, 0x0

    return p0

    .line 2370
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getMaxDis2Center()F

    move-result v3

    cmpl-float v3, v2, v3

    if-lez v3, :cond_2

    .line 2372
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getMaxDis2Center()F

    move-result v3

    sub-float v3, v2, v3

    .line 2371
    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 2375
    :cond_2
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getMinDis2Center()F

    move-result v3

    cmpg-float v3, v2, v3

    if-gez v3, :cond_0

    .line 2377
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getMinDis2Center()F

    move-result p1

    sub-float/2addr p1, v2

    .line 2376
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    move v0, p1

    goto :goto_0

    :cond_3
    return v0
.end method

.method static a(Lcom/amap/api/location/DPoint;Ljava/util/List;)F
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/location/DPoint;",
            "Ljava/util/List<",
            "Lcom/amap/api/location/DPoint;",
            ">;)F"
        }
    .end annotation

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 2402
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2403
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/DPoint;

    .line 2404
    invoke-static {p0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/DPoint;Lcom/amap/api/location/DPoint;)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_0

    :cond_0
    return v0
.end method

.method private a(Ljava/util/List;)I
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/fence/GeoFence;",
            ">;)I"
        }
    .end annotation

    const/16 v0, 0x8

    const/4 v1, 0x0

    .line 1658
    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    if-nez v2, :cond_0

    .line 1659
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    .line 1661
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/fence/GeoFence;

    .line 1662
    invoke-direct {p0, v2}, Lcom/amap/api/col/3l/a;->c(Lcom/amap/api/fence/GeoFence;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :catchall_0
    move-exception p1

    const-string v2, "GeoFenceManager"

    const-string v3, "addGeoFenceList"

    .line 1669
    invoke-static {p1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1671
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    invoke-static {v2, v0, p1, v1}, Lcom/amap/api/col/3l/a;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    :goto_1
    return v0
.end method

.method private static a(Lcom/amap/api/fence/GeoFence;Ljava/lang/String;Ljava/lang/String;II)Landroid/os/Bundle;
    .locals 2

    .line 1900
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const-string v1, "fenceid"

    .line 1901
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "customId"

    .line 1903
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "event"

    .line 1905
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "location_errorcode"

    .line 1906
    invoke-virtual {v0, p1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "fence"

    .line 1907
    invoke-virtual {v0, p1, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    return-object v0
.end method

.method private a(Landroid/os/Bundle;Z)Lcom/amap/api/fence/GeoFence;
    .locals 5

    .line 932
    new-instance v0, Lcom/amap/api/fence/GeoFence;

    invoke-direct {v0}, Lcom/amap/api/fence/GeoFence;-><init>()V

    .line 933
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 934
    new-instance v2, Lcom/amap/api/location/DPoint;

    invoke-direct {v2}, Lcom/amap/api/location/DPoint;-><init>()V

    if-eqz p2, :cond_1

    const/4 p2, 0x1

    .line 936
    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setType(I)V

    const-string p2, "pointList"

    .line 937
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 939
    invoke-static {v1}, Lcom/amap/api/col/3l/a;->b(Ljava/util/List;)Lcom/amap/api/location/DPoint;

    move-result-object v2

    .line 941
    :cond_0
    invoke-static {v2, v1}, Lcom/amap/api/col/3l/a;->b(Lcom/amap/api/location/DPoint;Ljava/util/List;)F

    move-result p2

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setMaxDis2Center(F)V

    .line 942
    invoke-static {v2, v1}, Lcom/amap/api/col/3l/a;->a(Lcom/amap/api/location/DPoint;Ljava/util/List;)F

    move-result p2

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setMinDis2Center(F)V

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    .line 944
    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setType(I)V

    const-string p2, "centerPoint"

    .line 945
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lcom/amap/api/location/DPoint;

    if-eqz v2, :cond_2

    .line 947
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    const/high16 p2, 0x447a0000    # 1000.0f

    const-string v3, "fenceRadius"

    .line 949
    invoke-virtual {p1, v3, p2}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v3

    const/4 v4, 0x0

    cmpg-float v4, v3, v4

    if-gtz v4, :cond_3

    goto :goto_0

    :cond_3
    move p2, v3

    .line 953
    :goto_0
    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setRadius(F)V

    .line 954
    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setMinDis2Center(F)V

    .line 955
    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setMaxDis2Center(F)V

    .line 958
    :goto_1
    iget p2, p0, Lcom/amap/api/col/3l/a;->f:I

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setActivatesAction(I)V

    const-string p2, "customId"

    .line 959
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->setCustomId(Ljava/lang/String;)V

    .line 960
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 961
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 962
    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->setPointList(Ljava/util/List;)V

    .line 963
    invoke-virtual {v0, v2}, Lcom/amap/api/fence/GeoFence;->setCenter(Lcom/amap/api/location/DPoint;)V

    .line 964
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->d:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->setPendingIntentAction(Ljava/lang/String;)V

    const-wide/16 p1, -0x1

    .line 965
    invoke-virtual {v0, p1, p2}, Lcom/amap/api/fence/GeoFence;->setExpiration(J)V

    .line 966
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->setPendingIntent(Landroid/app/PendingIntent;)V

    .line 967
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/amap/api/col/3l/c;->a()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->setFenceId(Ljava/lang/String;)V

    .line 969
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->a:Lcom/autonavi/aps/amapapi/utils/g;

    if-eqz p1, :cond_4

    .line 970
    iget-object p2, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    const/4 v1, 0x2

    invoke-virtual {p1, p2, v1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;I)V

    :cond_4
    return-object v0
.end method

.method static varargs a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .locals 4

    .line 2684
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "===========================================\n"

    .line 2685
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2686
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "              "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "                "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, "-------------------------------------------\n"

    .line 2687
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2688
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v2, "errorCode:"

    invoke-virtual {v2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2689
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u9519\u8bef\u4fe1\u606f:"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2690
    array-length p1, p3

    if-lez p1, :cond_0

    .line 2691
    array-length p1, p3

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_0

    aget-object v2, p3, p2

    .line 2692
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 2695
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2696
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "fenceErrLog"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static a(ILjava/lang/String;Ljava/lang/String;Lcom/amap/api/location/DPoint;)Z
    .locals 5

    .line 1181
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    return v0

    :cond_0
    const/4 p1, 0x1

    if-eq p0, p1, :cond_4

    const/4 p2, 0x2

    if-eq p0, p2, :cond_1

    goto :goto_0

    :cond_1
    if-nez p3, :cond_2

    goto :goto_1

    .line 1194
    :cond_2
    invoke-virtual {p3}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v1

    const-wide v3, 0x4056800000000000L    # 90.0

    cmpl-double p0, v1, v3

    if-gtz p0, :cond_3

    .line 1195
    invoke-virtual {p3}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v1

    const-wide v3, -0x3fa9800000000000L    # -90.0

    cmpg-double p0, v1, v3

    if-ltz p0, :cond_3

    .line 1196
    invoke-virtual {p3}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v1

    const-wide v3, 0x4066800000000000L    # 180.0

    cmpl-double p0, v1, v3

    if-gtz p0, :cond_3

    .line 1197
    invoke-virtual {p3}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v1

    const-wide v3, -0x3f99800000000000L    # -180.0

    cmpg-double p0, v1, v3

    if-gez p0, :cond_5

    .line 1198
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u7ecf\u7eac\u5ea6\u9519\u8bef\uff0c\u4f20\u5165\u7684\u7eac\u5ea6\uff1a"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1199
    invoke-virtual {p3}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p1, "\u4f20\u5165\u7684\u7ecf\u5ea6:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1201
    invoke-virtual {p3}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array p1, v0, [Ljava/lang/String;

    const-string p2, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    .line 1198
    invoke-static {p2, v0, p0, p1}, Lcom/amap/api/col/3l/a;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    .line 1186
    :cond_4
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_5

    goto :goto_1

    :cond_5
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static a(Lcom/amap/api/fence/GeoFence;I)Z
    .locals 4

    and-int/lit8 v0, p1, 0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    .line 2591
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result v0

    if-ne v0, v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :catchall_0
    move-exception p0

    goto :goto_1

    :cond_0
    :goto_0
    and-int/lit8 v0, p1, 0x2

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    .line 2597
    invoke-virtual {p0}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result v0

    if-ne v0, v3, :cond_1

    const/4 v2, 0x1

    :cond_1
    const/4 v0, 0x4

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_2

    .line 2603
    invoke-virtual {p0}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x3

    if-ne p0, p1, :cond_2

    goto :goto_2

    :goto_1
    const-string p1, "Utils"

    const-string v0, "remindStatus"

    .line 2608
    invoke-static {p0, p1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_2
    move v1, v2

    :goto_2
    move v2, v1

    :goto_3
    return v2
.end method

.method private static a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/fence/GeoFence;)Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2496
    :try_start_0
    invoke-static {p0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v2

    if-eqz v2, :cond_4

    if-eqz p1, :cond_4

    .line 2497
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getPointList()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 2498
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getPointList()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 2499
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getType()I

    move-result v2

    if-eqz v2, :cond_3

    if-eq v2, v0, :cond_0

    const/4 v3, 0x2

    if-eq v2, v3, :cond_3

    const/4 v3, 0x3

    if-eq v2, v3, :cond_0

    goto :goto_1

    .line 2511
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getPointList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_1
    :goto_0
    :try_start_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    .line 2512
    invoke-static {p0, v2}, Lcom/amap/api/col/3l/a;->b(Lcom/amap/api/location/AMapLocation;Ljava/util/List;)Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    move v0, v1

    goto :goto_3

    :catchall_0
    move-exception p0

    move v0, v1

    goto :goto_2

    .line 2503
    :cond_3
    :try_start_2
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getCenter()Lcom/amap/api/location/DPoint;

    move-result-object v2

    .line 2504
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getRadius()F

    move-result p1

    .line 2502
    invoke-static {p0, v2, p1}, Lcom/amap/api/col/3l/a;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/DPoint;F)Z

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz p0, :cond_4

    goto :goto_3

    :cond_4
    :goto_1
    const/4 v0, 0x0

    goto :goto_3

    :catchall_1
    move-exception p0

    const/4 v0, 0x0

    :goto_2
    const-string p1, "Utils"

    const-string v1, "isInGeoFence"

    .line 2523
    invoke-static {p0, p1, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    return v0
.end method

.method private static a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/DPoint;F)Z
    .locals 5

    const/4 v0, 0x4

    new-array v0, v0, [D

    .line 2452
    invoke-virtual {p1}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v1

    const/4 v3, 0x0

    aput-wide v1, v0, v3

    .line 2453
    invoke-virtual {p1}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v1

    const/4 p1, 0x1

    aput-wide v1, v0, p1

    .line 2454
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v1

    const/4 v4, 0x2

    aput-wide v1, v0, v4

    .line 2455
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v1

    const/4 p0, 0x3

    aput-wide v1, v0, p0

    .line 2456
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a([D)F

    move-result p0

    cmpg-float p0, p0, p2

    if-gtz p0, :cond_0

    const/4 v3, 0x1

    :cond_0
    return v3
.end method

.method static b(Lcom/amap/api/location/DPoint;Ljava/util/List;)F
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/location/DPoint;",
            "Ljava/util/List<",
            "Lcom/amap/api/location/DPoint;",
            ">;)F"
        }
    .end annotation

    const/4 v0, 0x1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 2425
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2426
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/DPoint;

    .line 2427
    invoke-static {p0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/DPoint;Lcom/amap/api/location/DPoint;)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    goto :goto_0

    :cond_0
    return v0
.end method

.method private static b(Ljava/util/List;)Lcom/amap/api/location/DPoint;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/location/DPoint;",
            ">;)",
            "Lcom/amap/api/location/DPoint;"
        }
    .end annotation

    .line 2317
    new-instance v0, Lcom/amap/api/location/DPoint;

    invoke-direct {v0}, Lcom/amap/api/location/DPoint;-><init>()V

    if-eqz p0, :cond_1

    .line 2322
    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const-wide/16 v2, 0x0

    move-wide v4, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/amap/api/location/DPoint;

    .line 2323
    invoke-virtual {v6}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v7

    add-double/2addr v2, v7

    .line 2324
    invoke-virtual {v6}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v6

    add-double/2addr v4, v6

    goto :goto_0

    .line 2327
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    int-to-double v6, v1

    div-double/2addr v2, v6

    .line 2326
    invoke-static {v2, v3}, Lcom/autonavi/aps/amapapi/utils/i;->b(D)D

    move-result-wide v1

    .line 2329
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    int-to-double v6, p0

    div-double/2addr v4, v6

    .line 2328
    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/utils/i;->b(D)D

    move-result-wide v3

    .line 2330
    new-instance p0, Lcom/amap/api/location/DPoint;

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/amap/api/location/DPoint;-><init>(DD)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    goto :goto_1

    :catchall_0
    move-exception p0

    const-string v1, "GeoFenceUtil"

    const-string v2, "getPolygonCenter"

    .line 2333
    invoke-static {p0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_1
    return-object v0
.end method

.method private b(ILandroid/os/Bundle;)V
    .locals 24

    move-object/from16 v1, p0

    move/from16 v0, p1

    move-object/from16 v2, p2

    const-string v3, "customId"

    const-string v4, "errorCode"

    .line 1222
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 1227
    :try_start_0
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    if-eqz v2, :cond_b

    .line 1228
    invoke-virtual/range {p2 .. p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_b

    .line 1230
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 1232
    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "keyWords"

    .line 1233
    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "city"

    .line 1234
    invoke-virtual {v2, v14}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v19

    const-string v14, "poiType"

    .line 1235
    invoke-virtual {v2, v14}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v14, "centerPoint"

    .line 1236
    invoke-virtual {v2, v14}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v14

    check-cast v14, Lcom/amap/api/location/DPoint;

    const-string v6, "searchSize"

    const/16 v10, 0xa

    .line 1237
    invoke-virtual {v2, v6, v10}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    const-string v10, "aroundRadius"

    const v7, 0x453b8000    # 3000.0f

    .line 1238
    invoke-virtual {v2, v10, v7}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v2

    .line 1241
    invoke-static {v0, v13, v15, v14}, Lcom/amap/api/col/3l/a;->a(ILjava/lang/String;Ljava/lang/String;Lcom/amap/api/location/DPoint;)Z

    move-result v7

    if-eqz v7, :cond_9

    .line 1243
    new-instance v7, Landroid/os/Bundle;

    invoke-direct {v7}, Landroid/os/Bundle;-><init>()V

    .line 1244
    invoke-virtual {v7, v3, v12}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v10, "pendingIntentAction"

    .line 1245
    iget-object v9, v1, Lcom/amap/api/col/3l/a;->d:Ljava/lang/String;

    invoke-virtual {v7, v10, v9}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v9, "expiration"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move-object v10, v3

    move-object/from16 v23, v4

    const-wide/16 v3, -0x1

    .line 1247
    :try_start_1
    invoke-virtual {v7, v9, v3, v4}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string v3, "activatesAction"

    .line 1248
    iget v4, v1, Lcom/amap/api/col/3l/a;->f:I

    invoke-virtual {v7, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v3, "fenceRadius"

    const/4 v9, 0x2

    const/4 v4, 0x1

    if-eq v0, v4, :cond_2

    if-eq v0, v9, :cond_1

    const/4 v4, 0x3

    if-eq v0, v4, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    .line 1270
    :cond_0
    :try_start_2
    iget-object v2, v1, Lcom/amap/api/col/3l/a;->p:Lcom/amap/api/col/3l/b;

    iget-object v3, v1, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    const-string v4, "http://restsdk.amap.com/v3/config/district?"

    invoke-virtual {v2, v3, v4, v13}, Lcom/amap/api/col/3l/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    .line 1259
    :cond_1
    invoke-virtual {v14}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v16

    .line 1258
    invoke-static/range {v16 .. v17}, Lcom/autonavi/aps/amapapi/utils/i;->b(D)D

    move-result-wide v16

    .line 1261
    invoke-virtual {v14}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v18

    .line 1260
    invoke-static/range {v18 .. v19}, Lcom/autonavi/aps/amapapi/utils/i;->b(D)D

    move-result-wide v18

    .line 1262
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Float;->intValue()I

    move-result v2

    const/high16 v4, 0x43480000    # 200.0f

    .line 1263
    invoke-virtual {v7, v3, v4}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 1264
    iget-object v14, v1, Lcom/amap/api/col/3l/a;->p:Lcom/amap/api/col/3l/b;

    iget-object v3, v1, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    const-string v4, "http://restsdk.amap.com/v3/place/around?"

    .line 1266
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v16 .. v17}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v20

    .line 1267
    invoke-static/range {v18 .. v19}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v21

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v22

    move-object v2, v15

    move-object v15, v3

    move-object/from16 v16, v4

    move-object/from16 v17, v13

    move-object/from16 v18, v2

    move-object/from16 v19, v6

    .line 1264
    invoke-virtual/range {v14 .. v22}, Lcom/amap/api/col/3l/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_2
    move-object v2, v15

    const/high16 v4, 0x447a0000    # 1000.0f

    .line 1252
    invoke-virtual {v7, v3, v4}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    .line 1253
    iget-object v14, v1, Lcom/amap/api/col/3l/a;->p:Lcom/amap/api/col/3l/b;

    iget-object v15, v1, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    const-string v16, "http://restsdk.amap.com/v3/place/text?"

    .line 1255
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v17, v13

    move-object/from16 v18, v2

    .line 1253
    invoke-virtual/range {v14 .. v20}, Lcom/amap/api/col/3l/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_8

    const/4 v3, 0x1

    if-ne v3, v0, :cond_3

    .line 1279
    invoke-static {v2, v11, v7}, Lcom/amap/api/col/3l/c;->a(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I

    move-result v3

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    if-ne v9, v0, :cond_4

    .line 1283
    invoke-static {v2, v11, v7}, Lcom/amap/api/col/3l/c;->b(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I

    move-result v3

    :cond_4
    const/4 v4, 0x3

    if-ne v4, v0, :cond_5

    .line 1287
    iget-object v0, v1, Lcom/amap/api/col/3l/a;->q:Lcom/amap/api/col/3l/c;

    invoke-virtual {v0, v2, v11, v7}, Lcom/amap/api/col/3l/c;->c(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I

    move-result v3

    :cond_5
    const/16 v0, 0x2710

    if-ne v3, v0, :cond_7

    .line 1290
    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 v0, 0x10

    const/16 v6, 0x10

    goto :goto_2

    .line 1293
    :cond_6
    invoke-direct {v1, v11}, Lcom/amap/api/col/3l/a;->a(Ljava/util/List;)I

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v6, :cond_a

    .line 1295
    :try_start_3
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    .line 1299
    :cond_7
    :try_start_4
    invoke-static {v3}, Lcom/amap/api/col/3l/a;->d(I)I

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    move v6, v0

    goto :goto_2

    :cond_8
    const/4 v6, 0x4

    goto :goto_2

    :catchall_0
    move-exception v0

    move-object/from16 v2, v23

    goto :goto_4

    :cond_9
    move-object v10, v3

    move-object/from16 v23, v4

    const/4 v3, 0x1

    const/4 v6, 0x1

    .line 1308
    :cond_a
    :goto_2
    :try_start_5
    invoke-virtual {v5, v10, v12}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "resultList"

    .line 1309
    invoke-virtual {v5, v0, v8}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    move v9, v6

    move-object/from16 v2, v23

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object/from16 v2, v23

    goto :goto_5

    :cond_b
    move-object/from16 v23, v4

    const/4 v3, 0x1

    move-object/from16 v2, v23

    const/4 v9, 0x1

    .line 1326
    :goto_3
    invoke-virtual {v5, v2, v9}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/16 v2, 0x3e8

    .line 1327
    invoke-virtual {v1, v2, v5}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;)V

    return-void

    :catchall_2
    move-exception v0

    move-object v2, v4

    :goto_4
    const/4 v6, 0x0

    :goto_5
    :try_start_6
    const-string v3, "GeoFenceManager"

    const-string v4, "doAddGeoFenceNearby"

    .line 1323
    invoke-static {v0, v3, v4}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    const/16 v0, 0x8

    .line 1326
    invoke-virtual {v5, v2, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/16 v3, 0x3e8

    .line 1327
    invoke-virtual {v1, v3, v5}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;)V

    return-void

    :catchall_3
    move-exception v0

    const/16 v3, 0x3e8

    .line 1326
    invoke-virtual {v5, v2, v6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1327
    invoke-virtual {v1, v3, v5}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;)V

    .line 1328
    throw v0
.end method

.method private static b(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/fence/GeoFence;)Z
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2540
    :try_start_0
    invoke-static {p0, p1}, Lcom/amap/api/col/3l/a;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/fence/GeoFence;)Z

    move-result p0

    const-wide/16 v2, -0x1

    if-eqz p0, :cond_1

    .line 2543
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getEnterTime()J

    move-result-wide v4

    cmp-long p0, v4, v2

    if-nez p0, :cond_0

    .line 2546
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result p0

    if-eq p0, v0, :cond_2

    .line 2547
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v2

    invoke-virtual {p1, v2, v3}, Lcom/amap/api/fence/GeoFence;->setEnterTime(J)V

    .line 2548
    invoke-virtual {p1, v0}, Lcom/amap/api/fence/GeoFence;->setStatus(I)V

    goto :goto_1

    .line 2554
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result p0

    const/4 v2, 0x3

    if-eq p0, v2, :cond_2

    .line 2555
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v3

    .line 2556
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getEnterTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/32 v5, 0x927c0

    cmp-long p0, v3, v5

    if-lez p0, :cond_2

    .line 2557
    invoke-virtual {p1, v2}, Lcom/amap/api/fence/GeoFence;->setStatus(I)V

    goto :goto_1

    .line 2564
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x2

    if-eq p0, v4, :cond_2

    .line 2566
    :try_start_1
    invoke-virtual {p1, v4}, Lcom/amap/api/fence/GeoFence;->setStatus(I)V

    .line 2568
    invoke-virtual {p1, v2, v3}, Lcom/amap/api/fence/GeoFence;->setEnterTime(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    :catchall_1
    move-exception p0

    const/4 v0, 0x0

    :goto_0
    const-string p1, "Utils"

    const-string v1, "isFenceStatusChanged"

    .line 2572
    invoke-static {p0, p1, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    return v0
.end method

.method private static b(Lcom/amap/api/location/AMapLocation;Ljava/util/List;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/amap/api/location/AMapLocation;",
            "Ljava/util/List<",
            "Lcom/amap/api/location/DPoint;",
            ">;)Z"
        }
    .end annotation

    .line 2475
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 2479
    :cond_0
    new-instance v0, Lcom/amap/api/location/DPoint;

    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v1

    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/location/DPoint;-><init>(DD)V

    .line 2480
    invoke-static {v0, p1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/DPoint;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method private c(Lcom/amap/api/fence/GeoFence;)I
    .locals 4

    const/16 v0, 0x8

    const/4 v1, 0x0

    .line 1623
    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    if-nez v2, :cond_0

    .line 1624
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    .line 1626
    :cond_0
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1627
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    const/16 v0, 0x11

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v2, "GeoFenceManager"

    const-string v3, "addGeoFence2List"

    .line 1636
    invoke-static {p1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1638
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    invoke-static {v2, v0, p1, v1}, Lcom/amap/api/col/3l/a;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    :goto_0
    return v0
.end method

.method private static d(I)I
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x4

    const/4 v2, 0x7

    const/4 v3, 0x1

    const/16 v4, 0x8

    if-eq p0, v3, :cond_0

    if-eq p0, v2, :cond_0

    if-eq p0, v1, :cond_0

    const/4 v5, 0x5

    if-eq p0, v5, :cond_0

    const/16 v5, 0x10

    if-eq p0, v5, :cond_0

    const/16 v5, 0x11

    if-eq p0, v5, :cond_0

    packed-switch p0, :pswitch_data_0

    packed-switch p0, :pswitch_data_1

    :pswitch_0
    const/16 p0, 0x8

    goto :goto_0

    :pswitch_1
    const/4 p0, 0x1

    goto :goto_0

    :pswitch_2
    const/4 p0, 0x4

    goto :goto_0

    :pswitch_3
    const/4 p0, 0x7

    goto :goto_0

    :pswitch_4
    const/4 p0, 0x0

    :cond_0
    :goto_0
    if-eqz p0, :cond_1

    .line 2668
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "searchErrCode is "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    invoke-static {v2, p0, v1, v0}, Lcom/amap/api/col/3l/a;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    :cond_1
    return p0

    nop

    :pswitch_data_0
    .packed-switch 0x2710
        :pswitch_4
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x4e20
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private d(Lcom/amap/api/fence/GeoFence;)V
    .locals 2

    .line 2059
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "geoFence"

    .line 2060
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const/16 p1, 0x3e9

    .line 2061
    invoke-virtual {p0, p1, v0}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;)V

    return-void
.end method

.method private j()V
    .locals 4

    const-string v0, "GeoFenceManger"

    .line 371
    iget-boolean v1, p0, Lcom/amap/api/col/3l/a;->o:Z

    const/4 v2, 0x1

    if-nez v1, :cond_0

    .line 372
    iput-boolean v2, p0, Lcom/amap/api/col/3l/a;->o:Z

    .line 374
    :cond_0
    iget-boolean v1, p0, Lcom/amap/api/col/3l/a;->n:Z

    if-eqz v1, :cond_1

    return-void

    .line 381
    :cond_1
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-nez v1, :cond_2

    .line 382
    new-instance v1, Lcom/amap/api/col/3l/a$c;

    iget-object v3, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, p0, v3}, Lcom/amap/api/col/3l/a$c;-><init>(Lcom/amap/api/col/3l/a;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->h:Lcom/amap/api/col/3l/a$c;

    goto :goto_0

    .line 384
    :cond_2
    new-instance v1, Lcom/amap/api/col/3l/a$c;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3l/a$c;-><init>(Lcom/amap/api/col/3l/a;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->h:Lcom/amap/api/col/3l/a$c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v3, "init 1"

    .line 390
    invoke-static {v1, v0, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 400
    :goto_0
    :try_start_1
    new-instance v1, Lcom/amap/api/col/3l/a$b;

    const-string v3, "fenceActionThread"

    invoke-direct {v1, v3}, Lcom/amap/api/col/3l/a$b;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->l:Lcom/amap/api/col/3l/a$b;

    const/4 v3, 0x5

    .line 401
    invoke-virtual {v1, v3}, Lcom/amap/api/col/3l/a$b;->setPriority(I)V

    .line 402
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->l:Lcom/amap/api/col/3l/a$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/a$b;->start()V

    .line 403
    new-instance v1, Lcom/amap/api/col/3l/a$a;

    iget-object v3, p0, Lcom/amap/api/col/3l/a;->l:Lcom/amap/api/col/3l/a$b;

    invoke-virtual {v3}, Lcom/amap/api/col/3l/a$b;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, p0, v3}, Lcom/amap/api/col/3l/a$a;-><init>(Lcom/amap/api/col/3l/a;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->k:Lcom/amap/api/col/3l/a$a;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    const-string v3, "init 2"

    .line 408
    invoke-static {v1, v0, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 415
    :goto_1
    :try_start_2
    new-instance v1, Lcom/amap/api/col/3l/b;

    iget-object v3, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    invoke-direct {v1, v3}, Lcom/amap/api/col/3l/b;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->p:Lcom/amap/api/col/3l/b;

    .line 416
    new-instance v1, Lcom/amap/api/col/3l/c;

    invoke-direct {v1}, Lcom/amap/api/col/3l/c;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->q:Lcom/amap/api/col/3l/c;

    .line 417
    new-instance v1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    .line 418
    new-instance v1, Lcom/amap/api/location/AMapLocationClient;

    iget-object v3, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    invoke-direct {v1, v3}, Lcom/amap/api/location/AMapLocationClient;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    .line 419
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationCacheEnable(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 420
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/amap/api/location/AMapLocationClientOption;->setNeedAddress(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 421
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    iget-object v3, p0, Lcom/amap/api/col/3l/a;->w:Lcom/amap/api/location/AMapLocationListener;

    invoke-virtual {v1, v3}, Lcom/amap/api/location/AMapLocationClient;->setLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    .line 423
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->a:Lcom/autonavi/aps/amapapi/utils/g;

    if-nez v1, :cond_3

    .line 424
    new-instance v1, Lcom/autonavi/aps/amapapi/utils/g;

    invoke-direct {v1}, Lcom/autonavi/aps/amapapi/utils/g;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->a:Lcom/autonavi/aps/amapapi/utils/g;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    const-string v3, "initBase"

    .line 431
    invoke-static {v1, v0, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 435
    :cond_3
    :goto_2
    iput-boolean v2, p0, Lcom/amap/api/col/3l/a;->n:Z

    .line 439
    :try_start_3
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->d:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    if-nez v1, :cond_4

    .line 441
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->d:Ljava/lang/String;

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/a;->a(Ljava/lang/String;)Landroid/app/PendingIntent;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v1

    const-string v3, "init 4"

    .line 444
    invoke-static {v1, v0, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 447
    :cond_4
    :goto_3
    sget-boolean v0, Lcom/amap/api/col/3l/a;->A:Z

    if-nez v0, :cond_5

    .line 448
    sput-boolean v2, Lcom/amap/api/col/3l/a;->A:Z

    .line 449
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "O020"

    invoke-static {v0, v2, v1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_5
    return-void
.end method

.method private k()Z
    .locals 3

    .line 1466
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 1467
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1471
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/fence/GeoFence;

    .line 1472
    invoke-virtual {v2}, Lcom/amap/api/fence/GeoFence;->isAble()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v1, 0x0

    :cond_2
    :goto_0
    return v1
.end method

.method private l()V
    .locals 3

    .line 1597
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->j:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1598
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->h:Lcom/amap/api/col/3l/a$c;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1599
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->h:Lcom/amap/api/col/3l/a$c;

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/a$c;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1601
    :cond_0
    iput-object v2, p0, Lcom/amap/api/col/3l/a;->h:Lcom/amap/api/col/3l/a$c;

    .line 1602
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "destroyResultHandler"

    .line 1604
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private m()V
    .locals 3

    .line 1754
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->i:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1758
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->k:Lcom/amap/api/col/3l/a$a;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1759
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->k:Lcom/amap/api/col/3l/a$a;

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/a$a;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1761
    :cond_0
    iput-object v2, p0, Lcom/amap/api/col/3l/a;->k:Lcom/amap/api/col/3l/a$a;

    .line 1762
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "destroyActionHandler"

    .line 1764
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private n()V
    .locals 4

    .line 1867
    iget-boolean v0, p0, Lcom/amap/api/col/3l/a;->y:Z

    if-eqz v0, :cond_0

    return-void

    .line 1870
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->k:Lcom/amap/api/col/3l/a$a;

    if-eqz v0, :cond_2

    .line 1871
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->p()Z

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x6

    .line 1872
    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V

    const/4 v0, 0x5

    .line 1874
    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V

    return-void

    :cond_1
    const/4 v0, 0x7

    .line 1877
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/a;->b(I)V

    .line 1879
    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V

    :cond_2
    return-void
.end method

.method private o()V
    .locals 1

    .line 2100
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/a;->m:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    .line 2104
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/a;->b(I)V

    .line 2106
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_1

    .line 2107
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    :cond_1
    const/4 v0, 0x0

    .line 2109
    iput-boolean v0, p0, Lcom/amap/api/col/3l/a;->m:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private p()Z
    .locals 5

    .line 2165
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->s:Lcom/amap/api/location/AMapLocation;

    if-eqz v0, :cond_0

    .line 2166
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->s:Lcom/amap/api/location/AMapLocation;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/amap/api/col/3l/a;->t:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x2710

    cmp-long v4, v0, v2

    if-gez v4, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Landroid/app/PendingIntent;
    .locals 5

    .line 605
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->z:Ljava/lang/Object;

    monitor-enter v0

    .line 614
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 616
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/3l/fj;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 617
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    const/4 v4, 0x0

    if-lt v2, v3, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-lt v2, v3, :cond_0

    .line 618
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    const/high16 v3, 0x2000000

    invoke-static {v2, v4, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    goto :goto_0

    .line 620
    :cond_0
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    invoke-static {v2, v4, v1, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    .line 622
    :goto_0
    iput-object p1, p0, Lcom/amap/api/col/3l/a;->d:Ljava/lang/String;

    .line 623
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    .line 624
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 625
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/fence/GeoFence;

    .line 626
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    invoke-virtual {v1, v2}, Lcom/amap/api/fence/GeoFence;->setPendingIntent(Landroid/app/PendingIntent;)V

    .line 627
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->d:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/amap/api/fence/GeoFence;->setPendingIntentAction(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    :try_start_1
    const-string v1, "GeoFenceManager"

    const-string v2, "createPendingIntent"

    .line 634
    invoke-static {p1, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 636
    :cond_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 637
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    return-object p1

    :catchall_1
    move-exception p1

    .line 636
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public final a()V
    .locals 4

    const/4 v0, 0x0

    .line 1347
    :try_start_0
    iput-boolean v0, p0, Lcom/amap/api/col/3l/a;->o:Z

    const/16 v0, 0xa

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    .line 1348
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "removeGeoFence"

    .line 1354
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(I)V
    .locals 3

    .line 654
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->j()V

    const/4 v0, 0x7

    if-gt p1, v0, :cond_0

    if-gtz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    .line 664
    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "activatesAction"

    .line 665
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/16 p1, 0x9

    const-wide/16 v1, 0x0

    .line 666
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "setActivateAction"

    .line 671
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final a(ILandroid/os/Bundle;)V
    .locals 2

    .line 1785
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->j:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1786
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->h:Lcom/amap/api/col/3l/a$c;

    if-eqz v1, :cond_0

    .line 1791
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->h:Lcom/amap/api/col/3l/a$c;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/a$c;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    .line 1792
    iput p1, v1, Landroid/os/Message;->what:I

    .line 1793
    invoke-virtual {v1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 1794
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->h:Lcom/amap/api/col/3l/a$c;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3l/a$c;->sendMessage(Landroid/os/Message;)Z

    .line 1796
    :cond_0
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

    const-string p2, "GeoFenceManager"

    const-string v0, "sendResultHandlerMessage"

    .line 1798
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final a(ILandroid/os/Bundle;J)V
    .locals 2

    .line 1692
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->i:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1693
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->k:Lcom/amap/api/col/3l/a$a;

    if-eqz v1, :cond_0

    .line 1699
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->k:Lcom/amap/api/col/3l/a$a;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/a$a;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    .line 1700
    iput p1, v1, Landroid/os/Message;->what:I

    .line 1701
    invoke-virtual {v1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 1702
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->k:Lcom/amap/api/col/3l/a$a;

    invoke-virtual {p1, v1, p3, p4}, Lcom/amap/api/col/3l/a$a;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1704
    :cond_0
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

    const-string p2, "GeoFenceManager"

    const-string p3, "sendActionHandlerMessage"

    .line 1706
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final a(Landroid/os/Bundle;)V
    .locals 4

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    :try_start_0
    const-string v1, "activatesAction"

    .line 690
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 693
    :cond_0
    iget p1, p0, Lcom/amap/api/col/3l/a;->f:I

    if-eq p1, v0, :cond_2

    .line 695
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 696
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/fence/GeoFence;

    const/4 v2, 0x0

    .line 697
    invoke-virtual {v1, v2}, Lcom/amap/api/fence/GeoFence;->setStatus(I)V

    const-wide/16 v2, -0x1

    .line 698
    invoke-virtual {v1, v2, v3}, Lcom/amap/api/fence/GeoFence;->setEnterTime(J)V

    goto :goto_0

    .line 701
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->n()V

    .line 703
    :cond_2
    iput v0, p0, Lcom/amap/api/col/3l/a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doSetActivatesAction"

    .line 708
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/amap/api/fence/GeoFenceListener;)V
    .locals 0

    .line 728
    :try_start_0
    iput-object p1, p0, Lcom/amap/api/col/3l/a;->e:Lcom/amap/api/fence/GeoFenceListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method final a(Lcom/amap/api/location/AMapLocation;)V
    .locals 3

    .line 2010
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/a;->y:Z

    if-eqz v0, :cond_0

    return-void

    .line 2013
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    if-eqz p1, :cond_3

    .line 2021
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_3

    .line 2022
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/fence/GeoFence;

    .line 2023
    invoke-virtual {v1}, Lcom/amap/api/fence/GeoFence;->isAble()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2026
    invoke-static {p1, v1}, Lcom/amap/api/col/3l/a;->b(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/fence/GeoFence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2028
    iget v2, p0, Lcom/amap/api/col/3l/a;->f:I

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/a;->a(Lcom/amap/api/fence/GeoFence;I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2031
    invoke-virtual {v1, p1}, Lcom/amap/api/fence/GeoFence;->setCurrentLocation(Lcom/amap/api/location/AMapLocation;)V

    .line 2032
    invoke-direct {p0, v1}, Lcom/amap/api/col/3l/a;->d(Lcom/amap/api/fence/GeoFence;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_3
    :goto_1
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doCheckFence"

    .line 2038
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/amap/api/location/DPoint;FLjava/lang/String;)V
    .locals 2

    .line 750
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->j()V

    .line 754
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "centerPoint"

    .line 755
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p1, "fenceRadius"

    .line 756
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    const-string p1, "customId"

    .line 757
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    const-wide/16 p2, 0x0

    .line 758
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string p3, "addRoundGeoFence"

    .line 763
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1128
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->j()V

    .line 1132
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "keyWords"

    .line 1133
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "customId"

    .line 1134
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x4

    const-wide/16 v1, 0x0

    .line 1135
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string v0, "addDistricetGeoFence"

    .line 1141
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/location/DPoint;FILjava/lang/String;)V
    .locals 2

    .line 1005
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->j()V

    const/4 v0, 0x0

    cmpg-float v0, p4, v0

    if-lez v0, :cond_0

    const v0, 0x47435000    # 50000.0f

    cmpl-float v0, p4, v0

    if-lez v0, :cond_1

    :cond_0
    const p4, 0x453b8000    # 3000.0f

    :cond_1
    if-gtz p5, :cond_2

    const/16 p5, 0xa

    :cond_2
    const/16 v0, 0x19

    if-le p5, v0, :cond_3

    const/16 p5, 0x19

    .line 1018
    :cond_3
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "keyWords"

    .line 1019
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "poiType"

    .line 1020
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "centerPoint"

    .line 1021
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p1, "aroundRadius"

    .line 1022
    invoke-virtual {v0, p1, p4}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    const-string p1, "searchSize"

    .line 1023
    invoke-virtual {v0, p1, p5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "customId"

    .line 1024
    invoke-virtual {v0, p1, p6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x3

    const-wide/16 p2, 0x0

    .line 1025
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string p3, "addNearbyGeoFence"

    .line 1030
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 2

    .line 1074
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->j()V

    if-gtz p4, :cond_0

    const/16 p4, 0xa

    :cond_0
    const/16 v0, 0x19

    if-le p4, v0, :cond_1

    const/16 p4, 0x19

    .line 1084
    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "keyWords"

    .line 1085
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "poiType"

    .line 1086
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "city"

    .line 1087
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "searchSize"

    .line 1088
    invoke-virtual {v0, p1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "customId"

    .line 1089
    invoke-virtual {v0, p1, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x2

    const-wide/16 p2, 0x0

    .line 1090
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string p3, "addKeywordGeoFence"

    .line 1092
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Z)V
    .locals 3

    .line 1411
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->j()V

    .line 1412
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "fid"

    .line 1413
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "ab"

    .line 1414
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/16 p1, 0xc

    const-wide/16 v1, 0x0

    .line 1415
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string v0, "setGeoFenceAble"

    .line 1417
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/util/List;Ljava/lang/String;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/location/DPoint;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 846
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->j()V

    .line 850
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 851
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string p1, "pointList"

    .line 852
    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const-string p1, "customId"

    .line 853
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    const-wide/16 v1, 0x0

    .line 854
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string v0, "addPolygonGeoFence"

    .line 859
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/amap/api/fence/GeoFence;)Z
    .locals 6

    const/4 v0, 0x0

    .line 1374
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    .line 1375
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1381
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1382
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v4, :cond_1

    .line 1384
    iput-boolean v0, p0, Lcom/amap/api/col/3l/a;->o:Z

    .line 1386
    :cond_1
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v5, "fc"

    .line 1387
    invoke-virtual {v1, v5, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const/16 p1, 0xb

    .line 1388
    invoke-virtual {p0, p1, v1, v2, v3}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V

    return v4

    :cond_2
    return v0

    .line 1376
    :cond_3
    :goto_0
    iput-boolean v0, p0, Lcom/amap/api/col/3l/a;->o:Z

    const/16 p1, 0xa

    const/4 v1, 0x0

    .line 1377
    invoke-virtual {p0, p1, v1, v2, v3}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v4

    :catchall_0
    move-exception p1

    const-string v1, "GeoFenceManager"

    const-string v2, "removeGeoFence(GeoFence)"

    .line 1394
    invoke-static {p1, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final b()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/fence/GeoFence;",
            ">;"
        }
    .end annotation

    .line 1488
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 1489
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    .line 1491
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 1493
    :catchall_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method final b(I)V
    .locals 2

    .line 1726
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->i:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1727
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->k:Lcom/amap/api/col/3l/a$a;

    if-eqz v1, :cond_0

    .line 1732
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->k:Lcom/amap/api/col/3l/a$a;

    invoke-virtual {v1, p1}, Lcom/amap/api/col/3l/a$a;->removeMessages(I)V

    .line 1734
    :cond_0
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

    const-string v0, "GeoFenceManager"

    const-string v1, "removeActionHandlerMessage"

    .line 1736
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final b(Landroid/os/Bundle;)V
    .locals 11

    .line 777
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "customId"

    const/4 v3, 0x1

    if-eqz p1, :cond_3

    .line 779
    :try_start_1
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    const-string v1, "centerPoint"

    .line 783
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/DPoint;

    .line 784
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v1, :cond_2

    .line 788
    invoke-virtual {v1}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v5

    const-wide v7, 0x4056800000000000L    # 90.0

    const/4 v9, 0x0

    cmpl-double v10, v5, v7

    if-gtz v10, :cond_1

    .line 789
    invoke-virtual {v1}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v5

    const-wide v7, -0x3fa9800000000000L    # -90.0

    cmpg-double v10, v5, v7

    if-ltz v10, :cond_1

    .line 790
    invoke-virtual {v1}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v5

    const-wide v7, 0x4066800000000000L    # 180.0

    cmpl-double v10, v5, v7

    if-gtz v10, :cond_1

    .line 791
    invoke-virtual {v1}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v5

    const-wide v7, -0x3f99800000000000L    # -180.0

    cmpg-double v10, v5, v7

    if-gez v10, :cond_0

    goto :goto_0

    .line 801
    :cond_0
    invoke-direct {p0, p1, v9}, Lcom/amap/api/col/3l/a;->a(Landroid/os/Bundle;Z)Lcom/amap/api/fence/GeoFence;

    move-result-object p1

    .line 802
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/a;->c(Lcom/amap/api/fence/GeoFence;)I

    move-result v3

    if-nez v3, :cond_4

    .line 804
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    :goto_0
    const-string p1, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    .line 793
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u7ecf\u7eac\u5ea6\u9519\u8bef\uff0c\u4f20\u5165\u7684\u7eac\u5ea6\uff1a"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 794
    invoke-virtual {v1}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v6, "\u4f20\u5165\u7684\u7ecf\u5ea6:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 795
    invoke-virtual {v1}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v5, v9, [Ljava/lang/String;

    .line 793
    invoke-static {p1, v3, v1, v5}, Lcom/amap/api/col/3l/a;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    move-object v1, v4

    :cond_3
    move-object v4, v1

    .line 816
    :cond_4
    :goto_1
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v1, "errorCode"

    .line 817
    invoke-virtual {p1, v1, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "resultList"

    .line 818
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 819
    invoke-virtual {p1, v2, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x3e8

    .line 820
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doAddGeoFenceRound"

    .line 826
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final b(Lcom/amap/api/fence/GeoFence;)V
    .locals 6

    .line 1957
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->z:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1958
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    if-eqz v1, :cond_3

    .line 1959
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    if-nez v1, :cond_0

    .line 1960
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1965
    monitor-exit v0

    return-void

    .line 1970
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 1971
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getFenceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getCustomId()Ljava/lang/String;

    move-result-object v3

    .line 1972
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result v4

    const/4 v5, 0x0

    .line 1971
    invoke-static {p1, v2, v3, v4, v5}, Lcom/amap/api/col/3l/a;->a(Lcom/amap/api/fence/GeoFence;Ljava/lang/String;Ljava/lang/String;II)Landroid/os/Bundle;

    move-result-object v2

    .line 1973
    invoke-virtual {v1, v2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 1975
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->d:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 1976
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->d:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1978
    :cond_1
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/3l/fj;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1979
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 1980
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object p1

    iget-object v2, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    invoke-virtual {p1, v2, v5, v1}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V

    goto :goto_0

    .line 1982
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    iget-object v2, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    invoke-virtual {p1, v2, v5, v1}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V

    .line 1985
    :cond_3
    :goto_0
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

    const-string v0, "GeoFenceManager"

    const-string v1, "resultTriggerGeoFence"

    .line 1987
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final c()V
    .locals 3

    .line 1523
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/a;->n:Z

    if-nez v0, :cond_0

    return-void

    .line 1528
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1529
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1530
    iput-object v1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    .line 1534
    :cond_1
    iget-boolean v0, p0, Lcom/amap/api/col/3l/a;->o:Z

    if-eqz v0, :cond_2

    return-void

    .line 1543
    :cond_2
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->m()V

    .line 1545
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_3

    .line 1546
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    .line 1547
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    .line 1549
    :cond_3
    iput-object v1, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    .line 1551
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->l:Lcom/amap/api/col/3l/a$b;

    if-eqz v0, :cond_5

    .line 1552
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x12

    if-lt v0, v2, :cond_4

    .line 1553
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->l:Lcom/amap/api/col/3l/a$b;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/a$b;->quitSafely()Z

    goto :goto_0

    .line 1555
    :cond_4
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->l:Lcom/amap/api/col/3l/a$b;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/a$b;->quit()Z

    .line 1558
    :cond_5
    :goto_0
    iput-object v1, p0, Lcom/amap/api/col/3l/a;->l:Lcom/amap/api/col/3l/a$b;

    .line 1561
    iput-object v1, p0, Lcom/amap/api/col/3l/a;->p:Lcom/amap/api/col/3l/b;

    .line 1562
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->z:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1563
    :try_start_1
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    if-eqz v2, :cond_6

    .line 1564
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    invoke-virtual {v2}, Landroid/app/PendingIntent;->cancel()V

    .line 1566
    :cond_6
    iput-object v1, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    .line 1567
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1569
    :try_start_2
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->l()V

    .line 1572
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->a:Lcom/autonavi/aps/amapapi/utils/g;

    if-eqz v0, :cond_7

    .line 1573
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->a:Lcom/autonavi/aps/amapapi/utils/g;

    iget-object v1, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/utils/g;->b(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 1567
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_7
    :goto_1
    const/4 v0, 0x0

    .line 1583
    iput-boolean v0, p0, Lcom/amap/api/col/3l/a;->m:Z

    .line 1584
    iput-boolean v0, p0, Lcom/amap/api/col/3l/a;->n:Z

    return-void
.end method

.method final c(I)V
    .locals 4

    .line 1920
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    if-eqz v0, :cond_1

    .line 1921
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->z:Ljava/lang/Object;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1922
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    if-nez v1, :cond_0

    .line 1927
    monitor-exit v0

    return-void

    .line 1932
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const/4 v2, 0x4

    const/4 v3, 0x0

    .line 1933
    invoke-static {v3, v3, v3, v2, p1}, Lcom/amap/api/col/3l/a;->a(Lcom/amap/api/fence/GeoFence;Ljava/lang/String;Ljava/lang/String;II)Landroid/os/Bundle;

    move-result-object p1

    .line 1935
    invoke-virtual {v1, p1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 1936
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->c:Landroid/app/PendingIntent;

    iget-object v2, p0, Lcom/amap/api/col/3l/a;->b:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3, v1}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V

    .line 1937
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

    :cond_1
    return-void

    :catchall_1
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "resultRemindLocationError"

    .line 1940
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final c(Landroid/os/Bundle;)V
    .locals 6

    .line 875
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "customId"

    const/4 v3, 0x1

    if-eqz p1, :cond_2

    .line 877
    :try_start_1
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    const-string v1, "pointList"

    .line 882
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 883
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v1, :cond_1

    .line 884
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v5, 0x2

    if-gt v1, v5, :cond_0

    goto :goto_0

    .line 891
    :cond_0
    invoke-direct {p0, p1, v3}, Lcom/amap/api/col/3l/a;->a(Landroid/os/Bundle;Z)Lcom/amap/api/fence/GeoFence;

    move-result-object p1

    .line 892
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/a;->c(Lcom/amap/api/fence/GeoFence;)I

    move-result v3

    if-nez v3, :cond_1

    .line 894
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    move-object v1, v4

    .line 905
    :cond_2
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 906
    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "errorCode"

    .line 907
    invoke-virtual {p1, v1, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "resultList"

    .line 908
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const/16 v0, 0x3e8

    .line 909
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doAddGeoFencePolygon"

    .line 915
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final d()V
    .locals 3

    .line 2073
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_0

    .line 2077
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->o()V

    .line 2078
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocation(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 2079
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    iget-object v1, p0, Lcom/amap/api/col/3l/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClient;->setLocationOption(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 2080
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "doStartOnceLocation"

    .line 2087
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final d(Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x2

    .line 1048
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3l/a;->b(ILandroid/os/Bundle;)V

    return-void
.end method

.method final e()V
    .locals 5

    .line 2195
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/a;->y:Z

    if-eqz v0, :cond_0

    return-void

    .line 2198
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->s:Lcom/amap/api/location/AMapLocation;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 2206
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->s:Lcom/amap/api/location/AMapLocation;

    iget-object v1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/a;->a(Lcom/amap/api/location/AMapLocation;Ljava/util/List;)F

    move-result v0

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    cmpl-float v1, v0, v1

    if-nez v1, :cond_2

    return-void

    :cond_2
    const/high16 v1, 0x447a0000    # 1000.0f

    const/4 v2, 0x7

    cmpg-float v3, v0, v1

    if-gez v3, :cond_3

    .line 2211
    invoke-virtual {p0, v2}, Lcom/amap/api/col/3l/a;->b(I)V

    .line 2212
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "interval"

    const-wide/16 v2, 0x7d0

    .line 2213
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const/16 v1, 0x8

    const-wide/16 v2, 0x1f4

    .line 2214
    invoke-virtual {p0, v1, v0, v2, v3}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V

    return-void

    :cond_3
    const v3, 0x459c4000    # 5000.0f

    const/4 v4, 0x0

    cmpg-float v3, v0, v3

    if-gez v3, :cond_4

    .line 2217
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->o()V

    .line 2218
    invoke-virtual {p0, v2}, Lcom/amap/api/col/3l/a;->b(I)V

    const-wide/16 v0, 0x2710

    .line 2219
    invoke-virtual {p0, v2, v4, v0, v1}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V

    return-void

    .line 2222
    :cond_4
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->o()V

    .line 2223
    invoke-virtual {p0, v2}, Lcom/amap/api/col/3l/a;->b(I)V

    const/high16 v3, 0x457a0000    # 4000.0f

    sub-float/2addr v0, v3

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v0, v3

    mul-float v0, v0, v1

    float-to-long v0, v0

    .line 2224
    invoke-virtual {p0, v2, v4, v0, v1}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "doCheckLocationPolicy"

    .line 2228
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final e(Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x1

    .line 1109
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3l/a;->b(ILandroid/os/Bundle;)V

    return-void
.end method

.method public final f()V
    .locals 4

    .line 2720
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->j()V

    const/4 v0, 0x1

    .line 2721
    iput-boolean v0, p0, Lcom/amap/api/col/3l/a;->y:Z

    const/16 v0, 0xd

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    .line 2722
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/amap/api/col/3l/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "pauseGeoFence"

    .line 2728
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final f(Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x3

    .line 1154
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3l/a;->b(ILandroid/os/Bundle;)V

    return-void
.end method

.method final g()V
    .locals 3

    const/4 v0, 0x7

    .line 2735
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/a;->b(I)V

    const/16 v0, 0x8

    .line 2736
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/a;->b(I)V

    .line 2737
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_0

    .line 2738
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    :cond_0
    const/4 v0, 0x0

    .line 2740
    iput-boolean v0, p0, Lcom/amap/api/col/3l/a;->m:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "doPauseGeoFence"

    .line 2742
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final g(Landroid/os/Bundle;)V
    .locals 4

    if-eqz p1, :cond_6

    .line 1428
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "fid"

    .line 1434
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1435
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    const-string v1, "ab"

    const/4 v2, 0x1

    .line 1438
    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 1439
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    .line 1440
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 1441
    iget-object v1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/fence/GeoFence;

    .line 1442
    invoke-virtual {v2}, Lcom/amap/api/fence/GeoFence;->getFenceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1443
    invoke-virtual {v2, p1}, Lcom/amap/api/fence/GeoFence;->setAble(Z)V

    :cond_3
    if-nez p1, :cond_4

    .line 1449
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->k()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1450
    invoke-virtual {p0}, Lcom/amap/api/col/3l/a;->g()V

    return-void

    .line 1453
    :cond_4
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->n()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doSetGeoFenceAble"

    .line 1456
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_0
    return-void
.end method

.method public final h()V
    .locals 3

    .line 2763
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->j()V

    .line 2764
    iget-boolean v0, p0, Lcom/amap/api/col/3l/a;->y:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 2765
    iput-boolean v0, p0, Lcom/amap/api/col/3l/a;->y:Z

    .line 2767
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->n()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "resumeGeoFence"

    .line 2774
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final h(Landroid/os/Bundle;)V
    .locals 1

    .line 1501
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    const-string v0, "fc"

    .line 1502
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/amap/api/fence/GeoFence;

    .line 1503
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1504
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1506
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->g:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-gtz p1, :cond_1

    .line 1507
    invoke-virtual {p0}, Lcom/amap/api/col/3l/a;->c()V

    return-void

    .line 1509
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->n()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method final i(Landroid/os/Bundle;)V
    .locals 3

    if-eqz p1, :cond_3

    .line 1821
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "errorCode"

    .line 1826
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "resultList"

    .line 1827
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1829
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    const-string v2, "customId"

    .line 1831
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, ""

    .line 1835
    :cond_1
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->e:Lcom/amap/api/fence/GeoFenceListener;

    if-eqz v2, :cond_2

    .line 1841
    iget-object v2, p0, Lcom/amap/api/col/3l/a;->e:Lcom/amap/api/fence/GeoFenceListener;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-interface {v2, v1, v0, p1}, Lcom/amap/api/fence/GeoFenceListener;->onGeoFenceCreateFinished(Ljava/util/List;ILjava/lang/String;)V

    :cond_2
    if-nez v0, :cond_3

    .line 1847
    invoke-direct {p0}, Lcom/amap/api/col/3l/a;->n()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "resultAddGeoFenceFinished"

    .line 1856
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public final i()Z
    .locals 1

    .line 2786
    iget-boolean v0, p0, Lcom/amap/api/col/3l/a;->y:Z

    return v0
.end method

.method final j(Landroid/os/Bundle;)V
    .locals 3

    .line 2128
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x7d0

    if-eqz p1, :cond_0

    .line 2130
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "interval"

    .line 2131
    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 2133
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocation(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 2134
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setInterval(J)Lcom/amap/api/location/AMapLocationClientOption;

    .line 2135
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    iget-object v0, p0, Lcom/amap/api/col/3l/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClient;->setLocationOption(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 2136
    iget-boolean p1, p0, Lcom/amap/api/col/3l/a;->m:Z

    if-nez p1, :cond_1

    .line 2140
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    .line 2141
    iget-object p1, p0, Lcom/amap/api/col/3l/a;->r:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V

    const/4 p1, 0x1

    .line 2142
    iput-boolean p1, p0, Lcom/amap/api/col/3l/a;->m:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doStartContinueLocation"

    .line 2146
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

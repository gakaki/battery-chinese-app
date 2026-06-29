.class public final Lcom/amap/api/col/3sl/a;
.super Ljava/lang/Object;
.source "GeoFenceManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/a$c;,
        Lcom/amap/api/col/3sl/a$a;,
        Lcom/amap/api/col/3sl/a$b;
    }
.end annotation


# static fields
.field private static A:Z = false


# instance fields
.field a:Lcom/autonavi/aps/amapapi/utils/h;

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

.field h:Lcom/amap/api/col/3sl/a$c;

.field i:Ljava/lang/Object;

.field j:Ljava/lang/Object;

.field k:Lcom/amap/api/col/3sl/a$a;

.field l:Lcom/amap/api/col/3sl/a$b;

.field volatile m:Z

.field volatile n:Z

.field volatile o:Z

.field p:Lcom/amap/api/col/3sl/b;

.field q:Lcom/amap/api/col/3sl/c;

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

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->a:Lcom/autonavi/aps/amapapi/utils/h;

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->d:Ljava/lang/String;

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->e:Lcom/amap/api/fence/GeoFenceListener;

    .line 292
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->z:Ljava/lang/Object;

    const/4 v1, 0x1

    iput v1, p0, Lcom/amap/api/col/3sl/a;->f:I

    .line 303
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->h:Lcom/amap/api/col/3sl/a$c;

    .line 310
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->i:Ljava/lang/Object;

    .line 311
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->j:Ljava/lang/Object;

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->k:Lcom/amap/api/col/3sl/a$a;

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->l:Lcom/amap/api/col/3sl/a$b;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/a;->m:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/a;->n:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/a;->o:Z

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->p:Lcom/amap/api/col/3sl/b;

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->q:Lcom/amap/api/col/3sl/c;

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->s:Lcom/amap/api/location/AMapLocation;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/amap/api/col/3sl/a;->t:J

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    iput v1, p0, Lcom/amap/api/col/3sl/a;->v:I

    .line 2258
    new-instance v0, Lcom/amap/api/col/3sl/a$1;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/a$1;-><init>(Lcom/amap/api/col/3sl/a;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->w:Lcom/amap/api/location/AMapLocationListener;

    const/4 v0, 0x3

    iput v0, p0, Lcom/amap/api/col/3sl/a;->x:I

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/a;->y:Z

    .line 354
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    .line 359
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->j()V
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

    .line 2372
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v1

    if-nez v1, :cond_3

    if-eqz p1, :cond_3

    .line 2373
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 2374
    new-instance v1, Lcom/amap/api/location/DPoint;

    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v2

    .line 2375
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v4

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/location/DPoint;-><init>(DD)V

    .line 2376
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

    .line 2377
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->isAble()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2380
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getCenter()Lcom/amap/api/location/DPoint;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/DPoint;Lcom/amap/api/location/DPoint;)F

    move-result v2

    .line 2381
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getMinDis2Center()F

    move-result v3

    cmpl-float v3, v2, v3

    if-lez v3, :cond_1

    .line 2382
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getMaxDis2Center()F

    move-result v3

    cmpg-float v3, v2, v3

    if-gez v3, :cond_1

    const/4 p0, 0x0

    return p0

    .line 2386
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getMaxDis2Center()F

    move-result v3

    cmpl-float v3, v2, v3

    if-lez v3, :cond_2

    .line 2388
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getMaxDis2Center()F

    move-result v3

    sub-float v3, v2, v3

    .line 2387
    invoke-static {v0, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 2391
    :cond_2
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getMinDis2Center()F

    move-result v3

    cmpg-float v3, v2, v3

    if-gez v3, :cond_0

    .line 2393
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getMinDis2Center()F

    move-result p1

    sub-float/2addr p1, v2

    .line 2392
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

    .line 2418
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2419
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/DPoint;

    .line 2420
    invoke-static {p0, v1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/DPoint;Lcom/amap/api/location/DPoint;)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_0

    :cond_0
    return v0
.end method

.method private a(Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/fence/GeoFence;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    if-nez v1, :cond_0

    .line 1671
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 1673
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/fence/GeoFence;

    .line 1674
    invoke-direct {p0, v1}, Lcom/amap/api/col/3sl/a;->c(Lcom/amap/api/fence/GeoFence;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v1, "GeoFenceManager"

    const-string v2, "addGeoFenceList"

    .line 1681
    invoke-static {p1, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1683
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    const/16 v2, 0x8

    invoke-static {v1, v2, p1, v0}, Lcom/amap/api/col/3sl/a;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    const/16 v0, 0x8

    :cond_1
    return v0
.end method

.method private static a(Lcom/amap/api/fence/GeoFence;Ljava/lang/String;Ljava/lang/String;II)Landroid/os/Bundle;
    .locals 2

    .line 1912
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    if-nez p1, :cond_0

    const-string p1, ""

    :cond_0
    const-string v1, "fenceid"

    .line 1913
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "customId"

    .line 1915
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "event"

    .line 1917
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "location_errorcode"

    .line 1918
    invoke-virtual {v0, p1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "fence"

    .line 1919
    invoke-virtual {v0, p1, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    return-object v0
.end method

.method private a(Landroid/os/Bundle;Z)Lcom/amap/api/fence/GeoFence;
    .locals 5

    .line 944
    new-instance v0, Lcom/amap/api/fence/GeoFence;

    invoke-direct {v0}, Lcom/amap/api/fence/GeoFence;-><init>()V

    .line 945
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 946
    new-instance v2, Lcom/amap/api/location/DPoint;

    invoke-direct {v2}, Lcom/amap/api/location/DPoint;-><init>()V

    if-eqz p2, :cond_1

    const/4 p2, 0x1

    .line 948
    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setType(I)V

    const-string p2, "pointList"

    .line 949
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 951
    invoke-static {v1}, Lcom/amap/api/col/3sl/a;->b(Ljava/util/List;)Lcom/amap/api/location/DPoint;

    move-result-object v2

    .line 953
    :cond_0
    invoke-static {v2, v1}, Lcom/amap/api/col/3sl/a;->b(Lcom/amap/api/location/DPoint;Ljava/util/List;)F

    move-result p2

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setMaxDis2Center(F)V

    .line 954
    invoke-static {v2, v1}, Lcom/amap/api/col/3sl/a;->a(Lcom/amap/api/location/DPoint;Ljava/util/List;)F

    move-result p2

    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setMinDis2Center(F)V

    goto :goto_1

    :cond_1
    const/4 p2, 0x0

    .line 956
    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setType(I)V

    const-string p2, "centerPoint"

    .line 957
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p2

    move-object v2, p2

    check-cast v2, Lcom/amap/api/location/DPoint;

    if-eqz v2, :cond_2

    .line 959
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    const-string p2, "fenceRadius"

    const/high16 v3, 0x447a0000    # 1000.0f

    .line 961
    invoke-virtual {p1, p2, v3}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result p2

    const/4 v4, 0x0

    cmpg-float v4, p2, v4

    if-gtz v4, :cond_3

    goto :goto_0

    :cond_3
    move v3, p2

    .line 965
    :goto_0
    invoke-virtual {v0, v3}, Lcom/amap/api/fence/GeoFence;->setRadius(F)V

    .line 966
    invoke-virtual {v0, v3}, Lcom/amap/api/fence/GeoFence;->setMinDis2Center(F)V

    .line 967
    invoke-virtual {v0, v3}, Lcom/amap/api/fence/GeoFence;->setMaxDis2Center(F)V

    :goto_1
    iget p2, p0, Lcom/amap/api/col/3sl/a;->f:I

    .line 970
    invoke-virtual {v0, p2}, Lcom/amap/api/fence/GeoFence;->setActivatesAction(I)V

    const-string p2, "customId"

    .line 971
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->setCustomId(Ljava/lang/String;)V

    .line 972
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 973
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 974
    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->setPointList(Ljava/util/List;)V

    .line 975
    invoke-virtual {v0, v2}, Lcom/amap/api/fence/GeoFence;->setCenter(Lcom/amap/api/location/DPoint;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->d:Ljava/lang/String;

    .line 976
    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->setPendingIntentAction(Ljava/lang/String;)V

    const-wide/16 p1, -0x1

    .line 977
    invoke-virtual {v0, p1, p2}, Lcom/amap/api/fence/GeoFence;->setExpiration(J)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    .line 978
    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->setPendingIntent(Landroid/app/PendingIntent;)V

    .line 979
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/amap/api/col/3sl/c;->a()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/amap/api/fence/GeoFence;->setFenceId(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->a:Lcom/autonavi/aps/amapapi/utils/h;

    if-eqz p1, :cond_4

    iget-object p2, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    const/4 v1, 0x2

    .line 982
    invoke-virtual {p1, p2, v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;I)V

    :cond_4
    return-object v0
.end method

.method static varargs a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V
    .locals 4

    .line 2700
    new-instance v0, Ljava/lang/StringBuffer;

    const-string v1, "===========================================\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    .line 2702
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "              "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "                "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string v2, "\n-------------------------------------------\n"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p0, "errorCode:"

    .line 2704
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p0, "\u9519\u8bef\u4fe1\u606f:"

    .line 2705
    invoke-static {p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 2706
    array-length p0, p3

    if-lez p0, :cond_0

    .line 2707
    array-length p0, p3

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p0, :cond_0

    aget-object v2, p3, p2

    .line 2708
    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 2711
    :cond_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p0, "fenceErrLog"

    .line 2712
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static a(ILjava/lang/String;Ljava/lang/String;Lcom/amap/api/location/DPoint;)Z
    .locals 5

    .line 1193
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

    .line 1206
    :cond_2
    invoke-virtual {p3}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v1

    const-wide v3, 0x4056800000000000L    # 90.0

    cmpl-double p0, v1, v3

    if-gtz p0, :cond_3

    .line 1207
    invoke-virtual {p3}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v1

    const-wide v3, -0x3fa9800000000000L    # -90.0

    cmpg-double p0, v1, v3

    if-ltz p0, :cond_3

    .line 1208
    invoke-virtual {p3}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v1

    const-wide v3, 0x4066800000000000L    # 180.0

    cmpl-double p0, v1, v3

    if-gtz p0, :cond_3

    .line 1209
    invoke-virtual {p3}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v1

    const-wide v3, -0x3f99800000000000L    # -180.0

    cmpg-double p0, v1, v3

    if-gez p0, :cond_5

    .line 1210
    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u7ecf\u7eac\u5ea6\u9519\u8bef\uff0c\u4f20\u5165\u7684\u7eac\u5ea6\uff1a"

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1211
    invoke-virtual {p3}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string p1, "\u4f20\u5165\u7684\u7ecf\u5ea6:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1213
    invoke-virtual {p3}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-array p1, v0, [Ljava/lang/String;

    const-string p2, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    .line 1210
    invoke-static {p2, v0, p0, p1}, Lcom/amap/api/col/3sl/a;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    .line 1198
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

    .line 2607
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

    .line 2613
    invoke-virtual {p0}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result v0

    if-ne v0, v3, :cond_1

    const/4 v2, 0x1

    :cond_1
    const/4 v0, 0x4

    and-int/2addr p1, v0

    if-ne p1, v0, :cond_2

    .line 2619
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

    .line 2624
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

    const/4 v0, 0x0

    .line 2512
    :try_start_0
    invoke-static {p0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v1

    if-eqz v1, :cond_3

    if-eqz p1, :cond_3

    .line 2513
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getPointList()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 2514
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getPointList()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    .line 2515
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getType()I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    if-eq v1, v2, :cond_0

    const/4 v3, 0x2

    if-eq v1, v3, :cond_2

    const/4 v3, 0x3

    if-eq v1, v3, :cond_0

    goto :goto_1

    .line 2527
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getPointList()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 2528
    invoke-static {p0, v1}, Lcom/amap/api/col/3sl/a;->b(Lcom/amap/api/location/AMapLocation;Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    .line 2519
    :cond_2
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getCenter()Lcom/amap/api/location/DPoint;

    move-result-object v1

    .line 2520
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getRadius()F

    move-result p1

    .line 2518
    invoke-static {p0, v1, p1}, Lcom/amap/api/col/3sl/a;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/DPoint;F)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_3

    goto :goto_2

    :catchall_0
    move-exception p0

    const-string p1, "Utils"

    const-string v1, "isInGeoFence"

    .line 2539
    invoke-static {p0, p1, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_1
    move v2, v0

    :goto_2
    return v2
.end method

.method private static a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/DPoint;F)Z
    .locals 6

    const/4 v0, 0x4

    new-array v0, v0, [D

    .line 2468
    invoke-virtual {p1}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v1

    const/4 v3, 0x0

    aput-wide v1, v0, v3

    .line 2469
    invoke-virtual {p1}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v1

    const/4 p1, 0x1

    aput-wide v1, v0, p1

    const/4 v1, 0x2

    .line 2470
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v4

    aput-wide v4, v0, v1

    const/4 v1, 0x3

    .line 2471
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v4

    aput-wide v4, v0, v1

    .line 2472
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a([D)F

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

    .line 2441
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2442
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/DPoint;

    .line 2443
    invoke-static {p0, v1}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/DPoint;Lcom/amap/api/location/DPoint;)F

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

    .line 2333
    new-instance v0, Lcom/amap/api/location/DPoint;

    invoke-direct {v0}, Lcom/amap/api/location/DPoint;-><init>()V

    if-eqz p0, :cond_1

    .line 2338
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

    .line 2339
    invoke-virtual {v6}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v7

    add-double/2addr v2, v7

    .line 2340
    invoke-virtual {v6}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v6

    add-double/2addr v4, v6

    goto :goto_0

    .line 2343
    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    int-to-double v6, v1

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v2, v6

    .line 2342
    :try_start_1
    invoke-static {v2, v3}, Lcom/autonavi/aps/amapapi/utils/j;->b(D)D

    move-result-wide v1

    .line 2345
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    int-to-double v6, p0

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    div-double/2addr v4, v6

    .line 2344
    :try_start_2
    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/utils/j;->b(D)D

    move-result-wide v3

    .line 2346
    new-instance p0, Lcom/amap/api/location/DPoint;

    invoke-direct {p0, v1, v2, v3, v4}, Lcom/amap/api/location/DPoint;-><init>(DD)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object v0, p0

    goto :goto_1

    :catchall_0
    move-exception p0

    const-string v1, "GeoFenceUtil"

    const-string v2, "getPolygonCenter"

    .line 2349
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

    .line 1234
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 1239
    :try_start_0
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v2, :cond_b

    .line 1240
    :try_start_1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_b

    .line 1242
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 1244
    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "keyWords"

    .line 1245
    invoke-virtual {v2, v12}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "city"

    .line 1246
    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    const-string v13, "poiType"

    .line 1247
    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v13, "centerPoint"

    .line 1248
    invoke-virtual {v2, v13}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v13

    check-cast v13, Lcom/amap/api/location/DPoint;

    const-string v14, "searchSize"

    const/16 v7, 0xa

    .line 1249
    invoke-virtual {v2, v14, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v7

    const-string v14, "aroundRadius"

    const v6, 0x453b8000    # 3000.0f

    .line 1250
    invoke-virtual {v2, v14, v6}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;F)F

    move-result v2

    .line 1253
    invoke-static {v0, v12, v15, v13}, Lcom/amap/api/col/3sl/a;->a(ILjava/lang/String;Ljava/lang/String;Lcom/amap/api/location/DPoint;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 1255
    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    .line 1256
    invoke-virtual {v6, v3, v11}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v14, "pendingIntentAction"

    iget-object v9, v1, Lcom/amap/api/col/3sl/a;->d:Ljava/lang/String;

    .line 1257
    invoke-virtual {v6, v14, v9}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v9, "expiration"

    move-object/from16 v16, v15

    const-wide/16 v14, -0x1

    .line 1259
    invoke-virtual {v6, v9, v14, v15}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string v9, "activatesAction"

    iget v14, v1, Lcom/amap/api/col/3sl/a;->f:I

    .line 1260
    invoke-virtual {v6, v9, v14}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const-string v9, "fenceRadius"

    const/4 v14, 0x2

    const/4 v15, 0x1

    if-eq v0, v15, :cond_2

    if-eq v0, v14, :cond_1

    const/4 v15, 0x3

    if-eq v0, v15, :cond_0

    const/4 v2, 0x0

    :goto_0
    move-object v7, v2

    move-object/from16 v23, v4

    const/4 v2, 0x3

    const/4 v4, 0x2

    goto/16 :goto_1

    :cond_0
    :try_start_2
    iget-object v2, v1, Lcom/amap/api/col/3sl/a;->p:Lcom/amap/api/col/3sl/b;

    iget-object v7, v1, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    const-string v9, "http://restsdk.amap.com/v3/config/district?"

    .line 1282
    invoke-virtual {v2, v7, v9, v12}, Lcom/amap/api/col/3sl/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    goto :goto_0

    :cond_1
    const/4 v15, 0x3

    .line 1271
    :try_start_3
    invoke-virtual {v13}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v17

    .line 1270
    invoke-static/range {v17 .. v18}, Lcom/autonavi/aps/amapapi/utils/j;->b(D)D

    move-result-wide v17

    .line 1273
    invoke-virtual {v13}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v19

    .line 1272
    invoke-static/range {v19 .. v20}, Lcom/autonavi/aps/amapapi/utils/j;->b(D)D

    move-result-wide v19

    .line 1274
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Float;->intValue()I

    move-result v2

    const/high16 v13, 0x43480000    # 200.0f

    .line 1275
    invoke-virtual {v6, v9, v13}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    iget-object v13, v1, Lcom/amap/api/col/3sl/a;->p:Lcom/amap/api/col/3sl/b;

    iget-object v9, v1, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    const-string v21, "http://restsdk.amap.com/v3/place/around?"

    .line 1278
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-static/range {v17 .. v18}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v22

    .line 1279
    invoke-static/range {v19 .. v20}, Ljava/lang/String;->valueOf(D)Ljava/lang/String;

    move-result-object v20

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object/from16 v23, v4

    const/4 v4, 0x2

    move-object v14, v9

    move-object/from16 v17, v16

    const/4 v9, 0x3

    move-object/from16 v15, v21

    move-object/from16 v16, v12

    move-object/from16 v18, v7

    move-object/from16 v19, v22

    move-object/from16 v21, v2

    .line 1276
    :try_start_4
    invoke-virtual/range {v13 .. v21}, Lcom/amap/api/col/3sl/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v7, v2

    const/4 v2, 0x3

    goto :goto_1

    :cond_2
    move-object/from16 v23, v4

    move-object/from16 v17, v16

    const/4 v2, 0x3

    const/4 v4, 0x2

    const/high16 v13, 0x447a0000    # 1000.0f

    .line 1264
    invoke-virtual {v6, v9, v13}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    iget-object v13, v1, Lcom/amap/api/col/3sl/a;->p:Lcom/amap/api/col/3sl/b;

    iget-object v14, v1, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    const-string v15, "http://restsdk.amap.com/v3/place/text?"

    .line 1267
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v19

    move-object/from16 v16, v12

    .line 1265
    invoke-virtual/range {v13 .. v19}, Lcom/amap/api/col/3sl/b;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_1
    if-eqz v7, :cond_8

    const/4 v9, 0x1

    if-ne v9, v0, :cond_3

    .line 1291
    invoke-static {v7, v10, v6}, Lcom/amap/api/col/3sl/c;->a(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I

    move-result v9

    goto :goto_2

    :cond_3
    const/4 v9, 0x0

    :goto_2
    if-ne v4, v0, :cond_4

    .line 1295
    invoke-static {v7, v10, v6}, Lcom/amap/api/col/3sl/c;->b(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I

    move-result v9

    :cond_4
    if-ne v2, v0, :cond_5

    iget-object v0, v1, Lcom/amap/api/col/3sl/a;->q:Lcom/amap/api/col/3sl/c;

    .line 1299
    invoke-virtual {v0, v7, v10, v6}, Lcom/amap/api/col/3sl/c;->c(Ljava/lang/String;Ljava/util/List;Landroid/os/Bundle;)I

    move-result v9

    :cond_5
    const/16 v0, 0x2710

    if-ne v9, v0, :cond_7

    .line 1302
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 v0, 0x10

    const/16 v7, 0x10

    goto :goto_3

    .line 1305
    :cond_6
    invoke-direct {v1, v10}, Lcom/amap/api/col/3sl/a;->a(Ljava/util/List;)I

    move-result v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v7, :cond_a

    .line 1307
    :try_start_5
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    .line 1311
    :cond_7
    :try_start_6
    invoke-static {v9}, Lcom/amap/api/col/3sl/a;->d(I)I

    move-result v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    move v7, v0

    goto :goto_3

    :cond_8
    const/4 v7, 0x4

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_4

    :cond_9
    move-object/from16 v23, v4

    const/4 v9, 0x1

    const/4 v7, 0x1

    .line 1320
    :cond_a
    :goto_3
    :try_start_7
    invoke-virtual {v5, v3, v11}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "resultList"

    .line 1321
    invoke-virtual {v5, v0, v8}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    move v9, v7

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object/from16 v2, v23

    goto :goto_7

    :catchall_2
    move-exception v0

    move-object/from16 v23, v4

    :goto_4
    move-object/from16 v2, v23

    goto :goto_6

    :cond_b
    move-object/from16 v23, v4

    const/4 v9, 0x1

    :goto_5
    move-object/from16 v2, v23

    .line 1338
    invoke-virtual {v5, v2, v9}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/16 v2, 0x3e8

    .line 1339
    invoke-virtual {v1, v2, v5}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;)V

    return-void

    :catchall_3
    move-exception v0

    move-object v2, v4

    :goto_6
    const/4 v7, 0x0

    :goto_7
    :try_start_8
    const-string v3, "GeoFenceManager"

    const-string v4, "doAddGeoFenceNearby"

    .line 1335
    invoke-static {v0, v3, v4}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    const/16 v0, 0x8

    .line 1338
    invoke-virtual {v5, v2, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/16 v3, 0x3e8

    .line 1339
    invoke-virtual {v1, v3, v5}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;)V

    return-void

    :catchall_4
    move-exception v0

    const/16 v3, 0x3e8

    .line 1338
    invoke-virtual {v5, v2, v7}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1339
    invoke-virtual {v1, v3, v5}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;)V

    .line 1340
    goto :goto_9

    :goto_8
    throw v0

    :goto_9
    goto :goto_8
.end method

.method private static b(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/fence/GeoFence;)Z
    .locals 8

    const/4 v0, 0x0

    .line 2556
    :try_start_0
    invoke-static {p0, p1}, Lcom/amap/api/col/3sl/a;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/fence/GeoFence;)Z

    move-result p0

    const-wide/16 v1, -0x1

    const/4 v3, 0x1

    if-eqz p0, :cond_1

    .line 2559
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getEnterTime()J

    move-result-wide v4

    cmp-long p0, v4, v1

    if-nez p0, :cond_0

    .line 2562
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result p0

    if-eq p0, v3, :cond_2

    .line 2563
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Lcom/amap/api/fence/GeoFence;->setEnterTime(J)V

    .line 2564
    invoke-virtual {p1, v3}, Lcom/amap/api/fence/GeoFence;->setStatus(I)V

    goto :goto_2

    .line 2570
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result p0

    const/4 v1, 0x3

    if-eq p0, v1, :cond_2

    .line 2571
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v4

    .line 2572
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getEnterTime()J

    move-result-wide v6

    sub-long/2addr v4, v6

    const-wide/32 v6, 0x927c0

    cmp-long p0, v4, v6

    if-lez p0, :cond_2

    .line 2573
    invoke-virtual {p1, v1}, Lcom/amap/api/fence/GeoFence;->setStatus(I)V

    goto :goto_2

    .line 2580
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v4, 0x2

    if-eq p0, v4, :cond_2

    .line 2582
    :try_start_1
    invoke-virtual {p1, v4}, Lcom/amap/api/fence/GeoFence;->setStatus(I)V

    .line 2584
    invoke-virtual {p1, v1, v2}, Lcom/amap/api/fence/GeoFence;->setEnterTime(J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x1

    goto :goto_1

    :catchall_0
    move-exception p0

    const/4 v0, 0x1

    goto :goto_0

    :catchall_1
    move-exception p0

    :goto_0
    const-string p1, "Utils"

    const-string v1, "isFenceStatusChanged"

    .line 2588
    invoke-static {p0, p1, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_1
    move v3, v0

    :goto_2
    return v3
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

    .line 2491
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 2495
    :cond_0
    new-instance v0, Lcom/amap/api/location/DPoint;

    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v1

    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/amap/api/location/DPoint;-><init>(DD)V

    .line 2496
    invoke-static {v0, p1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/DPoint;Ljava/util/List;)Z

    move-result p0

    return p0
.end method

.method private c(Lcom/amap/api/fence/GeoFence;)I
    .locals 3

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    if-nez v1, :cond_0

    .line 1636
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 1638
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 1639
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_1
    const/16 v0, 0x11

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v1, "GeoFenceManager"

    const-string v2, "addGeoFence2List"

    .line 1648
    invoke-static {p1, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1650
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    const/16 v2, 0x8

    invoke-static {v1, v2, p1, v0}, Lcom/amap/api/col/3sl/a;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    const/16 v0, 0x8

    :goto_0
    return v0
.end method

.method private static d(I)I
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_0

    const/4 v2, 0x7

    if-eq p0, v2, :cond_0

    const/4 v3, 0x4

    if-eq p0, v3, :cond_0

    const/4 v4, 0x5

    if-eq p0, v4, :cond_0

    const/16 v4, 0x10

    if-eq p0, v4, :cond_0

    const/16 v4, 0x11

    if-eq p0, v4, :cond_0

    packed-switch p0, :pswitch_data_0

    const/16 v2, 0x8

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

    const-string v1, "searchErrCode is "

    .line 2684
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/String;

    const-string v2, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    invoke-static {v2, p0, v1, v0}, Lcom/amap/api/col/3sl/a;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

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

    .line 2071
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "geoFence"

    .line 2072
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const/16 p1, 0x3e9

    .line 2073
    invoke-virtual {p0, p1, v0}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;)V

    return-void
.end method

.method private j()V
    .locals 4

    const-string v0, "GeoFenceManger"

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/a;->o:Z

    const/4 v2, 0x1

    if-nez v1, :cond_0

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/a;->o:Z

    :cond_0
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/a;->n:Z

    if-eqz v1, :cond_1

    return-void

    .line 381
    :cond_1
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    if-nez v1, :cond_2

    .line 382
    new-instance v1, Lcom/amap/api/col/3sl/a$c;

    iget-object v3, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, p0, v3}, Lcom/amap/api/col/3sl/a$c;-><init>(Lcom/amap/api/col/3sl/a;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->h:Lcom/amap/api/col/3sl/a$c;

    goto :goto_0

    .line 384
    :cond_2
    new-instance v1, Lcom/amap/api/col/3sl/a$c;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/a$c;-><init>(Lcom/amap/api/col/3sl/a;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->h:Lcom/amap/api/col/3sl/a$c;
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
    new-instance v1, Lcom/amap/api/col/3sl/a$b;

    const-string v3, "fenceActionThread"

    invoke-direct {v1, v3}, Lcom/amap/api/col/3sl/a$b;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->l:Lcom/amap/api/col/3sl/a$b;

    const/4 v3, 0x5

    .line 401
    invoke-virtual {v1, v3}, Lcom/amap/api/col/3sl/a$b;->setPriority(I)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->l:Lcom/amap/api/col/3sl/a$b;

    .line 402
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/a$b;->start()V

    .line 403
    new-instance v1, Lcom/amap/api/col/3sl/a$a;

    iget-object v3, p0, Lcom/amap/api/col/3sl/a;->l:Lcom/amap/api/col/3sl/a$b;

    invoke-virtual {v3}, Lcom/amap/api/col/3sl/a$b;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v1, p0, v3}, Lcom/amap/api/col/3sl/a$a;-><init>(Lcom/amap/api/col/3sl/a;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->k:Lcom/amap/api/col/3sl/a$a;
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
    new-instance v1, Lcom/amap/api/col/3sl/b;

    iget-object v3, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    invoke-direct {v1, v3}, Lcom/amap/api/col/3sl/b;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->p:Lcom/amap/api/col/3sl/b;

    .line 416
    new-instance v1, Lcom/amap/api/col/3sl/c;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/c;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->q:Lcom/amap/api/col/3sl/c;

    .line 417
    new-instance v1, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v1}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    .line 418
    new-instance v1, Lcom/amap/api/location/AMapLocationClient;

    iget-object v3, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    invoke-direct {v1, v3}, Lcom/amap/api/location/AMapLocationClient;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    iget-object v3, p0, Lcom/amap/api/col/3sl/a;->w:Lcom/amap/api/location/AMapLocationListener;

    .line 419
    invoke-virtual {v1, v3}, Lcom/amap/api/location/AMapLocationClient;->setLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->a:Lcom/autonavi/aps/amapapi/utils/h;

    if-nez v1, :cond_3

    .line 422
    new-instance v1, Lcom/autonavi/aps/amapapi/utils/h;

    invoke-direct {v1}, Lcom/autonavi/aps/amapapi/utils/h;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->a:Lcom/autonavi/aps/amapapi/utils/h;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v1

    const-string v3, "initBase"

    .line 429
    invoke-static {v1, v0, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_2
    iput-boolean v2, p0, Lcom/amap/api/col/3sl/a;->n:Z

    :try_start_3
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->d:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v3, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    if-nez v3, :cond_4

    .line 439
    invoke-virtual {p0, v1}, Lcom/amap/api/col/3sl/a;->a(Ljava/lang/String;)Landroid/app/PendingIntent;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v1

    const-string v3, "init 4"

    .line 442
    invoke-static {v1, v0, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_3
    sget-boolean v0, Lcom/amap/api/col/3sl/a;->A:Z

    if-nez v0, :cond_5

    sput-boolean v2, Lcom/amap/api/col/3sl/a;->A:Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    const-string v1, "O020"

    const/4 v2, 0x0

    .line 447
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;Ljava/lang/String;Lorg/json/JSONObject;)V

    :cond_5
    return-void
.end method

.method private k()Z
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 1479
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 1483
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/fence/GeoFence;

    .line 1484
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

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->j:Ljava/lang/Object;

    .line 1609
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->h:Lcom/amap/api/col/3sl/a$c;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1611
    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/a$c;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_0
    iput-object v2, p0, Lcom/amap/api/col/3sl/a;->h:Lcom/amap/api/col/3sl/a$c;

    .line 1614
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

    .line 1616
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private m()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->i:Ljava/lang/Object;

    .line 1766
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->k:Lcom/amap/api/col/3sl/a$a;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 1771
    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/a$a;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_0
    iput-object v2, p0, Lcom/amap/api/col/3sl/a;->k:Lcom/amap/api/col/3sl/a$a;

    .line 1774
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

    .line 1776
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private n()V
    .locals 4

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/a;->y:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->k:Lcom/amap/api/col/3sl/a$a;

    if-eqz v0, :cond_2

    .line 1883
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->p()Z

    move-result v0

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    const/4 v0, 0x6

    .line 1884
    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V

    const/4 v0, 0x5

    .line 1886
    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V

    return-void

    :cond_1
    const/4 v0, 0x7

    .line 1889
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/a;->b(I)V

    .line 1891
    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V

    :cond_2
    return-void
.end method

.method private o()V
    .locals 1

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/a;->m:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    .line 2118
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/a;->b(I)V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_1

    .line 2121
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/a;->m:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private p()Z
    .locals 5

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->s:Lcom/amap/api/location/AMapLocation;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->s:Lcom/amap/api/location/AMapLocation;

    .line 2182
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/amap/api/col/3sl/a;->t:J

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

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->z:Ljava/lang/Object;

    .line 603
    monitor-enter v0

    .line 612
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    .line 614
    invoke-static {v2}, Lcom/amap/api/col/3sl/ih;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    const/4 v4, 0x0

    if-lt v2, v3, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    .line 615
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-lt v2, v3, :cond_0

    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    const/high16 v3, 0x2000000

    .line 616
    invoke-static {v2, v4, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    .line 618
    invoke-static {v2, v4, v1, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    :goto_0
    iput-object p1, p0, Lcom/amap/api/col/3sl/a;->d:Ljava/lang/String;

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    if-eqz p1, :cond_1

    .line 622
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 623
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/fence/GeoFence;

    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    .line 624
    invoke-virtual {v1, v2}, Lcom/amap/api/fence/GeoFence;->setPendingIntent(Landroid/app/PendingIntent;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->d:Ljava/lang/String;

    .line 625
    invoke-virtual {v1, v2}, Lcom/amap/api/fence/GeoFence;->setPendingIntentAction(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    :try_start_1
    const-string v1, "GeoFenceManager"

    const-string v2, "createPendingIntent"

    .line 632
    invoke-static {p1, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 634
    :cond_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    return-object p1

    :catchall_1
    move-exception p1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method

.method public final a()V
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/a;->o:Z

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/16 v3, 0xa

    .line 1360
    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "removeGeoFence"

    .line 1366
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(I)V
    .locals 3

    .line 652
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->j()V

    const/4 v0, 0x7

    if-gt p1, v0, :cond_0

    if-gtz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    .line 662
    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "activatesAction"

    .line 663
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/16 p1, 0x9

    const-wide/16 v1, 0x0

    .line 664
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "setActivateAction"

    .line 669
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final a(ILandroid/os/Bundle;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->j:Ljava/lang/Object;

    .line 1797
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->h:Lcom/amap/api/col/3sl/a$c;

    if-eqz v1, :cond_0

    .line 1803
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/a$c;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    .line 1804
    iput p1, v1, Landroid/os/Message;->what:I

    .line 1805
    invoke-virtual {v1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->h:Lcom/amap/api/col/3sl/a$c;

    .line 1806
    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/a$c;->sendMessage(Landroid/os/Message;)Z

    .line 1808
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

    .line 1810
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final a(ILandroid/os/Bundle;J)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->i:Ljava/lang/Object;

    .line 1704
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->k:Lcom/amap/api/col/3sl/a$a;

    if-eqz v1, :cond_0

    .line 1711
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/a$a;->obtainMessage()Landroid/os/Message;

    move-result-object v1

    .line 1712
    iput p1, v1, Landroid/os/Message;->what:I

    .line 1713
    invoke-virtual {v1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->k:Lcom/amap/api/col/3sl/a$a;

    .line 1714
    invoke-virtual {p1, v1, p3, p4}, Lcom/amap/api/col/3sl/a$a;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1716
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

    .line 1718
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final a(Landroid/os/Bundle;)V
    .locals 4

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    :try_start_0
    const-string v1, "activatesAction"

    .line 688
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    :cond_0
    iget p1, p0, Lcom/amap/api/col/3sl/a;->f:I

    if-eq p1, v0, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    if-eqz p1, :cond_1

    .line 693
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 694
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

    .line 695
    invoke-virtual {v1, v2}, Lcom/amap/api/fence/GeoFence;->setStatus(I)V

    const-wide/16 v2, -0x1

    .line 696
    invoke-virtual {v1, v2, v3}, Lcom/amap/api/fence/GeoFence;->setEnterTime(J)V

    goto :goto_0

    .line 699
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->n()V

    :cond_2
    iput v0, p0, Lcom/amap/api/col/3sl/a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doSetActivatesAction"

    .line 706
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/amap/api/fence/GeoFenceListener;)V
    .locals 0

    :try_start_0
    iput-object p1, p0, Lcom/amap/api/col/3sl/a;->e:Lcom/amap/api/fence/GeoFenceListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method final a(Lcom/amap/api/location/AMapLocation;)V
    .locals 3

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/a;->y:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_3

    .line 2025
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    if-eqz p1, :cond_3

    .line 2033
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 2034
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

    .line 2035
    invoke-virtual {v1}, Lcom/amap/api/fence/GeoFence;->isAble()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2038
    invoke-static {p1, v1}, Lcom/amap/api/col/3sl/a;->b(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/fence/GeoFence;)Z

    move-result v2

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/amap/api/col/3sl/a;->f:I

    .line 2040
    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/a;->a(Lcom/amap/api/fence/GeoFence;I)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2043
    invoke-virtual {v1, p1}, Lcom/amap/api/fence/GeoFence;->setCurrentLocation(Lcom/amap/api/location/AMapLocation;)V

    .line 2044
    invoke-direct {p0, v1}, Lcom/amap/api/col/3sl/a;->d(Lcom/amap/api/fence/GeoFence;)V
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

    .line 2050
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 0

    .line 739
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->clone()Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/a;->u:Lcom/amap/api/location/AMapLocationClientOption;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final a(Lcom/amap/api/location/DPoint;FLjava/lang/String;)V
    .locals 2

    .line 762
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->j()V

    .line 766
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "centerPoint"

    .line 767
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p1, "fenceRadius"

    .line 768
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    const-string p1, "customId"

    .line 769
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    const-wide/16 p2, 0x0

    .line 770
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string p3, "addRoundGeoFence"

    .line 775
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1140
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->j()V

    .line 1144
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "keyWords"

    .line 1145
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "customId"

    .line 1146
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x4

    const-wide/16 v1, 0x0

    .line 1147
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string v0, "addDistricetGeoFence"

    .line 1153
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/location/DPoint;FILjava/lang/String;)V
    .locals 2

    .line 1017
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->j()V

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

    .line 1030
    :cond_3
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "keyWords"

    .line 1031
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "poiType"

    .line 1032
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "centerPoint"

    .line 1033
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p1, "aroundRadius"

    .line 1034
    invoke-virtual {v0, p1, p4}, Landroid/os/Bundle;->putFloat(Ljava/lang/String;F)V

    const-string p1, "searchSize"

    .line 1035
    invoke-virtual {v0, p1, p5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "customId"

    .line 1036
    invoke-virtual {v0, p1, p6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x3

    const-wide/16 p2, 0x0

    .line 1037
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string p3, "addNearbyGeoFence"

    .line 1042
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 2

    .line 1086
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->j()V

    if-gtz p4, :cond_0

    const/16 p4, 0xa

    :cond_0
    const/16 v0, 0x19

    if-le p4, v0, :cond_1

    const/16 p4, 0x19

    .line 1096
    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "keyWords"

    .line 1097
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "poiType"

    .line 1098
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "city"

    .line 1099
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "searchSize"

    .line 1100
    invoke-virtual {v0, p1, p4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "customId"

    .line 1101
    invoke-virtual {v0, p1, p5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x2

    const-wide/16 p2, 0x0

    .line 1102
    invoke-virtual {p0, p1, v0, p2, p3}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string p3, "addKeywordGeoFence"

    .line 1104
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Z)V
    .locals 3

    .line 1423
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->j()V

    .line 1424
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "fid"

    .line 1425
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "ab"

    .line 1426
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/16 p1, 0xc

    const-wide/16 v1, 0x0

    .line 1427
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string v0, "setGeoFenceAble"

    .line 1429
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

    .line 858
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->j()V

    .line 862
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 863
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const-string p1, "pointList"

    .line 864
    invoke-virtual {v0, p1, v1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const-string p1, "customId"

    .line 865
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    const-wide/16 v1, 0x0

    .line 866
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "GeoFenceManager"

    const-string v0, "addPolygonGeoFence"

    .line 871
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/amap/api/fence/GeoFence;)Z
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    .line 1387
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 1393
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 1394
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v1, v4, :cond_1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/a;->o:Z

    .line 1398
    :cond_1
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v5, "fc"

    .line 1399
    invoke-virtual {v1, v5, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const/16 p1, 0xb

    .line 1400
    invoke-virtual {p0, p1, v1, v2, v3}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V

    return v4

    :cond_2
    return v0

    :cond_3
    :goto_0
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/a;->o:Z

    const/16 p1, 0xa

    const/4 v1, 0x0

    .line 1389
    invoke-virtual {p0, p1, v1, v2, v3}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v4

    :catchall_0
    move-exception p1

    const-string v1, "GeoFenceManager"

    const-string v2, "removeGeoFence(GeoFence)"

    .line 1406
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

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 1501
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 1503
    invoke-virtual {v0}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/ArrayList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    .line 1505
    :catchall_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0
.end method

.method final b(I)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->i:Ljava/lang/Object;

    .line 1738
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->k:Lcom/amap/api/col/3sl/a$a;

    if-eqz v1, :cond_0

    .line 1744
    invoke-virtual {v1, p1}, Lcom/amap/api/col/3sl/a$a;->removeMessages(I)V

    .line 1746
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

    .line 1748
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final b(Landroid/os/Bundle;)V
    .locals 11

    .line 789
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "customId"

    const/4 v3, 0x1

    if-eqz p1, :cond_3

    .line 791
    :try_start_1
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    const-string v1, "centerPoint"

    .line 795
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/DPoint;

    .line 796
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v1, :cond_2

    .line 800
    invoke-virtual {v1}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v5

    const-wide v7, 0x4056800000000000L    # 90.0

    const/4 v9, 0x0

    cmpl-double v10, v5, v7

    if-gtz v10, :cond_1

    .line 801
    invoke-virtual {v1}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v5

    const-wide v7, -0x3fa9800000000000L    # -90.0

    cmpg-double v10, v5, v7

    if-ltz v10, :cond_1

    .line 802
    invoke-virtual {v1}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v5

    const-wide v7, 0x4066800000000000L    # 180.0

    cmpl-double v10, v5, v7

    if-gtz v10, :cond_1

    .line 803
    invoke-virtual {v1}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v5

    const-wide v7, -0x3f99800000000000L    # -180.0

    cmpg-double v10, v5, v7

    if-gez v10, :cond_0

    goto :goto_0

    .line 813
    :cond_0
    invoke-direct {p0, p1, v9}, Lcom/amap/api/col/3sl/a;->a(Landroid/os/Bundle;Z)Lcom/amap/api/fence/GeoFence;

    move-result-object p1

    .line 814
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/a;->c(Lcom/amap/api/fence/GeoFence;)I

    move-result v3

    if-nez v3, :cond_4

    .line 816
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_1
    :goto_0
    const-string p1, "\u6dfb\u52a0\u56f4\u680f\u5931\u8d25"

    .line 805
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u7ecf\u7eac\u5ea6\u9519\u8bef\uff0c\u4f20\u5165\u7684\u7eac\u5ea6\uff1a"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 806
    invoke-virtual {v1}, Lcom/amap/api/location/DPoint;->getLatitude()D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v6, "\u4f20\u5165\u7684\u7ecf\u5ea6:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 807
    invoke-virtual {v1}, Lcom/amap/api/location/DPoint;->getLongitude()D

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v5, v9, [Ljava/lang/String;

    .line 805
    invoke-static {p1, v3, v1, v5}, Lcom/amap/api/col/3sl/a;->a(Ljava/lang/String;ILjava/lang/String;[Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    move-object v1, v4

    :cond_3
    move-object v4, v1

    .line 828
    :cond_4
    :goto_1
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string v1, "errorCode"

    .line 829
    invoke-virtual {p1, v1, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "resultList"

    .line 830
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 831
    invoke-virtual {p1, v2, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x3e8

    .line 832
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doAddGeoFenceRound"

    .line 838
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final b(Lcom/amap/api/fence/GeoFence;)V
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->z:Ljava/lang/Object;

    .line 1969
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    if-nez v1, :cond_0

    .line 1972
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1977
    monitor-exit v0

    return-void

    .line 1982
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 1983
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getFenceId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getCustomId()Ljava/lang/String;

    move-result-object v3

    .line 1984
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getStatus()I

    move-result v4

    const/4 v5, 0x0

    .line 1983
    invoke-static {p1, v2, v3, v4, v5}, Lcom/amap/api/col/3sl/a;->a(Lcom/amap/api/fence/GeoFence;Ljava/lang/String;Ljava/lang/String;II)Landroid/os/Bundle;

    move-result-object v2

    .line 1985
    invoke-virtual {v1, v2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->d:Ljava/lang/String;

    if-eqz v2, :cond_1

    .line 1988
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :cond_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    .line 1990
    invoke-static {v2}, Lcom/amap/api/col/3sl/ih;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1991
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 1992
    invoke-virtual {p1}, Lcom/amap/api/fence/GeoFence;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object p1

    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    invoke-virtual {p1, v2, v5, v1}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    .line 1994
    invoke-virtual {p1, v2, v5, v1}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V

    .line 1997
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

    .line 1999
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final c()V
    .locals 3

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/a;->n:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 1541
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    :cond_1
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/a;->o:Z

    if-eqz v0, :cond_2

    return-void

    .line 1555
    :cond_2
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->m()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_3

    .line 1558
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    .line 1559
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    :cond_3
    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->l:Lcom/amap/api/col/3sl/a$b;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->l:Lcom/amap/api/col/3sl/a$b;

    .line 1565
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/a$b;->quitSafely()Z

    :cond_4
    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->l:Lcom/amap/api/col/3sl/a$b;

    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->p:Lcom/amap/api/col/3sl/b;

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->z:Ljava/lang/Object;

    .line 1574
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    if-eqz v2, :cond_5

    .line 1576
    invoke-virtual {v2}, Landroid/app/PendingIntent;->cancel()V

    :cond_5
    iput-object v1, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    .line 1579
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1581
    :try_start_2
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->l()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->a:Lcom/autonavi/aps/amapapi/utils/h;

    if-eqz v0, :cond_6

    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    .line 1585
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/utils/h;->b(Landroid/content/Context;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 1579
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    :cond_6
    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/a;->m:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/a;->n:Z

    return-void
.end method

.method final c(I)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->z:Ljava/lang/Object;

    .line 1933
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    if-nez v1, :cond_0

    .line 1939
    monitor-exit v0

    return-void

    .line 1944
    :cond_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const/4 v2, 0x4

    const/4 v3, 0x0

    .line 1945
    invoke-static {v3, v3, v3, v2, p1}, Lcom/amap/api/col/3sl/a;->a(Lcom/amap/api/fence/GeoFence;Ljava/lang/String;Ljava/lang/String;II)Landroid/os/Bundle;

    move-result-object p1

    .line 1947
    invoke-virtual {v1, p1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->c:Landroid/app/PendingIntent;

    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->b:Landroid/content/Context;

    const/4 v3, 0x0

    .line 1948
    invoke-virtual {p1, v2, v3, v1}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V

    .line 1949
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

    .line 1952
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final c(Landroid/os/Bundle;)V
    .locals 6

    .line 887
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "customId"

    const/4 v3, 0x1

    if-eqz p1, :cond_2

    .line 889
    :try_start_1
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    const-string v1, "pointList"

    .line 894
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    .line 895
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v1, :cond_1

    .line 896
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v5, 0x2

    if-gt v1, v5, :cond_0

    goto :goto_0

    .line 903
    :cond_0
    invoke-direct {p0, p1, v3}, Lcom/amap/api/col/3sl/a;->a(Landroid/os/Bundle;Z)Lcom/amap/api/fence/GeoFence;

    move-result-object p1

    .line 904
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/a;->c(Lcom/amap/api/fence/GeoFence;)I

    move-result v3

    if-nez v3, :cond_1

    .line 906
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    :goto_0
    move-object v1, v4

    .line 917
    :cond_2
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 918
    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "errorCode"

    .line 919
    invoke-virtual {p1, v1, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "resultList"

    .line 920
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const/16 v0, 0x3e8

    .line 921
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doAddGeoFencePolygon"

    .line 927
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final d()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_0

    .line 2089
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->o()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v1, 0x1

    .line 2090
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationCacheEnable(Z)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v2, 0x0

    .line 2091
    invoke-virtual {v0, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setNeedAddress(Z)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2092
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocation(Z)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2093
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClient;->setLocationOption(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    .line 2094
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "doStartOnceLocation"

    .line 2101
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final d(Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x2

    .line 1060
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3sl/a;->b(ILandroid/os/Bundle;)V

    return-void
.end method

.method final e()V
    .locals 5

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/a;->y:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->s:Lcom/amap/api/location/AMapLocation;

    .line 2214
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->s:Lcom/amap/api/location/AMapLocation;

    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 2222
    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/a;->a(Lcom/amap/api/location/AMapLocation;Ljava/util/List;)F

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

    .line 2227
    invoke-virtual {p0, v2}, Lcom/amap/api/col/3sl/a;->b(I)V

    .line 2228
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "interval"

    const-wide/16 v2, 0x7d0

    .line 2229
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const/16 v1, 0x8

    const-wide/16 v2, 0x1f4

    .line 2230
    invoke-virtual {p0, v1, v0, v2, v3}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V

    return-void

    :cond_3
    const v3, 0x459c4000    # 5000.0f

    const/4 v4, 0x0

    cmpg-float v3, v0, v3

    if-gez v3, :cond_4

    .line 2233
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->o()V

    .line 2234
    invoke-virtual {p0, v2}, Lcom/amap/api/col/3sl/a;->b(I)V

    const-wide/16 v0, 0x2710

    .line 2235
    invoke-virtual {p0, v2, v4, v0, v1}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V

    return-void

    .line 2238
    :cond_4
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->o()V

    .line 2239
    invoke-virtual {p0, v2}, Lcom/amap/api/col/3sl/a;->b(I)V

    const/high16 v3, 0x457a0000    # 4000.0f

    sub-float/2addr v0, v3

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v0, v3

    mul-float v0, v0, v1

    float-to-long v0, v0

    .line 2240
    invoke-virtual {p0, v2, v4, v0, v1}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "doCheckLocationPolicy"

    .line 2244
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final e(Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x1

    .line 1121
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3sl/a;->b(ILandroid/os/Bundle;)V

    return-void
.end method

.method public final f()V
    .locals 4

    .line 2736
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->j()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/a;->y:Z

    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    const/16 v3, 0xd

    .line 2738
    invoke-virtual {p0, v3, v0, v1, v2}, Lcom/amap/api/col/3sl/a;->a(ILandroid/os/Bundle;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "pauseGeoFence"

    .line 2744
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final f(Landroid/os/Bundle;)V
    .locals 1

    const/4 v0, 0x3

    .line 1166
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3sl/a;->b(ILandroid/os/Bundle;)V

    return-void
.end method

.method final g()V
    .locals 3

    const/4 v0, 0x7

    .line 2751
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/a;->b(I)V

    const/16 v0, 0x8

    .line 2752
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/a;->b(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_0

    .line 2754
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/a;->m:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "doPauseGeoFence"

    .line 2758
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final g(Landroid/os/Bundle;)V
    .locals 4

    if-eqz p1, :cond_6

    .line 1440
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "fid"

    .line 1446
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1447
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    const-string v1, "ab"

    const/4 v2, 0x1

    .line 1450
    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    if-eqz v1, :cond_3

    .line 1452
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 1453
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/fence/GeoFence;

    .line 1454
    invoke-virtual {v2}, Lcom/amap/api/fence/GeoFence;->getFenceId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 1455
    invoke-virtual {v2, p1}, Lcom/amap/api/fence/GeoFence;->setAble(Z)V

    :cond_3
    if-nez p1, :cond_4

    .line 1461
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->k()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1462
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/a;->g()V

    return-void

    .line 1465
    :cond_4
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->n()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doSetGeoFenceAble"

    .line 1468
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    :goto_0
    return-void
.end method

.method public final h()V
    .locals 3

    .line 2779
    :try_start_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->j()V

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/a;->y:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/a;->y:Z

    .line 2783
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->n()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "GeoFenceManager"

    const-string v2, "resumeGeoFence"

    .line 2790
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final h(Landroid/os/Bundle;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    if-eqz v0, :cond_2

    const-string v0, "fc"

    .line 1514
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/amap/api/fence/GeoFence;

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 1515
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 1516
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->g:Ljava/util/ArrayList;

    .line 1518
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-gtz p1, :cond_1

    .line 1519
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/a;->c()V

    return-void

    .line 1521
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->n()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method final i(Landroid/os/Bundle;)V
    .locals 3

    if-eqz p1, :cond_3

    .line 1833
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "errorCode"

    .line 1838
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const-string v1, "resultList"

    .line 1839
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    if-nez v1, :cond_0

    .line 1841
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :cond_0
    const-string v2, "customId"

    .line 1843
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1

    const-string p1, ""

    :cond_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/a;->e:Lcom/amap/api/fence/GeoFenceListener;

    if-eqz v2, :cond_2

    .line 1853
    invoke-virtual {v1}, Ljava/util/ArrayList;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    invoke-interface {v2, v1, v0, p1}, Lcom/amap/api/fence/GeoFenceListener;->onGeoFenceCreateFinished(Ljava/util/List;ILjava/lang/String;)V

    :cond_2
    if-nez v0, :cond_3

    .line 1859
    invoke-direct {p0}, Lcom/amap/api/col/3sl/a;->n()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "resultAddGeoFenceFinished"

    .line 1868
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    :goto_0
    return-void
.end method

.method public final i()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/a;->y:Z

    return v0
.end method

.method final j(Landroid/os/Bundle;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    if-eqz v0, :cond_1

    const-wide/16 v0, 0x7d0

    if-eqz p1, :cond_0

    .line 2144
    invoke-virtual {p1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "interval"

    .line 2145
    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v2, 0x0

    .line 2147
    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocation(Z)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2148
    invoke-virtual {p1, v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setInterval(J)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v0, 0x1

    .line 2149
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationCacheEnable(Z)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2150
    invoke-virtual {p1, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setNeedAddress(Z)Lcom/amap/api/location/AMapLocationClientOption;

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    iget-object v1, p0, Lcom/amap/api/col/3sl/a;->u:Lcom/amap/api/location/AMapLocationClientOption;

    .line 2151
    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocationClient;->setLocationOption(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/a;->m:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    .line 2156
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/a;->r:Lcom/amap/api/location/AMapLocationClient;

    .line 2157
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/a;->m:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "GeoFenceManager"

    const-string v1, "doStartContinueLocation"

    .line 2162
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

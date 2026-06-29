.class public final Lcom/amap/api/col/3l/e;
.super Ljava/lang/Object;
.source "ApsManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/e$a;,
        Lcom/amap/api/col/3l/e$b;
    }
.end annotation


# static fields
.field static g:Z = false


# instance fields
.field a:Ljava/lang/String;

.field b:Lcom/amap/api/col/3l/e$b;

.field c:Lcom/amap/api/location/AMapLocation;

.field d:Lcom/amap/api/col/3l/e$a;

.field e:Landroid/content/Context;

.field f:Lcom/autonavi/aps/amapapi/b;

.field h:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Landroid/os/Messenger;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field i:Lcom/autonavi/aps/amapapi/utils/g;

.field j:J

.field k:J

.field l:Ljava/lang/String;

.field m:Lcom/amap/api/location/AMapLocationClientOption;

.field n:Lcom/amap/api/location/AMapLocationClientOption;

.field private o:Z

.field private p:Z

.field private q:J

.field private r:J

.field private s:Lcom/autonavi/aps/amapapi/model/a;

.field private t:J

.field private u:I

.field private v:Lcom/amap/api/col/3l/j;

.field private w:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/os/Messenger;",
            ">;"
        }
    .end annotation
.end field

.field private x:J

.field private y:Z

.field private z:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 56
    iput-boolean v0, p0, Lcom/amap/api/col/3l/e;->o:Z

    .line 57
    iput-boolean v0, p0, Lcom/amap/api/col/3l/e;->p:Z

    const/4 v1, 0x0

    .line 58
    iput-object v1, p0, Lcom/amap/api/col/3l/e;->a:Ljava/lang/String;

    .line 63
    iput-object v1, p0, Lcom/amap/api/col/3l/e;->b:Lcom/amap/api/col/3l/e$b;

    const-wide/16 v2, 0x0

    .line 67
    iput-wide v2, p0, Lcom/amap/api/col/3l/e;->q:J

    .line 72
    iput-wide v2, p0, Lcom/amap/api/col/3l/e;->r:J

    .line 76
    iput-object v1, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 80
    iput-object v1, p0, Lcom/amap/api/col/3l/e;->c:Lcom/amap/api/location/AMapLocation;

    .line 84
    iput-wide v2, p0, Lcom/amap/api/col/3l/e;->t:J

    .line 88
    iput v0, p0, Lcom/amap/api/col/3l/e;->u:I

    .line 89
    iput-object v1, p0, Lcom/amap/api/col/3l/e;->d:Lcom/amap/api/col/3l/e$a;

    .line 90
    iput-object v1, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    .line 91
    iput-object v1, p0, Lcom/amap/api/col/3l/e;->v:Lcom/amap/api/col/3l/j;

    .line 92
    iput-object v1, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    .line 100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/e;->h:Ljava/util/HashMap;

    .line 101
    iput-object v1, p0, Lcom/amap/api/col/3l/e;->i:Lcom/autonavi/aps/amapapi/utils/g;

    .line 106
    iput-wide v2, p0, Lcom/amap/api/col/3l/e;->j:J

    .line 107
    iput-wide v2, p0, Lcom/amap/api/col/3l/e;->k:J

    .line 114
    iput-wide v2, p0, Lcom/amap/api/col/3l/e;->x:J

    .line 202
    iput-object v1, p0, Lcom/amap/api/col/3l/e;->l:Ljava/lang/String;

    const/4 v0, 0x1

    .line 317
    iput-boolean v0, p0, Lcom/amap/api/col/3l/e;->y:Z

    const-string v0, ""

    .line 318
    iput-object v0, p0, Lcom/amap/api/col/3l/e;->z:Ljava/lang/String;

    .line 410
    iput-object v1, p0, Lcom/amap/api/col/3l/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    .line 411
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/e;->n:Lcom/amap/api/location/AMapLocationClientOption;

    .line 49
    iput-object p1, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/e;Lcom/amap/api/col/3l/j;)Lcom/amap/api/col/3l/j;
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/amap/api/col/3l/e;->v:Lcom/amap/api/col/3l/j;

    return-object p1
.end method

.method private static a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 2

    .line 327
    :try_start_0
    new-instance v0, Lcom/autonavi/aps/amapapi/model/a;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/model/a;-><init>(Ljava/lang/String;)V

    .line 328
    invoke-virtual {v0, p0}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    .line 329
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    const-string p1, "ApsServiceCore"

    const-string v0, "newInstanceAMapLoc"

    .line 332
    invoke-static {p0, p1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private a(Landroid/os/Bundle;)V
    .locals 2

    .line 373
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/e;->o:Z

    if-eqz v0, :cond_1

    .line 378
    iget-object p1, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    if-eqz p1, :cond_0

    .line 379
    iget-object p1, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/b;->a()V

    :cond_0
    return-void

    .line 386
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Landroid/content/Context;)V

    if-eqz p1, :cond_2

    const-string v0, "optBundle"

    .line 388
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 389
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Landroid/os/Bundle;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/e;->n:Lcom/amap/api/location/AMapLocationClientOption;

    .line 391
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object v0, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/b;->a(Landroid/content/Context;)V

    .line 392
    iget-object p1, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/b;->b()V

    .line 393
    iget-object p1, p0, Lcom/amap/api/col/3l/e;->n:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/e;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 394
    iget-object p1, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/b;->c()V

    const/4 p1, 0x1

    .line 395
    iput-boolean p1, p0, Lcom/amap/api/col/3l/e;->o:Z

    .line 396
    iput-boolean p1, p0, Lcom/amap/api/col/3l/e;->y:Z

    const-string p1, ""

    .line 397
    iput-object p1, p0, Lcom/amap/api/col/3l/e;->z:Ljava/lang/String;

    .line 398
    iget-object p1, p0, Lcom/amap/api/col/3l/e;->w:Ljava/util/List;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3l/e;->w:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_3

    .line 399
    invoke-direct {p0}, Lcom/amap/api/col/3l/e;->e()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    const/4 v0, 0x0

    .line 402
    iput-boolean v0, p0, Lcom/amap/api/col/3l/e;->y:Z

    .line 403
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 404
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/e;->z:Ljava/lang/String;

    const-string v0, "ApsServiceCore"

    const-string v1, "init"

    .line 405
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/os/Messenger;)V
    .locals 1

    .line 312
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->h:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static a(Landroid/os/Messenger;ILandroid/os/Bundle;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 808
    :try_start_0
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 809
    invoke-virtual {v0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 810
    iput p1, v0, Landroid/os/Message;->what:I

    .line 811
    invoke-virtual {p0, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "ApsServiceCore"

    const-string p2, "sendMessage"

    .line 814
    invoke-static {p0, p1, p2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private a(Landroid/os/Messenger;Landroid/os/Bundle;)V
    .locals 1

    if-eqz p2, :cond_2

    .line 827
    :try_start_0
    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    .line 830
    :cond_0
    iget-boolean p2, p0, Lcom/amap/api/col/3l/e;->p:Z

    if-eqz p2, :cond_1

    return-void

    :cond_1
    const/4 p2, 0x1

    .line 833
    iput-boolean p2, p0, Lcom/amap/api/col/3l/e;->p:Z

    .line 839
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/e;->b(Landroid/os/Messenger;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ApsServiceCore"

    const-string v0, "doInitAuth"

    .line 841
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private a(Landroid/os/Messenger;Lcom/amap/api/location/AMapLocation;Ljava/lang/String;Lcom/autonavi/aps/amapapi/a;)V
    .locals 2

    .line 854
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 855
    const-class v1, Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v1, "loc"

    .line 856
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p2, "nb"

    .line 857
    invoke-virtual {v0, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "statics"

    .line 858
    invoke-virtual {v0, p2, p4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 859
    iget-object p2, p0, Lcom/amap/api/col/3l/e;->h:Ljava/util/HashMap;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide p3

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p2, 0x1

    .line 860
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Messenger;ILandroid/os/Bundle;)V

    return-void
.end method

.method private a(Landroid/os/Messenger;Ljava/lang/String;)V
    .locals 3

    .line 1086
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1087
    const-class v1, Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 1088
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->i()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    const-string v2, "I_MAX_GEO_DIS"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1089
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->i()I

    move-result v1

    const-string v2, "I_MIN_GEO_DIS"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1090
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->c:Lcom/amap/api/location/AMapLocation;

    const-string v2, "loc"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "COARSE_LOC"

    .line 1091
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x67

    .line 1092
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Messenger;ILandroid/os/Bundle;)V

    return-void

    :cond_0
    const/4 p2, 0x6

    .line 1094
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Messenger;ILandroid/os/Bundle;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/e;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/amap/api/col/3l/e;->f()V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/e;Landroid/os/Bundle;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/e;Landroid/os/Messenger;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Messenger;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/e;Landroid/os/Messenger;Landroid/os/Bundle;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Messenger;Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/e;Landroid/os/Messenger;Lcom/amap/api/location/AMapLocation;Ljava/lang/String;Lcom/autonavi/aps/amapapi/a;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Messenger;Lcom/amap/api/location/AMapLocation;Ljava/lang/String;Lcom/autonavi/aps/amapapi/a;)V

    return-void
.end method

.method private a(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 2

    .line 417
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    if-eqz v0, :cond_0

    .line 418
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    :cond_0
    if-eqz p1, :cond_5

    .line 422
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isKillProcess()Z

    move-result v0

    sput-boolean v0, Lcom/amap/api/col/3l/e;->g:Z

    .line 423
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    if-eqz v0, :cond_4

    .line 424
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3l/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v1

    if-ne v0, v1, :cond_1

    .line 425
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3l/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v1

    if-ne v0, v1, :cond_1

    .line 426
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3l/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    .line 427
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v1

    if-eq v0, v1, :cond_2

    :cond_1
    const-wide/16 v0, 0x0

    .line 429
    iput-wide v0, p0, Lcom/amap/api/col/3l/e;->r:J

    .line 431
    :cond_2
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3l/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v1

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3l/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v1

    if-eq v0, v1, :cond_4

    :cond_3
    const/4 v0, 0x0

    .line 432
    iput-object v0, p0, Lcom/amap/api/col/3l/e;->c:Lcom/amap/api/location/AMapLocation;

    .line 436
    :cond_4
    iput-object p1, p0, Lcom/amap/api/col/3l/e;->m:Lcom/amap/api/location/AMapLocationClientOption;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ApsServiceCore"

    const-string v1, "setExtra"

    .line 439
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static b(Landroid/os/Bundle;)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 3

    const-string v0, "APSManager"

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "optBundle"

    .line 872
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    .line 873
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Landroid/os/Bundle;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v2, "d"

    .line 875
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 876
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 877
    invoke-static {p0}, Lcom/amap/api/col/3l/fm;->a(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_2
    const-string v2, "doLocation setUmidToken"

    .line 880
    invoke-static {p0, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    const-string v2, "parseBundle"

    .line 883
    invoke-static {p0, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-object v1
.end method

.method static synthetic b(Ljava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 1

    const/16 v0, 0xa

    .line 46
    invoke-static {v0, p0}, Lcom/amap/api/col/3l/e;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p0

    return-object p0
.end method

.method static synthetic b(Lcom/amap/api/col/3l/e;)Ljava/util/List;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/amap/api/col/3l/e;->w:Ljava/util/List;

    return-object p0
.end method

.method private b(Landroid/os/Messenger;)V
    .locals 3

    .line 346
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/b;->f()V

    .line 358
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->l()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 359
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "installMockApp"

    const/4 v2, 0x1

    .line 360
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/16 v1, 0x9

    .line 361
    invoke-static {p1, v1, v0}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Messenger;ILandroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ApsServiceCore"

    const-string v1, "initAuth"

    .line 364
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private b(Landroid/os/Messenger;Landroid/os/Bundle;)V
    .locals 11

    const-string v0, "#0901"

    const-string v1, "#0801"

    const-string v2, "ApsServiceCore"

    if-eqz p2, :cond_c

    .line 890
    :try_start_0
    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_5

    .line 893
    :cond_0
    new-instance v3, Lcom/autonavi/aps/amapapi/a;

    invoke-direct {v3}, Lcom/autonavi/aps/amapapi/a;-><init>()V

    const-string v4, "conitue"

    .line 894
    invoke-virtual {v3, v4}, Lcom/autonavi/aps/amapapi/a;->e(Ljava/lang/String;)V

    .line 895
    invoke-static {p2}, Lcom/amap/api/col/3l/e;->b(Landroid/os/Bundle;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object p2

    .line 896
    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/e;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 897
    iget-object v4, p0, Lcom/amap/api/col/3l/e;->h:Ljava/util/HashMap;

    invoke-virtual {v4, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 898
    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v4

    if-nez v4, :cond_1

    .line 899
    iget-object v4, p0, Lcom/amap/api/col/3l/e;->h:Ljava/util/HashMap;

    invoke-virtual {v4, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 900
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v6

    sub-long/2addr v6, v4

    const-wide/16 v4, 0x320

    cmp-long v8, v6, v4

    if-gez v8, :cond_1

    return-void

    .line 904
    :cond_1
    iget-boolean v4, p0, Lcom/amap/api/col/3l/e;->y:Z

    const/4 v5, 0x0

    if-nez v4, :cond_2

    const/16 p2, 0x9

    .line 905
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "init error : "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lcom/amap/api/col/3l/e;->z:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v1}, Lcom/amap/api/col/3l/e;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 906
    invoke-virtual {v3, v0}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 908
    iget-object p2, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    iget-object v0, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->k()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0, v3}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Messenger;Lcom/amap/api/location/AMapLocation;Ljava/lang/String;Lcom/autonavi/aps/amapapi/a;)V

    const/16 p1, 0x82b

    .line 909
    invoke-static {v5, p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    return-void

    .line 913
    :cond_2
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v6

    .line 915
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v0

    const/4 v4, 0x3

    if-eqz v0, :cond_3

    iget-wide v8, p0, Lcom/amap/api/col/3l/e;->r:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x258

    cmp-long v0, v6, v8

    if-gez v0, :cond_3

    .line 918
    iget-object p2, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    iget-object v0, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->k()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0, v3}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Messenger;Lcom/amap/api/location/AMapLocation;Ljava/lang/String;Lcom/autonavi/aps/amapapi/a;)V

    .line 919
    iget-object p1, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object p2, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {p1, p2, v4}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/model/a;I)V

    return-void

    .line 921
    :cond_3
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Lcom/autonavi/aps/amapapi/a;->c(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v0, 0x8

    .line 923
    :try_start_1
    iget-object v6, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    invoke-virtual {v6, v3}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v6

    iput-object v6, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 924
    invoke-virtual {v6}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v6

    const/4 v7, 0x6

    const/4 v8, 0x2

    if-eq v6, v7, :cond_6

    iget-object v6, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 925
    invoke-virtual {v6}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v6

    const/4 v7, 0x5

    if-ne v6, v7, :cond_4

    goto :goto_0

    .line 928
    :cond_4
    iget-object v6, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v6}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v6

    if-ne v6, v8, :cond_5

    .line 929
    iget-object v6, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object v7, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v6, v7, v4}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/model/a;I)V

    goto :goto_1

    .line 930
    :cond_5
    iget-object v4, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v4}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v4

    const/4 v6, 0x4

    if-ne v4, v6, :cond_7

    .line 931
    iget-object v4, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object v7, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v4, v7, v6}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/model/a;I)V

    goto :goto_1

    .line 927
    :cond_6
    :goto_0
    iget-object v4, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object v6, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v4, v6, v8}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/model/a;I)V

    .line 938
    :cond_7
    :goto_1
    iget-object v4, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object v6, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v4, v6}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/model/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v4

    iput-object v4, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v4

    const/16 v6, 0x821

    .line 955
    :try_start_2
    invoke-static {v5, v6}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    .line 956
    invoke-virtual {v3, v1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 957
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "loc error : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/amap/api/col/3l/e;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v6

    iput-object v6, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    const-string v6, "run part2"

    .line 958
    invoke-static {v4, v2, v6}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 961
    :goto_2
    iget-object v4, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-static {v4}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 962
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v6

    iput-wide v6, p0, Lcom/amap/api/col/3l/e;->r:J

    .line 964
    :cond_8
    iget-object v4, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    if-nez v4, :cond_9

    const-string v4, "loc is null#0801"

    .line 965
    invoke-static {v0, v4}, Lcom/amap/api/col/3l/e;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 966
    invoke-virtual {v3, v1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 973
    :cond_9
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    if-eqz v0, :cond_a

    .line 974
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->k()Ljava/lang/String;

    move-result-object v5

    .line 975
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->clone()Lcom/amap/api/location/AMapLocation;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v10, v5

    move-object v5, v0

    move-object v0, v10

    goto :goto_3

    :cond_a
    move-object v0, v5

    .line 978
    :goto_3
    :try_start_3
    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/amap/api/col/3l/e;->v:Lcom/amap/api/col/3l/j;

    if-eqz v1, :cond_b

    .line 979
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->v:Lcom/amap/api/col/3l/j;

    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocationClientOption;->getLastLocationLifeCycle()J

    move-result-wide v6

    invoke-virtual {v1, v5, v0, v6, v7}, Lcom/amap/api/col/3l/j;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;J)Lcom/amap/api/location/AMapLocation;

    move-result-object p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v5, p2

    goto :goto_4

    :catchall_1
    move-exception p2

    :try_start_4
    const-string v1, "fixLastLocation"

    .line 982
    invoke-static {p2, v2, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 985
    :cond_b
    :goto_4
    invoke-direct {p0, p1, v5, v0, v3}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Messenger;Lcom/amap/api/location/AMapLocation;Ljava/lang/String;Lcom/autonavi/aps/amapapi/a;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return-void

    :catchall_2
    move-exception p1

    const-string p2, "doLocation"

    .line 992
    invoke-static {p1, v2, p2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    :goto_5
    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3l/e;Landroid/os/Messenger;Landroid/os/Bundle;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/e;->b(Landroid/os/Messenger;Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic c(Lcom/amap/api/col/3l/e;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/amap/api/col/3l/e;->e()V

    return-void
.end method

.method public static d()V
    .locals 1

    const/4 v0, 0x0

    .line 1138
    sput-boolean v0, Lcom/amap/api/col/3l/e;->g:Z

    return-void
.end method

.method private e()V
    .locals 3

    .line 776
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 781
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    if-eqz v0, :cond_1

    .line 785
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    if-eqz v0, :cond_1

    .line 786
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object v1, p0, Lcom/amap/api/col/3l/e;->d:Lcom/amap/api/col/3l/e$a;

    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/b;->a(Landroid/os/Handler;)V

    .line 787
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/b;->g()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ApsServiceCore"

    const-string v2, "startColl"

    .line 795
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private f()V
    .locals 3

    .line 1006
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/a;->c(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ApsServiceCore"

    const-string v2, "doCallOtherSer"

    .line 1013
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 119
    :try_start_0
    new-instance v0, Lcom/autonavi/aps/amapapi/utils/g;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/utils/g;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/e;->i:Lcom/autonavi/aps/amapapi/utils/g;

    .line 122
    new-instance v0, Lcom/amap/api/col/3l/e$b;

    const-string v1, "amapLocCoreThread"

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3l/e$b;-><init>(Lcom/amap/api/col/3l/e;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/e;->b:Lcom/amap/api/col/3l/e$b;

    const/4 v1, 0x5

    .line 123
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/e$b;->setPriority(I)V

    .line 124
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->b:Lcom/amap/api/col/3l/e$b;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/e$b;->start()V

    .line 125
    new-instance v0, Lcom/amap/api/col/3l/e$a;

    iget-object v1, p0, Lcom/amap/api/col/3l/e;->b:Lcom/amap/api/col/3l/e$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/e$b;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3l/e$a;-><init>(Lcom/amap/api/col/3l/e;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/e;->d:Lcom/amap/api/col/3l/e$a;

    .line 126
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/e;->w:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ApsServiceCore"

    const-string v2, "onCreate"

    .line 129
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Landroid/content/Intent;)V
    .locals 3

    const-string v0, "as"

    .line 146
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 148
    iget-object p1, p0, Lcom/amap/api/col/3l/e;->d:Lcom/amap/api/col/3l/e$a;

    if-eqz p1, :cond_0

    const/16 v0, 0x9

    const-wide/16 v1, 0x64

    .line 149
    invoke-virtual {p1, v0, v1, v2}, Lcom/amap/api/col/3l/e$a;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return-void
.end method

.method final a(Landroid/os/Messenger;Landroid/os/Bundle;Ljava/lang/String;)V
    .locals 10

    if-eqz p2, :cond_8

    .line 1026
    :try_start_0
    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const-string v0, "lat"

    .line 1029
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-string v2, "lon"

    .line 1030
    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    const-string v4, "radius"

    .line 1031
    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v4

    const-string v5, "time"

    .line 1032
    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    const-string v7, "FINE_LOC"

    .line 1034
    invoke-virtual {v7, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_1

    .line 1035
    new-instance v7, Lcom/amap/api/location/AMapLocation;

    const-string v9, "gps"

    invoke-direct {v7, v9}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    .line 1036
    invoke-virtual {v7, v0, v1}, Lcom/amap/api/location/AMapLocation;->setLatitude(D)V

    .line 1037
    invoke-virtual {v7, v8}, Lcom/amap/api/location/AMapLocation;->setLocationType(I)V

    .line 1038
    invoke-virtual {v7, v2, v3}, Lcom/amap/api/location/AMapLocation;->setLongitude(D)V

    .line 1039
    invoke-virtual {v7, v4}, Lcom/amap/api/location/AMapLocation;->setAccuracy(F)V

    .line 1040
    invoke-virtual {v7, v5, v6}, Lcom/amap/api/location/AMapLocation;->setTime(J)V

    .line 1041
    iget-object v4, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    invoke-virtual {v4, v7}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/amap/api/location/AMapLocation;)V

    .line 1044
    :cond_1
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->h()Z

    move-result v4

    if-nez v4, :cond_2

    return-void

    .line 1047
    :cond_2
    invoke-static {p2}, Lcom/amap/api/col/3l/e;->b(Landroid/os/Bundle;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 1048
    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v5

    if-nez v5, :cond_3

    goto/16 :goto_1

    .line 1051
    :cond_3
    invoke-direct {p0, v4}, Lcom/amap/api/col/3l/e;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 1056
    iget-object v4, p0, Lcom/amap/api/col/3l/e;->c:Lcom/amap/api/location/AMapLocation;

    const/high16 v5, -0x40800000    # -1.0f

    if-eqz v4, :cond_4

    const/4 v4, 0x4

    new-array v4, v4, [D

    const/4 v6, 0x0

    aput-wide v0, v4, v6

    aput-wide v2, v4, v8

    const/4 v6, 0x2

    .line 1057
    iget-object v7, p0, Lcom/amap/api/col/3l/e;->c:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v7}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v7

    aput-wide v7, v4, v6

    iget-object v6, p0, Lcom/amap/api/col/3l/e;->c:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v6}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v6

    const/4 v8, 0x3

    aput-wide v6, v4, v8

    invoke-static {v4}, Lcom/autonavi/aps/amapapi/utils/i;->a([D)F

    move-result v4

    .line 1058
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->i()I

    move-result v6

    mul-int/lit8 v6, v6, 0x3

    int-to-float v6, v6

    cmpg-float v6, v4, v6

    if-gez v6, :cond_5

    .line 1059
    invoke-direct {p0, p1, p3}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Messenger;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const/high16 v4, -0x40800000    # -1.0f

    :cond_5
    :goto_0
    cmpl-float v5, v4, v5

    if-eqz v5, :cond_6

    .line 1064
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->i()I

    move-result v5

    int-to-float v5, v5

    cmpl-float v4, v4, v5

    if-lez v4, :cond_7

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/amap/api/col/3l/e;->x:J

    sub-long/2addr v4, v6

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->j()I

    move-result v6

    mul-int/lit16 v6, v6, 0x3e8

    int-to-long v6, v6

    cmp-long v8, v4, v6

    if-lez v8, :cond_7

    .line 1065
    :cond_6
    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Bundle;)V

    .line 1066
    iget-object p2, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    invoke-virtual {p2, v0, v1, v2, v3}, Lcom/autonavi/aps/amapapi/b;->a(DD)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3l/e;->c:Lcom/amap/api/location/AMapLocation;

    .line 1067
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3l/e;->x:J

    .line 1069
    iget-object p2, p0, Lcom/amap/api/col/3l/e;->c:Lcom/amap/api/location/AMapLocation;

    if-eqz p2, :cond_7

    iget-object p2, p0, Lcom/amap/api/col/3l/e;->c:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocation;->getAdCode()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_7

    .line 1070
    invoke-direct {p0, p1, p3}, Lcom/amap/api/col/3l/e;->a(Landroid/os/Messenger;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_7
    :goto_1
    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ApsServiceCore"

    const-string p3, "doLocationGeo"

    .line 1075
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_2
    return-void
.end method

.method public final a(Ljava/lang/String;)Z
    .locals 1

    .line 1104
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->l:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1105
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/b;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/e;->l:Ljava/lang/String;

    .line 1107
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3l/e;->l:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public final b()Landroid/os/Handler;
    .locals 1

    .line 138
    iget-object v0, p0, Lcom/amap/api/col/3l/e;->d:Lcom/amap/api/col/3l/e$a;

    return-object v0
.end method

.method public final b(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "a"

    .line 1118
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1119
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 1120
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    const-string v0, "b"

    .line 1122
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/e;->a:Ljava/lang/String;

    .line 1123
    invoke-static {v0}, Lcom/amap/api/col/3l/fj;->a(Ljava/lang/String;)V

    const-string v0, "d"

    .line 1125
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1126
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1127
    invoke-static {p1}, Lcom/amap/api/col/3l/fm;->a(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final c()V
    .locals 12

    const-string v0, "apm"

    .line 676
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->h:Ljava/util/HashMap;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 677
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->h:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    .line 678
    iput-object v2, p0, Lcom/amap/api/col/3l/e;->h:Ljava/util/HashMap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 682
    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->w:Ljava/util/List;

    if-eqz v1, :cond_1

    .line 683
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->w:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    const-string v3, "des1"

    .line 687
    invoke-static {v1, v0, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 698
    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->v:Lcom/amap/api/col/3l/j;

    if-eqz v1, :cond_2

    .line 699
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->v:Lcom/amap/api/col/3l/j;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/j;->c()V

    .line 700
    iput-object v2, p0, Lcom/amap/api/col/3l/e;->v:Lcom/amap/api/col/3l/j;

    :cond_2
    const/4 v1, 0x0

    .line 706
    iput-boolean v1, p0, Lcom/amap/api/col/3l/e;->o:Z

    .line 707
    iput-boolean v1, p0, Lcom/amap/api/col/3l/e;->p:Z

    .line 708
    iget-object v3, p0, Lcom/amap/api/col/3l/e;->f:Lcom/autonavi/aps/amapapi/b;

    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/b;->e()V

    .line 709
    iget-object v3, p0, Lcom/amap/api/col/3l/e;->d:Lcom/amap/api/col/3l/e$a;

    if-eqz v3, :cond_3

    .line 710
    iget-object v3, p0, Lcom/amap/api/col/3l/e;->d:Lcom/amap/api/col/3l/e$a;

    invoke-virtual {v3, v2}, Lcom/amap/api/col/3l/e$a;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 712
    :cond_3
    iput-object v2, p0, Lcom/amap/api/col/3l/e;->d:Lcom/amap/api/col/3l/e$a;

    .line 713
    iget-object v3, p0, Lcom/amap/api/col/3l/e;->b:Lcom/amap/api/col/3l/e$b;

    if-eqz v3, :cond_5

    .line 714
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    const/16 v4, 0x12

    if-lt v3, v4, :cond_4

    .line 716
    :try_start_3
    iget-object v3, p0, Lcom/amap/api/col/3l/e;->b:Lcom/amap/api/col/3l/e$b;

    const-class v4, Landroid/os/HandlerThread;

    const-string v5, "quitSafely"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v3, v4, v5, v1}, Lcom/autonavi/aps/amapapi/utils/e;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    .line 721
    :catchall_1
    :try_start_4
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->b:Lcom/amap/api/col/3l/e$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/e$b;->quit()Z

    goto :goto_1

    .line 725
    :cond_4
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->b:Lcom/amap/api/col/3l/e$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/e$b;->quit()Z

    .line 728
    :cond_5
    :goto_1
    iput-object v2, p0, Lcom/amap/api/col/3l/e;->b:Lcom/amap/api/col/3l/e$b;

    .line 729
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->i:Lcom/autonavi/aps/amapapi/utils/g;

    if-eqz v1, :cond_6

    iget-wide v1, p0, Lcom/amap/api/col/3l/e;->j:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_6

    iget-wide v1, p0, Lcom/amap/api/col/3l/e;->k:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_6

    .line 732
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/amap/api/col/3l/e;->j:J

    sub-long v10, v1, v3

    .line 733
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->i:Lcom/autonavi/aps/amapapi/utils/g;

    iget-object v2, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/utils/g;->c(Landroid/content/Context;)I

    move-result v6

    .line 734
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->i:Lcom/autonavi/aps/amapapi/utils/g;

    iget-object v2, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/utils/g;->d(Landroid/content/Context;)I

    move-result v7

    .line 735
    iget-object v5, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    iget-wide v8, p0, Lcom/amap/api/col/3l/e;->k:J

    invoke-static/range {v5 .. v11}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;IIJJ)V

    .line 737
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->i:Lcom/autonavi/aps/amapapi/utils/g;

    iget-object v2, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/utils/g;->e(Landroid/content/Context;)V

    .line 749
    :cond_6
    iget-object v1, p0, Lcom/amap/api/col/3l/e;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;)V

    .line 756
    invoke-static {}, Lcom/amap/api/col/3l/gy;->b()V

    .line 758
    sget-boolean v1, Lcom/amap/api/col/3l/e;->g:Z

    if-eqz v1, :cond_7

    .line 759
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Landroid/os/Process;->killProcess(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_7
    return-void

    :catchall_2
    move-exception v1

    const-string v2, "tdest"

    .line 762
    invoke-static {v1, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.class public final Lcom/amap/api/col/3sl/e;
.super Ljava/lang/Object;
.source "ApsManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/e$a;,
        Lcom/amap/api/col/3sl/e$b;
    }
.end annotation


# static fields
.field static g:Z = false


# instance fields
.field private A:Ljava/lang/String;

.field a:Ljava/lang/String;

.field b:Lcom/amap/api/col/3sl/e$b;

.field c:Lcom/amap/api/location/AMapLocation;

.field d:Lcom/amap/api/col/3sl/e$a;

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

.field i:Lcom/autonavi/aps/amapapi/utils/h;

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

.field private v:Lcom/amap/api/col/3sl/j;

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

.field private y:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private z:Z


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

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/e;->o:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/e;->p:Z

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/amap/api/col/3sl/e;->a:Ljava/lang/String;

    iput-object v1, p0, Lcom/amap/api/col/3sl/e;->b:Lcom/amap/api/col/3sl/e$b;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/amap/api/col/3sl/e;->q:J

    iput-wide v2, p0, Lcom/amap/api/col/3sl/e;->r:J

    iput-object v1, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    iput-object v1, p0, Lcom/amap/api/col/3sl/e;->c:Lcom/amap/api/location/AMapLocation;

    iput-wide v2, p0, Lcom/amap/api/col/3sl/e;->t:J

    iput v0, p0, Lcom/amap/api/col/3sl/e;->u:I

    iput-object v1, p0, Lcom/amap/api/col/3sl/e;->d:Lcom/amap/api/col/3sl/e$a;

    iput-object v1, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    iput-object v1, p0, Lcom/amap/api/col/3sl/e;->v:Lcom/amap/api/col/3sl/j;

    iput-object v1, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    .line 100
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->h:Ljava/util/HashMap;

    iput-object v1, p0, Lcom/amap/api/col/3sl/e;->i:Lcom/autonavi/aps/amapapi/utils/h;

    iput-wide v2, p0, Lcom/amap/api/col/3sl/e;->j:J

    iput-wide v2, p0, Lcom/amap/api/col/3sl/e;->k:J

    iput-wide v2, p0, Lcom/amap/api/col/3sl/e;->x:J

    .line 116
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->y:Ljava/util/HashMap;

    iput-object v1, p0, Lcom/amap/api/col/3sl/e;->l:Ljava/lang/String;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/e;->z:Z

    const-string v0, ""

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->A:Ljava/lang/String;

    iput-object v1, p0, Lcom/amap/api/col/3sl/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    .line 431
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->n:Lcom/amap/api/location/AMapLocationClientOption;

    iput-object p1, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/e;Lcom/amap/api/col/3sl/j;)Lcom/amap/api/col/3sl/j;
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/amap/api/col/3sl/e;->v:Lcom/amap/api/col/3sl/j;

    return-object p1
.end method

.method private static a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 2

    .line 347
    :try_start_0
    new-instance v0, Lcom/autonavi/aps/amapapi/model/a;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/model/a;-><init>(Ljava/lang/String;)V

    .line 348
    invoke-virtual {v0, p0}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    .line 349
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p0

    const-string p1, "ApsServiceCore"

    const-string v0, "newInstanceAMapLoc"

    .line 352
    invoke-static {p0, p1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private a(Landroid/os/Bundle;)V
    .locals 2

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/e;->o:Z

    if-eqz v0, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    if-eqz p1, :cond_0

    .line 399
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/b;->a()V

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    .line 406
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Landroid/content/Context;)V

    if-eqz p1, :cond_2

    const-string v0, "optBundle"

    .line 408
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    .line 409
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Landroid/os/Bundle;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/e;->n:Lcom/amap/api/location/AMapLocationClientOption;

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    .line 411
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/b;->a(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    .line 412
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/b;->b()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/e;->n:Lcom/amap/api/location/AMapLocationClientOption;

    .line 413
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/e;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    .line 414
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/b;->c()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/e;->o:Z

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/e;->z:Z

    const-string p1, ""

    iput-object p1, p0, Lcom/amap/api/col/3sl/e;->A:Ljava/lang/String;

    iget-object p1, p0, Lcom/amap/api/col/3sl/e;->w:Ljava/util/List;

    if-eqz p1, :cond_3

    .line 418
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_3

    .line 419
    invoke-direct {p0}, Lcom/amap/api/col/3sl/e;->f()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/e;->z:Z

    .line 423
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 424
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->A:Ljava/lang/String;

    const-string v0, "ApsServiceCore"

    const-string v1, "init"

    .line 425
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/os/Messenger;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->h:Ljava/util/HashMap;

    .line 332
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static a(Landroid/os/Messenger;ILandroid/os/Bundle;)V
    .locals 1

    if-eqz p0, :cond_0

    .line 848
    :try_start_0
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 849
    invoke-virtual {v0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 850
    iput p1, v0, Landroid/os/Message;->what:I

    .line 851
    invoke-virtual {p0, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "ApsServiceCore"

    const-string p2, "sendMessage"

    .line 854
    invoke-static {p0, p1, p2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private a(Landroid/os/Messenger;Landroid/os/Bundle;)V
    .locals 1

    if-eqz p2, :cond_2

    .line 867
    :try_start_0
    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean p2, p0, Lcom/amap/api/col/3sl/e;->p:Z

    if-eqz p2, :cond_1

    return-void

    :cond_1
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/amap/api/col/3sl/e;->p:Z

    .line 879
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/e;->b(Landroid/os/Messenger;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ApsServiceCore"

    const-string v0, "doInitAuth"

    .line 881
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private a(Landroid/os/Messenger;Lcom/amap/api/location/AMapLocation;Ljava/lang/String;Lcom/autonavi/aps/amapapi/a;)V
    .locals 2

    .line 894
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 895
    const-class v1, Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v1, "loc"

    .line 896
    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p2, "nb"

    .line 897
    invoke-virtual {v0, p2, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p2, "statics"

    .line 898
    invoke-virtual {v0, p2, p4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/e;->h:Ljava/util/HashMap;

    .line 899
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide p3

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-virtual {p2, p1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p2, 0x1

    .line 900
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;ILandroid/os/Bundle;)V

    return-void
.end method

.method private a(Landroid/os/Messenger;Ljava/lang/String;I)V
    .locals 3

    .line 1133
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 1134
    const-class v1, Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    .line 1135
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->i()I

    move-result v1

    mul-int/lit8 v1, v1, 0x3

    const-string v2, "I_MAX_GEO_DIS"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "I_MIN_GEO_DIS"

    .line 1136
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->i()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v1, "loc"

    iget-object v2, p0, Lcom/amap/api/col/3sl/e;->c:Lcom/amap/api/location/AMapLocation;

    .line 1137
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "COARSE_LOC"

    .line 1138
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/16 p2, 0x67

    .line 1139
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;ILandroid/os/Bundle;)V

    return-void

    :cond_0
    const/4 p2, 0x1

    if-ne p3, p2, :cond_1

    const/4 p2, 0x6

    .line 1142
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;ILandroid/os/Bundle;)V

    return-void

    :cond_1
    const/16 p2, 0xc

    if-ne p3, p2, :cond_2

    const/16 p2, 0x12

    .line 1144
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;ILandroid/os/Bundle;)V

    :cond_2
    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/e;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/amap/api/col/3sl/e;->g()V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/e;Landroid/os/Bundle;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/e;Landroid/os/Messenger;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/e;Landroid/os/Messenger;Landroid/os/Bundle;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/e;Landroid/os/Messenger;Lcom/amap/api/location/AMapLocation;Ljava/lang/String;Lcom/autonavi/aps/amapapi/a;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;Lcom/amap/api/location/AMapLocation;Ljava/lang/String;Lcom/autonavi/aps/amapapi/a;)V

    return-void
.end method

.method private a(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    if-eqz v0, :cond_0

    .line 438
    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    :cond_0
    if-eqz p1, :cond_5

    .line 442
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isKillProcess()Z

    move-result v0

    sput-boolean v0, Lcom/amap/api/col/3sl/e;->g:Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    if-eqz v0, :cond_4

    .line 444
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v1

    if-ne v0, v1, :cond_1

    .line 445
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v1

    if-ne v0, v1, :cond_1

    .line 446
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    .line 447
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v1

    if-eq v0, v1, :cond_2

    :cond_1
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/e;->r:J

    .line 451
    :cond_2
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->isOffset()Z

    move-result v1

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->m:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->getGeoLanguage()Lcom/amap/api/location/AMapLocationClientOption$GeoLanguage;

    move-result-object v1

    if-eq v0, v1, :cond_4

    :cond_3
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->c:Lcom/amap/api/location/AMapLocation;

    :cond_4
    iput-object p1, p0, Lcom/amap/api/col/3sl/e;->m:Lcom/amap/api/location/AMapLocationClientOption;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ApsServiceCore"

    const-string v1, "setExtra"

    .line 459
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static b(Landroid/os/Bundle;)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 3

    const-string v0, "APSManager"

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "optBundle"

    .line 912
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    .line 913
    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Landroid/os/Bundle;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    const-string v2, "d"

    .line 915
    invoke-virtual {p0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 916
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 917
    invoke-static {p0}, Lcom/amap/api/col/3sl/il;->a(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :try_start_2
    const-string v2, "doLocation setUmidToken"

    .line 920
    invoke-static {p0, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    const-string v2, "parseBundle"

    .line 923
    invoke-static {p0, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-object v1
.end method

.method static synthetic b(Ljava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 1

    const/16 v0, 0xa

    .line 46
    invoke-static {v0, p0}, Lcom/amap/api/col/3sl/e;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p0

    return-object p0
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/e;)Ljava/util/HashMap;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/amap/api/col/3sl/e;->y:Ljava/util/HashMap;

    return-object p0
.end method

.method private b(Landroid/os/Messenger;)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    .line 366
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/b;->f()V

    .line 378
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->l()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 379
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "installMockApp"

    const/4 v2, 0x1

    .line 380
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/16 v1, 0x9

    .line 381
    invoke-static {p1, v1, v0}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;ILandroid/os/Bundle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ApsServiceCore"

    const-string v1, "initAuth"

    .line 384
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private b(Landroid/os/Messenger;Landroid/os/Bundle;)V
    .locals 11

    const-string v0, "#0901"

    const-string v1, "#0801"

    const-string v2, "ApsServiceCore"

    if-eqz p2, :cond_c

    .line 930
    :try_start_0
    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_5

    .line 933
    :cond_0
    new-instance v3, Lcom/autonavi/aps/amapapi/a;

    invoke-direct {v3}, Lcom/autonavi/aps/amapapi/a;-><init>()V

    const-string v4, "conitue"

    .line 934
    invoke-virtual {v3, v4}, Lcom/autonavi/aps/amapapi/a;->e(Ljava/lang/String;)V

    .line 935
    invoke-static {p2}, Lcom/amap/api/col/3sl/e;->b(Landroid/os/Bundle;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object p2

    .line 936
    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/e;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-object v4, p0, Lcom/amap/api/col/3sl/e;->h:Ljava/util/HashMap;

    .line 937
    invoke-virtual {v4, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 938
    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v4, p0, Lcom/amap/api/col/3sl/e;->h:Ljava/util/HashMap;

    .line 939
    invoke-virtual {v4, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    .line 940
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v6

    sub-long/2addr v6, v4

    const-wide/16 v4, 0x320

    cmp-long v8, v6, v4

    if-gez v8, :cond_1

    return-void

    :cond_1
    iget-boolean v4, p0, Lcom/amap/api/col/3sl/e;->z:Z

    const/4 v5, 0x0

    if-nez v4, :cond_2

    .line 945
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "init error : "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->A:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 v1, 0x9

    invoke-static {v1, p2}, Lcom/amap/api/col/3sl/e;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 946
    invoke-virtual {v3, v0}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 948
    invoke-virtual {p2}, Lcom/autonavi/aps/amapapi/model/a;->k()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0, v3}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;Lcom/amap/api/location/AMapLocation;Ljava/lang/String;Lcom/autonavi/aps/amapapi/a;)V

    const/16 p1, 0x82b

    .line 949
    invoke-static {v5, p1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    return-void

    .line 953
    :cond_2
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v6

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 955
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v0

    const/4 v4, 0x3

    if-eqz v0, :cond_3

    iget-wide v8, p0, Lcom/amap/api/col/3sl/e;->r:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x258

    cmp-long v0, v6, v8

    if-gez v0, :cond_3

    iget-object p2, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 958
    invoke-virtual {p2}, Lcom/autonavi/aps/amapapi/model/a;->k()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, p2, v0, v3}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;Lcom/amap/api/location/AMapLocation;Ljava/lang/String;Lcom/autonavi/aps/amapapi/a;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object p2, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 959
    invoke-virtual {p1, p2, v4}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/model/a;I)V

    return-void

    .line 961
    :cond_3
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v6

    invoke-virtual {v3, v6, v7}, Lcom/autonavi/aps/amapapi/a;->c(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v0, 0x8

    :try_start_1
    iget-object v6, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    .line 963
    invoke-virtual {v6, v3}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v6

    iput-object v6, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 964
    invoke-virtual {v6}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v6

    const/4 v7, 0x6

    const/4 v8, 0x2

    if-eq v6, v7, :cond_6

    iget-object v6, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 965
    invoke-virtual {v6}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v6

    const/4 v7, 0x5

    if-ne v6, v7, :cond_4

    goto :goto_0

    :cond_4
    iget-object v6, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 968
    invoke-virtual {v6}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v6

    if-ne v6, v8, :cond_5

    iget-object v6, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object v7, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 969
    invoke-virtual {v6, v7, v4}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/model/a;I)V

    goto :goto_1

    :cond_5
    iget-object v4, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 970
    invoke-virtual {v4}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v4

    const/4 v6, 0x4

    if-ne v4, v6, :cond_7

    iget-object v4, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object v7, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 971
    invoke-virtual {v4, v7, v6}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/model/a;I)V

    goto :goto_1

    :cond_6
    :goto_0
    iget-object v4, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object v6, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 967
    invoke-virtual {v4, v6, v8}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/model/a;I)V

    :cond_7
    :goto_1
    iget-object v4, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    iget-object v6, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 978
    invoke-virtual {v4, v6}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/autonavi/aps/amapapi/model/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v4

    iput-object v4, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v4

    const/16 v6, 0x821

    .line 995
    :try_start_2
    invoke-static {v5, v6}, Lcom/autonavi/aps/amapapi/utils/h;->a(Ljava/lang/String;I)V

    .line 996
    invoke-virtual {v3, v1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    .line 997
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "loc error : "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Lcom/amap/api/col/3sl/e;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v6

    iput-object v6, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    const-string v6, "run part2"

    .line 998
    invoke-static {v4, v2, v6}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    iget-object v4, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 1001
    invoke-static {v4}, Lcom/autonavi/aps/amapapi/utils/j;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v4

    if-eqz v4, :cond_8

    .line 1002
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v6

    iput-wide v6, p0, Lcom/amap/api/col/3sl/e;->r:J

    :cond_8
    iget-object v4, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    if-nez v4, :cond_9

    const-string v4, "loc is null#0801"

    .line 1005
    invoke-static {v0, v4}, Lcom/amap/api/col/3sl/e;->a(ILjava/lang/String;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 1006
    invoke-virtual {v3, v1}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    :cond_9
    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    if-eqz v0, :cond_a

    .line 1014
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->k()Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->s:Lcom/autonavi/aps/amapapi/model/a;

    .line 1015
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

    .line 1018
    :goto_3
    :try_start_3
    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->v:Lcom/amap/api/col/3sl/j;

    if-eqz v1, :cond_b

    .line 1019
    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocationClientOption;->getLastLocationLifeCycle()J

    move-result-wide v6

    invoke-virtual {v1, v5, v0, v6, v7}, Lcom/amap/api/col/3sl/j;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;J)Lcom/amap/api/location/AMapLocation;

    move-result-object p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object v5, p2

    goto :goto_4

    :catchall_1
    move-exception p2

    :try_start_4
    const-string v1, "fixLastLocation"

    .line 1022
    invoke-static {p2, v2, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1025
    :cond_b
    :goto_4
    invoke-direct {p0, p1, v5, v0, v3}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;Lcom/amap/api/location/AMapLocation;Ljava/lang/String;Lcom/autonavi/aps/amapapi/a;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return-void

    :catchall_2
    move-exception p1

    const-string p2, "doLocation"

    .line 1032
    invoke-static {p1, v2, p2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    :goto_5
    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/e;Landroid/os/Messenger;Landroid/os/Bundle;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/e;->b(Landroid/os/Messenger;Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/e;)Ljava/util/List;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/amap/api/col/3sl/e;->w:Ljava/util/List;

    return-object p0
.end method

.method static synthetic d(Lcom/amap/api/col/3sl/e;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Lcom/amap/api/col/3sl/e;->f()V

    return-void
.end method

.method public static e()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/amap/api/col/3sl/e;->g:Z

    return-void
.end method

.method private f()V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    .line 816
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/j;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 817
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    if-eqz v0, :cond_1

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->d:Lcom/amap/api/col/3sl/e$a;

    .line 826
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/b;->a(Landroid/os/Handler;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    .line 827
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/b;->g()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ApsServiceCore"

    const-string v2, "startColl"

    .line 835
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private g()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    .line 1046
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/a;->c(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ApsServiceCore"

    const-string v2, "doCallOtherSer"

    .line 1053
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 121
    :try_start_0
    new-instance v0, Lcom/autonavi/aps/amapapi/utils/h;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/utils/h;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->i:Lcom/autonavi/aps/amapapi/utils/h;

    .line 124
    new-instance v0, Lcom/amap/api/col/3sl/e$b;

    const-string v1, "amapLocCoreThread"

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3sl/e$b;-><init>(Lcom/amap/api/col/3sl/e;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->b:Lcom/amap/api/col/3sl/e$b;

    const/4 v1, 0x5

    .line 125
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/e$b;->setPriority(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->b:Lcom/amap/api/col/3sl/e$b;

    .line 126
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/e$b;->start()V

    .line 127
    new-instance v0, Lcom/amap/api/col/3sl/e$a;

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->b:Lcom/amap/api/col/3sl/e$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/e$b;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3sl/e$a;-><init>(Lcom/amap/api/col/3sl/e;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->d:Lcom/amap/api/col/3sl/e$a;

    .line 128
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->w:Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ApsServiceCore"

    const-string v2, "onCreate"

    .line 131
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Landroid/content/Intent;)V
    .locals 3

    const-string v0, "as"

    .line 148
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "true"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/e;->d:Lcom/amap/api/col/3sl/e$a;

    if-eqz p1, :cond_0

    const/16 v0, 0x9

    const-wide/16 v1, 0x64

    .line 151
    invoke-virtual {p1, v0, v1, v2}, Lcom/amap/api/col/3sl/e$a;->sendEmptyMessageDelayed(IJ)Z

    :cond_0
    return-void
.end method

.method final a(Landroid/os/Messenger;Landroid/os/Bundle;Ljava/lang/String;I)V
    .locals 11

    if-eqz p2, :cond_a

    .line 1066
    :try_start_0
    invoke-virtual {p2}, Landroid/os/Bundle;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    const-string v0, "lat"

    .line 1069
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v0

    const-string v2, "lon"

    .line 1070
    invoke-virtual {p2, v2}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v2

    const-string v4, "radius"

    .line 1071
    invoke-virtual {p2, v4}, Landroid/os/Bundle;->getFloat(Ljava/lang/String;)F

    move-result v4

    const-string v5, "time"

    .line 1072
    invoke-virtual {p2, v5}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    const-string v7, "FINE_LOC"

    .line 1075
    invoke-virtual {v7, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_3

    if-ne p4, v8, :cond_1

    .line 1078
    new-instance v7, Lcom/amap/api/location/AMapLocation;

    const-string v9, "gps"

    invoke-direct {v7, v9}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    .line 1079
    invoke-virtual {v7, v8}, Lcom/amap/api/location/AMapLocation;->setLocationType(I)V

    goto :goto_0

    :cond_1
    const/16 v7, 0xc

    if-ne p4, v7, :cond_2

    .line 1081
    new-instance v9, Lcom/amap/api/location/AMapLocation;

    const-string v10, "network"

    invoke-direct {v9, v10}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    .line 1082
    invoke-virtual {v9, v7}, Lcom/amap/api/location/AMapLocation;->setLocationType(I)V

    move-object v7, v9

    goto :goto_0

    :cond_2
    const/4 v7, 0x0

    .line 1084
    :goto_0
    invoke-virtual {v7, v0, v1}, Lcom/amap/api/location/AMapLocation;->setLatitude(D)V

    .line 1085
    invoke-virtual {v7, v2, v3}, Lcom/amap/api/location/AMapLocation;->setLongitude(D)V

    .line 1086
    invoke-virtual {v7, v4}, Lcom/amap/api/location/AMapLocation;->setAccuracy(F)V

    .line 1087
    invoke-virtual {v7, v5, v6}, Lcom/amap/api/location/AMapLocation;->setTime(J)V

    iget-object v4, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    .line 1088
    invoke-virtual {v4, v7}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/amap/api/location/AMapLocation;)V

    .line 1091
    :cond_3
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->h()Z

    move-result v4

    if-nez v4, :cond_4

    return-void

    .line 1094
    :cond_4
    invoke-static {p2}, Lcom/amap/api/col/3sl/e;->b(Landroid/os/Bundle;)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object v4

    if-eqz v4, :cond_9

    .line 1095
    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocationClientOption;->isNeedAddress()Z

    move-result v5

    if-nez v5, :cond_5

    goto/16 :goto_2

    .line 1098
    :cond_5
    invoke-direct {p0, v4}, Lcom/amap/api/col/3sl/e;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    iget-object v4, p0, Lcom/amap/api/col/3sl/e;->c:Lcom/amap/api/location/AMapLocation;

    const/high16 v5, -0x40800000    # -1.0f

    if-eqz v4, :cond_6

    const/4 v6, 0x4

    new-array v6, v6, [D

    const/4 v7, 0x0

    aput-wide v0, v6, v7

    aput-wide v2, v6, v8

    .line 1104
    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v7

    const/4 v4, 0x2

    aput-wide v7, v6, v4

    iget-object v4, p0, Lcom/amap/api/col/3sl/e;->c:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v4}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v7

    const/4 v4, 0x3

    aput-wide v7, v6, v4

    invoke-static {v6}, Lcom/autonavi/aps/amapapi/utils/j;->a([D)F

    move-result v6

    .line 1105
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->i()I

    move-result v7

    mul-int/lit8 v7, v7, 0x3

    int-to-float v4, v7

    cmpg-float v4, v6, v4

    if-gez v4, :cond_7

    .line 1106
    invoke-direct {p0, p1, p3, p4}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;Ljava/lang/String;I)V

    goto :goto_1

    :cond_6
    const/high16 v6, -0x40800000    # -1.0f

    :cond_7
    :goto_1
    cmpl-float v4, v6, v5

    if-eqz v4, :cond_8

    .line 1111
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->i()I

    move-result v4

    int-to-float v4, v4

    cmpl-float v4, v6, v4

    if-lez v4, :cond_9

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v4

    iget-wide v6, p0, Lcom/amap/api/col/3sl/e;->x:J

    sub-long/2addr v4, v6

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->j()I

    move-result v6

    mul-int/lit16 v6, v6, 0x3e8

    int-to-long v6, v6

    cmp-long v8, v4, v6

    if-lez v8, :cond_9

    .line 1112
    :cond_8
    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Bundle;)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    .line 1113
    invoke-virtual {p2, v0, v1, v2, v3}, Lcom/autonavi/aps/amapapi/b;->a(DD)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/e;->c:Lcom/amap/api/location/AMapLocation;

    .line 1114
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/e;->x:J

    iget-object p2, p0, Lcom/amap/api/col/3sl/e;->c:Lcom/amap/api/location/AMapLocation;

    if-eqz p2, :cond_9

    .line 1116
    invoke-virtual {p2}, Lcom/amap/api/location/AMapLocation;->getAdCode()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_9

    .line 1117
    invoke-direct {p0, p1, p3, p4}, Lcom/amap/api/col/3sl/e;->a(Landroid/os/Messenger;Ljava/lang/String;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_9
    :goto_2
    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ApsServiceCore"

    const-string p3, "doLocationGeo"

    .line 1122
    invoke-static {p1, p2, p3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    :goto_3
    return-void
.end method

.method public final a(Ljava/lang/String;)Z
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->l:Ljava/lang/String;

    .line 1155
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    .line 1156
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/b;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->l:Ljava/lang/String;

    .line 1158
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->l:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->d:Lcom/amap/api/col/3sl/e$a;

    return-object v0
.end method

.method public final b(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "a"

    .line 1169
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1170
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    .line 1171
    invoke-static {v1, v0}, Lcom/amap/api/col/3sl/ii;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    const-string v0, "b"

    .line 1173
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/e;->a:Ljava/lang/String;

    .line 1174
    invoke-static {v0}, Lcom/amap/api/col/3sl/ih;->a(Ljava/lang/String;)V

    const-string v0, "d"

    .line 1176
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1177
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1178
    invoke-static {p1}, Lcom/amap/api/col/3sl/il;->a(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final c()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->y:Ljava/util/HashMap;

    if-eqz v0, :cond_2

    .line 691
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->y:Ljava/util/HashMap;

    .line 692
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 694
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    const/4 v1, 0x1

    .line 695
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/b;->a(Z)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    const/4 v1, 0x0

    .line 699
    invoke-virtual {v0, v1}, Lcom/autonavi/aps/amapapi/b;->a(Z)V

    :cond_2
    return-void
.end method

.method public final d()V
    .locals 14

    const-string v0, "apm"

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->h:Ljava/util/HashMap;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 711
    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    iput-object v2, p0, Lcom/amap/api/col/3sl/e;->h:Ljava/util/HashMap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :cond_0
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->w:Ljava/util/List;

    if-eqz v1, :cond_1

    .line 717
    invoke-interface {v1}, Ljava/util/List;->clear()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_2
    const-string v3, "des1"

    .line 721
    invoke-static {v1, v0, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->v:Lcom/amap/api/col/3sl/j;

    if-eqz v1, :cond_2

    .line 733
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/j;->c()V

    iput-object v2, p0, Lcom/amap/api/col/3sl/e;->v:Lcom/amap/api/col/3sl/j;

    :cond_2
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/e;->o:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/e;->p:Z

    iget-object v3, p0, Lcom/amap/api/col/3sl/e;->f:Lcom/autonavi/aps/amapapi/b;

    .line 742
    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/b;->e()V

    iget-object v3, p0, Lcom/amap/api/col/3sl/e;->d:Lcom/amap/api/col/3sl/e$a;

    if-eqz v3, :cond_3

    .line 744
    invoke-virtual {v3, v2}, Lcom/amap/api/col/3sl/e$a;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_3
    iput-object v2, p0, Lcom/amap/api/col/3sl/e;->d:Lcom/amap/api/col/3sl/e$a;

    iget-object v3, p0, Lcom/amap/api/col/3sl/e;->b:Lcom/amap/api/col/3sl/e$b;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-eqz v3, :cond_4

    :try_start_3
    iget-object v3, p0, Lcom/amap/api/col/3sl/e;->b:Lcom/amap/api/col/3sl/e$b;

    .line 750
    const-class v4, Landroid/os/HandlerThread;

    const-string v5, "quitSafely"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v3, v4, v5, v1}, Lcom/autonavi/aps/amapapi/utils/f;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    :try_start_4
    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->b:Lcom/amap/api/col/3sl/e$b;

    .line 755
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/e$b;->quit()Z

    :cond_4
    :goto_1
    iput-object v2, p0, Lcom/amap/api/col/3sl/e;->b:Lcom/amap/api/col/3sl/e$b;

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->i:Lcom/autonavi/aps/amapapi/utils/h;

    if-eqz v1, :cond_5

    iget-wide v3, p0, Lcom/amap/api/col/3sl/e;->j:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    iget-wide v3, p0, Lcom/amap/api/col/3sl/e;->k:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    .line 766
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/j;->b()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/amap/api/col/3sl/e;->j:J

    sub-long v12, v3, v5

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->i:Lcom/autonavi/aps/amapapi/utils/h;

    iget-object v3, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    .line 767
    invoke-virtual {v1, v3}, Lcom/autonavi/aps/amapapi/utils/h;->c(Landroid/content/Context;)I

    move-result v8

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->i:Lcom/autonavi/aps/amapapi/utils/h;

    iget-object v3, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    .line 768
    invoke-virtual {v1, v3}, Lcom/autonavi/aps/amapapi/utils/h;->d(Landroid/content/Context;)I

    move-result v9

    iget-object v7, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    iget-wide v10, p0, Lcom/amap/api/col/3sl/e;->k:J

    .line 769
    invoke-static/range {v7 .. v13}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;IIJJ)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->i:Lcom/autonavi/aps/amapapi/utils/h;

    iget-object v3, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    .line 771
    invoke-virtual {v1, v3}, Lcom/autonavi/aps/amapapi/utils/h;->e(Landroid/content/Context;)V

    :cond_5
    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->y:Ljava/util/HashMap;

    if-eqz v1, :cond_6

    .line 776
    invoke-virtual {v1}, Ljava/util/HashMap;->clear()V

    iput-object v2, p0, Lcom/amap/api/col/3sl/e;->y:Ljava/util/HashMap;

    :cond_6
    iget-object v1, p0, Lcom/amap/api/col/3sl/e;->e:Landroid/content/Context;

    .line 789
    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/h;->a(Landroid/content/Context;)V

    .line 796
    invoke-static {}, Lcom/amap/api/col/3sl/jx;->b()V

    sget-boolean v1, Lcom/amap/api/col/3sl/e;->g:Z

    if-eqz v1, :cond_7

    .line 799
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

    .line 802
    invoke-static {v1, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

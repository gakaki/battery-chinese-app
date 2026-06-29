.class public final Lcom/amap/api/col/3l/d;
.super Ljava/lang/Object;
.source "AmapLocationManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/d$a;,
        Lcom/amap/api/col/3l/d$b;,
        Lcom/amap/api/col/3l/d$c;
    }
.end annotation


# static fields
.field private static G:Z = true

.field private static I:Z = false

.field private static J:Ljava/util/concurrent/atomic/AtomicBoolean; = null

.field public static volatile g:Z = false


# instance fields
.field A:Ljava/lang/String;

.field B:Z

.field private C:Landroid/content/Context;

.field private D:Lcom/amap/api/col/3l/g;

.field private E:Z

.field private volatile F:Z

.field private H:Z

.field private K:Lcom/amap/api/location/AMapLocationClientOption;

.field private L:Lcom/amap/api/col/3l/i;

.field private M:Landroid/content/ServiceConnection;

.field private volatile N:Z

.field a:Lcom/autonavi/aps/amapapi/model/a;

.field b:Lcom/amap/api/location/AMapLocationClientOption;

.field public c:Lcom/amap/api/col/3l/d$c;

.field d:Lcom/amap/api/col/3l/h;

.field e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/location/AMapLocationListener;",
            ">;"
        }
    .end annotation
.end field

.field f:Z

.field public h:Z

.field public i:Z

.field j:Lcom/amap/api/col/3l/j;

.field k:Landroid/os/Messenger;

.field l:Landroid/os/Messenger;

.field m:Landroid/content/Intent;

.field n:I

.field o:Lcom/amap/api/col/3l/d$b;

.field p:Z

.field q:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

.field r:Ljava/lang/Object;

.field s:Lcom/autonavi/aps/amapapi/utils/g;

.field t:Z

.field u:Lcom/amap/api/col/3l/e;

.field v:Ljava/lang/String;

.field w:Lcom/amap/api/location/AMapLocationQualityReport;

.field x:Z

.field y:Z

.field z:Lcom/amap/api/col/3l/d$a;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 405
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/amap/api/col/3l/d;->J:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;Landroid/os/Looper;)V
    .locals 3

    .line 413
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 286
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    const/4 v0, 0x0

    .line 288
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    const/4 v1, 0x0

    .line 294
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->E:Z

    .line 299
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->F:Z

    .line 304
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/amap/api/col/3l/d;->e:Ljava/util/ArrayList;

    .line 309
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->f:Z

    const/4 v2, 0x1

    .line 327
    iput-boolean v2, p0, Lcom/amap/api/col/3l/d;->h:Z

    .line 333
    iput-boolean v2, p0, Lcom/amap/api/col/3l/d;->i:Z

    .line 343
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->k:Landroid/os/Messenger;

    .line 347
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->l:Landroid/os/Messenger;

    .line 351
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->m:Landroid/content/Intent;

    .line 355
    iput v1, p0, Lcom/amap/api/col/3l/d;->n:I

    .line 361
    iput-boolean v2, p0, Lcom/amap/api/col/3l/d;->H:Z

    .line 366
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->o:Lcom/amap/api/col/3l/d$b;

    .line 372
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->p:Z

    .line 374
    sget-object v2, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    iput-object v2, p0, Lcom/amap/api/col/3l/d;->q:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    .line 376
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/amap/api/col/3l/d;->r:Ljava/lang/Object;

    .line 380
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->s:Lcom/autonavi/aps/amapapi/utils/g;

    .line 392
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->t:Z

    .line 399
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->u:Lcom/amap/api/col/3l/e;

    .line 470
    new-instance v2, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v2}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v2, p0, Lcom/amap/api/col/3l/d;->K:Lcom/amap/api/location/AMapLocationClientOption;

    .line 607
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->L:Lcom/amap/api/col/3l/i;

    .line 711
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->v:Ljava/lang/String;

    .line 815
    new-instance v2, Lcom/amap/api/col/3l/d$2;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3l/d$2;-><init>(Lcom/amap/api/col/3l/d;)V

    iput-object v2, p0, Lcom/amap/api/col/3l/d;->M:Landroid/content/ServiceConnection;

    .line 1078
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1520
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->x:Z

    .line 1760
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->y:Z

    .line 1761
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->N:Z

    .line 1818
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->z:Lcom/amap/api/col/3l/d$a;

    .line 2217
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->A:Ljava/lang/String;

    .line 2292
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->B:Z

    .line 415
    iput-object p1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    .line 416
    iput-object p2, p0, Lcom/amap/api/col/3l/d;->m:Landroid/content/Intent;

    .line 421
    invoke-direct {p0, p3}, Lcom/amap/api/col/3l/d;->b(Landroid/os/Looper;)V

    return-void
.end method

.method private a(Landroid/os/Looper;)Lcom/amap/api/col/3l/d$a;
    .locals 2

    .line 464
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->r:Ljava/lang/Object;

    monitor-enter v0

    .line 465
    :try_start_0
    new-instance v1, Lcom/amap/api/col/3l/d$a;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3l/d$a;-><init>(Lcom/amap/api/col/3l/d;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/d;->z:Lcom/amap/api/col/3l/d$a;

    .line 466
    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception p1

    .line 467
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method static synthetic a(Lcom/amap/api/col/3l/d;)Lcom/amap/api/location/AMapLocationClientOption;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/amap/api/col/3l/d;->K:Lcom/amap/api/location/AMapLocationClientOption;

    return-object p0
.end method

.method private a(Lcom/autonavi/aps/amapapi/b;Z)Lcom/autonavi/aps/amapapi/model/a;
    .locals 1

    .line 1580
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1582
    :try_start_0
    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/b;->a(Z)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    const-string p2, "ALManager"

    const-string v0, "doFirstCacheLoc"

    .line 1584
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method private a(I)V
    .locals 2

    .line 457
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->r:Ljava/lang/Object;

    monitor-enter v0

    .line 458
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->z:Lcom/amap/api/col/3l/d$a;

    if-eqz v1, :cond_0

    .line 459
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->z:Lcom/amap/api/col/3l/d$a;

    invoke-virtual {v1, p1}, Lcom/amap/api/col/3l/d$a;->removeMessages(I)V

    .line 461
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private a(ILandroid/os/Bundle;)V
    .locals 2

    if-nez p2, :cond_0

    .line 715
    :try_start_0
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 717
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->v:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 718
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/b;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/d;->v:Ljava/lang/String;

    :cond_1
    const-string v0, "c"

    .line 720
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->v:Ljava/lang/String;

    invoke-virtual {p2, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 721
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    .line 722
    iput p1, v0, Landroid/os/Message;->what:I

    .line 723
    invoke-virtual {v0, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 724
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->l:Landroid/os/Messenger;

    iput-object p1, v0, Landroid/os/Message;->replyTo:Landroid/os/Messenger;

    .line 726
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->k:Landroid/os/Messenger;

    if-eqz p1, :cond_2

    .line 727
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->k:Landroid/os/Messenger;

    invoke-virtual {p1, v0}, Landroid/os/Messenger;->send(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-void

    :catchall_0
    move-exception p1

    .line 730
    instance-of p2, p1, Ljava/lang/IllegalStateException;

    const/4 v0, 0x0

    if-eqz p2, :cond_3

    .line 731
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    const-string v1, "sending message to a Handler on a dead thread"

    invoke-virtual {p2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_3

    const/4 p2, 0x1

    goto :goto_0

    :cond_3
    const/4 p2, 0x0

    .line 733
    :goto_0
    instance-of v1, p1, Landroid/os/RemoteException;

    if-nez v1, :cond_4

    if-eqz p2, :cond_5

    :cond_4
    const/4 p2, 0x0

    .line 736
    iput-object p2, p0, Lcom/amap/api/col/3l/d;->k:Landroid/os/Messenger;

    .line 737
    iput-boolean v0, p0, Lcom/amap/api/col/3l/d;->E:Z

    :cond_5
    const-string p2, "ALManager"

    const-string v0, "sendLocMessage"

    .line 739
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(ILjava/lang/Object;J)V
    .locals 2

    .line 434
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->r:Ljava/lang/Object;

    monitor-enter v0

    .line 435
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->z:Lcom/amap/api/col/3l/d$a;

    if-eqz v1, :cond_1

    .line 436
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 437
    iput p1, v1, Landroid/os/Message;->what:I

    .line 438
    instance-of p1, p2, Landroid/os/Bundle;

    if-eqz p1, :cond_0

    .line 439
    check-cast p2, Landroid/os/Bundle;

    invoke-virtual {v1, p2}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    goto :goto_0

    .line 441
    :cond_0
    iput-object p2, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 443
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->z:Lcom/amap/api/col/3l/d$a;

    invoke-virtual {p1, v1, p3, p4}, Lcom/amap/api/col/3l/d$a;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 445
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private static a(Landroid/content/Context;)V
    .locals 3

    .line 694
    sget-object v0, Lcom/amap/api/col/3l/d;->J:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 695
    invoke-static {}, Lcom/amap/api/col/3l/jd;->a()Lcom/amap/api/col/3l/jd;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3l/d$1;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3l/d$1;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/jd;->a(Lcom/amap/api/col/3l/je;)V

    :cond_0
    return-void
.end method

.method private a(Landroid/content/Intent;)V
    .locals 3

    .line 806
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->M:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "startServiceImpl"

    .line 811
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Landroid/content/Intent;Z)V
    .locals 5

    .line 2415
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    if-eqz v0, :cond_2

    .line 2416
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    const/4 v2, 0x1

    if-lt v0, v1, :cond_1

    if-eqz p2, :cond_1

    .line 2418
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->t()Z

    move-result p2

    if-nez p2, :cond_0

    const-string p1, "amapapi"

    const-string p2, "-------------\u8c03\u7528\u540e\u53f0\u5b9a\u4f4d\u670d\u52a1\uff0c\u7f3a\u5c11\u6743\u9650\uff1aandroid.permission.FOREGROUND_SERVICE--------------"

    .line 2419
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2424
    :cond_0
    :try_start_0
    iget-object p2, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    const-string v0, "startForegroundService"

    new-array v1, v2, [Ljava/lang/Class;

    .line 2425
    const-class v3, Landroid/content/Intent;

    const/4 v4, 0x0

    aput-object v3, v1, v4

    invoke-virtual {p2, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    .line 2426
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    new-array v1, v2, [Ljava/lang/Object;

    aput-object p1, v1, v4

    invoke-virtual {p2, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 2428
    :catchall_0
    iget-object p2, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 2431
    :cond_1
    iget-object p2, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-virtual {p2, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 2433
    :goto_0
    iput-boolean v2, p0, Lcom/amap/api/col/3l/d;->B:Z

    :cond_2
    return-void
.end method

.method private a(Landroid/os/Bundle;)V
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 2231
    :try_start_0
    const-class v1, Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const-string v1, "loc"

    .line 2232
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/AMapLocation;

    const-string v2, "nb"

    .line 2233
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/amap/api/col/3l/d;->A:Ljava/lang/String;

    const-string v2, "statics"

    .line 2235
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Lcom/autonavi/aps/amapapi/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    .line 2237
    :try_start_1
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v2

    if-nez v2, :cond_1

    .line 2238
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    if-eqz v2, :cond_1

    .line 2239
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    invoke-virtual {v2}, Lcom/amap/api/col/3l/h;->c()V

    .line 2240
    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocation;->getAdCode()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 2241
    sput-object v1, Lcom/amap/api/col/3l/h;->y:Lcom/amap/api/location/AMapLocation;

    goto :goto_0

    :catchall_0
    move-exception v1

    move-object p1, v0

    goto :goto_1

    :cond_0
    move-object p1, v0

    move-object v1, p1

    .line 2247
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    if-eqz v2, :cond_2

    .line 2248
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    iget-object v3, p0, Lcom/amap/api/col/3l/d;->A:Ljava/lang/String;

    invoke-virtual {v2, v1, v3}, Lcom/amap/api/col/3l/h;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;)Lcom/amap/api/location/AMapLocation;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :cond_2
    move-object v0, v1

    goto :goto_2

    :catchall_1
    move-exception v1

    :goto_1
    const-string v2, "AmapLocationManager"

    const-string v3, "resultLbsLocationSuccess"

    .line 2253
    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2255
    :goto_2
    invoke-direct {p0, v0, p1}, Lcom/amap/api/col/3l/d;->a(Lcom/amap/api/location/AMapLocation;Lcom/autonavi/aps/amapapi/a;)V

    return-void
.end method

.method private a(Landroid/os/Message;)V
    .locals 2

    .line 1233
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "loc"

    .line 1234
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/amap/api/location/AMapLocation;

    const-string v1, "lastLocNb"

    .line 1235
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1237
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/d;->f(Lcom/amap/api/location/AMapLocation;)V

    .line 1239
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->j:Lcom/amap/api/col/3l/j;

    invoke-virtual {v1, v0, p1}, Lcom/amap/api/col/3l/j;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1241
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->j:Lcom/amap/api/col/3l/j;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/j;->d()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "doSaveLastLocation"

    .line 1244
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/d;IJ)V
    .locals 1

    const/4 v0, 0x0

    .line 67
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/d;ILandroid/os/Bundle;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/d;->a(ILandroid/os/Bundle;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/d;Landroid/os/Bundle;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->a(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/d;Landroid/os/Message;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->b(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/d;Lcom/amap/api/location/AMapLocation;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->a(Lcom/amap/api/location/AMapLocation;)V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/d;Lcom/amap/api/location/AMapLocationListener;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->c(Lcom/amap/api/location/AMapLocationListener;)V

    return-void
.end method

.method private a(Lcom/amap/api/location/AMapLocation;)V
    .locals 8

    .line 975
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 976
    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocation;->setLocationType(I)V

    .line 982
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_3

    .line 983
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v2

    .line 984
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmpl-double v0, v2, v6

    if-nez v0, :cond_1

    cmpl-double v0, v4, v6

    if-eqz v0, :cond_2

    :cond_1
    const-wide v6, -0x3fa9800000000000L    # -90.0

    cmpg-double v0, v2, v6

    if-ltz v0, :cond_2

    const-wide v6, 0x4056800000000000L    # 90.0

    cmpl-double v0, v2, v6

    if-gtz v0, :cond_2

    const-wide v2, -0x3f99800000000000L    # -180.0

    cmpg-double v0, v4, v2

    if-ltz v0, :cond_2

    const-wide v2, 0x4066800000000000L    # 180.0

    cmpl-double v0, v4, v2

    if-lez v0, :cond_3

    :cond_2
    const-string v0, "errorLatLng"

    .line 988
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->toStr()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 989
    invoke-virtual {p1, v1}, Lcom/amap/api/location/AMapLocation;->setLocationType(I)V

    const/16 v0, 0x8

    .line 990
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    const-string v0, "LatLng is error#0802"

    .line 991
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    :cond_3
    const-string v0, "gps"

    .line 994
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getProvider()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    .line 995
    invoke-virtual {v0}, Lcom/amap/api/col/3l/h;->b()Z

    move-result v0

    if-nez v0, :cond_5

    .line 997
    :cond_4
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAltitude()D

    move-result-wide v0

    .line 996
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->c(D)D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/amap/api/location/AMapLocation;->setAltitude(D)V

    .line 999
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getBearing()F

    move-result v0

    .line 998
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(F)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setBearing(F)V

    .line 1001
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v0

    .line 1000
    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(F)F

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setSpeed(F)V

    .line 1005
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->c(Lcom/amap/api/location/AMapLocation;)V

    .line 1006
    invoke-static {p1}, Lcom/amap/api/col/3l/d;->b(Lcom/amap/api/location/AMapLocation;)V

    .line 1007
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catchall_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/location/AMapLocationListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1009
    :try_start_1
    invoke-interface {v1, p1}, Lcom/amap/api/location/AMapLocationListener;->onLocationChanged(Lcom/amap/api/location/AMapLocation;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_1
    :cond_5
    return-void
.end method

.method private declared-synchronized a(Lcom/amap/api/location/AMapLocation;Lcom/autonavi/aps/amapapi/a;)V
    .locals 3

    monitor-enter p0

    if-nez p1, :cond_0

    .line 1153
    :try_start_0
    new-instance p1, Lcom/amap/api/location/AMapLocation;

    const-string v0, ""

    invoke-direct {p1, v0}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x8

    .line 1154
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    const-string v0, "amapLocation is null#0801"

    .line 1155
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    :cond_0
    const-string v0, "gps"

    .line 1157
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getProvider()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "lbs"

    .line 1158
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setProvider(Ljava/lang/String;)V

    .line 1161
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    if-nez v0, :cond_2

    .line 1162
    new-instance v0, Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationQualityReport;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1165
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)V

    .line 1166
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    if-eqz v0, :cond_3

    .line 1167
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/h;->e()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setGPSSatellites(I)V

    .line 1168
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/h;->d()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setGpsStatus(I)V

    .line 1171
    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->g(Landroid/content/Context;)Z

    move-result v0

    .line 1172
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-virtual {v1, v0}, Lcom/amap/api/location/AMapLocationQualityReport;->setWifiAble(Z)V

    .line 1173
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetworkType(Ljava/lang/String;)V

    .line 1174
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const-string v0, "gps"

    .line 1175
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getProvider()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 1176
    :cond_4
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetUseTime(J)V

    :cond_5
    if-eqz p2, :cond_6

    .line 1179
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-virtual {p2}, Lcom/autonavi/aps/amapapi/a;->a()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetUseTime(J)V

    .line 1181
    :cond_6
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    sget-boolean v1, Lcom/amap/api/col/3l/d;->I:Z

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setInstallHighDangerMockApp(Z)V

    .line 1182
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setLocationQualityReport(Lcom/amap/api/location/AMapLocationQualityReport;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1184
    :try_start_1
    iget-boolean v0, p0, Lcom/amap/api/col/3l/d;->F:Z

    if-eqz v0, :cond_8

    .line 1185
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->A:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lcom/amap/api/col/3l/d;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;)V

    if-eqz p2, :cond_7

    .line 1187
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    invoke-virtual {p2, v0, v1}, Lcom/autonavi/aps/amapapi/a;->d(J)V

    .line 1189
    :cond_7
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;Lcom/amap/api/location/AMapLocation;Lcom/autonavi/aps/amapapi/a;)V

    .line 1190
    iget-object p2, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {p2, p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;Lcom/amap/api/location/AMapLocation;)V

    .line 1192
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->clone()Lcom/amap/api/location/AMapLocation;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/d;->d(Lcom/amap/api/location/AMapLocation;)V

    .line 1194
    iget-object p2, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {p2}, Lcom/autonavi/aps/amapapi/utils/f;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/utils/f;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/autonavi/aps/amapapi/utils/f;->a(Lcom/amap/api/location/AMapLocation;)V

    .line 1195
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/f;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/utils/f;

    move-result-object p1

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/utils/f;->b()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    const-string p2, "ALManager"

    const-string v0, "handlerLocation part2"

    .line 1199
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1202
    :cond_8
    :goto_0
    iget-boolean p1, p0, Lcom/amap/api/col/3l/d;->p:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz p1, :cond_9

    .line 1203
    monitor-exit p0

    return-void

    .line 1209
    :cond_9
    :try_start_3
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result p1

    if-eqz p1, :cond_a

    .line 1210
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->l()V

    const/16 p1, 0xe

    const/4 p2, 0x0

    .line 1211
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/d;->a(ILandroid/os/Bundle;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1215
    :cond_a
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    :try_start_4
    const-string p2, "ALManager"

    const-string v0, "handlerLocation part3"

    .line 1214
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1216
    monitor-exit p0

    return-void

    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;)V
    .locals 3

    .line 1219
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "loc"

    .line 1220
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string p1, "lastLocNb"

    .line 1221
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0x3f6

    const-wide/16 v1, 0x0

    .line 1223
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V

    return-void
.end method

.method private static a(Lcom/autonavi/aps/amapapi/b;)V
    .locals 2

    .line 1595
    :try_start_0
    invoke-virtual {p0}, Lcom/autonavi/aps/amapapi/b;->d()V

    .line 1596
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption;->setNeedAddress(Z)Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 1597
    new-instance v0, Lcom/autonavi/aps/amapapi/a;

    invoke-direct {v0}, Lcom/autonavi/aps/amapapi/a;-><init>()V

    const/4 v1, 0x1

    .line 1598
    invoke-virtual {p0, v1, v0}, Lcom/autonavi/aps/amapapi/b;->a(ZLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    const-string v0, "ALManager"

    const-string v1, "apsLocation:doFirstNetLocate 2"

    .line 1601
    invoke-static {p0, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/autonavi/aps/amapapi/b;Lcom/autonavi/aps/amapapi/a;)V
    .locals 1

    .line 1570
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/b;->a(Landroid/content/Context;)V

    .line 1571
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 1572
    invoke-virtual {p1, p2}, Lcom/autonavi/aps/amapapi/b;->b(Lcom/autonavi/aps/amapapi/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ALManager"

    const-string v0, "initApsBase"

    .line 1574
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static a(Lcom/autonavi/aps/amapapi/b;Lcom/autonavi/aps/amapapi/model/a;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 1611
    :try_start_0
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_0

    .line 1612
    invoke-virtual {p0, p1}, Lcom/autonavi/aps/amapapi/b;->b(Lcom/autonavi/aps/amapapi/model/a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string p1, "ALManager"

    const-string v0, "apsLocation:doFirstAddCache"

    .line 1615
    invoke-static {p0, p1, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3l/d;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/amap/api/col/3l/d;->E:Z

    return p1
.end method

.method static synthetic b(Lcom/amap/api/col/3l/d;)Lcom/amap/api/col/3l/g;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/amap/api/col/3l/d;->D:Lcom/amap/api/col/3l/g;

    return-object p0
.end method

.method private b(Lcom/autonavi/aps/amapapi/b;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 13

    const-string v0, "ALManager"

    const/4 v1, 0x0

    .line 1626
    iput-object v1, p0, Lcom/amap/api/col/3l/d;->a:Lcom/autonavi/aps/amapapi/model/a;

    .line 1627
    new-instance v2, Lcom/autonavi/aps/amapapi/a;

    invoke-direct {v2}, Lcom/autonavi/aps/amapapi/a;-><init>()V

    .line 1631
    :try_start_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Lcom/autonavi/aps/amapapi/a;->c(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    .line 1633
    :try_start_1
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption;->getAPIKEY()Ljava/lang/String;

    move-result-object v3

    .line 1634
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_0

    .line 1635
    iget-object v4, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v4, v3}, Lcom/amap/api/col/3l/fk;->a(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    :try_start_2
    const-string v4, "apsLocation setAuthKey"

    .line 1638
    invoke-static {v3, v0, v4}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    .line 1642
    :cond_0
    :goto_0
    :try_start_3
    invoke-static {}, Lcom/amap/api/location/UmidtokenInfo;->getUmidtoken()Ljava/lang/String;

    move-result-object v3

    .line 1643
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_1

    .line 1644
    invoke-static {v3}, Lcom/amap/api/col/3l/fm;->a(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v3

    :try_start_4
    const-string v4, "apsLocation setUmidToken"

    .line 1647
    invoke-static {v3, v0, v4}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1649
    :cond_1
    :goto_1
    invoke-direct {p0, p1, v2}, Lcom/amap/api/col/3l/d;->a(Lcom/autonavi/aps/amapapi/b;Lcom/autonavi/aps/amapapi/a;)V

    .line 1651
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/a;->m()Z

    move-result v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    const/4 v4, 0x0

    .line 1653
    :try_start_5
    iget-object v5, p0, Lcom/amap/api/col/3l/d;->K:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v5}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 1654
    iget-object v5, p0, Lcom/amap/api/col/3l/d;->K:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v5}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result v5

    invoke-direct {p0, p1, v5}, Lcom/amap/api/col/3l/d;->a(Lcom/autonavi/aps/amapapi/b;Z)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 1656
    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v6

    invoke-static {v6, v7}, Lcom/autonavi/aps/amapapi/utils/a;->a(J)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_3

    .line 1659
    :cond_2
    iget-object v6, p0, Lcom/amap/api/col/3l/d;->K:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v6}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 1660
    iget-object v6, p0, Lcom/amap/api/col/3l/d;->K:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v6}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheTimeOut()I

    move-result v6

    .line 1661
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->a()J

    move-result-wide v7

    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v9

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x0

    cmp-long v11, v7, v9

    if-lez v11, :cond_4

    int-to-long v9, v6

    cmp-long v6, v7, v9

    if-gez v6, :cond_4

    .line 1663
    iput-object v5, p0, Lcom/amap/api/col/3l/d;->a:Lcom/autonavi/aps/amapapi/model/a;

    const/16 v6, 0xa

    .line 1664
    invoke-virtual {v5, v6}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V

    goto :goto_2

    .line 1670
    :cond_3
    invoke-direct {p0, p1, v4}, Lcom/amap/api/col/3l/d;->a(Lcom/autonavi/aps/amapapi/b;Z)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v5
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v5

    :try_start_6
    const-string v6, "apscach"

    .line 1673
    invoke-static {v5, v0, v6}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    :cond_4
    :goto_2
    move-object v5, v1

    :goto_3
    const/4 v6, 0x1

    if-nez v5, :cond_7

    if-nez v3, :cond_5

    const/4 v7, 0x1

    goto :goto_4

    :cond_5
    const/4 v7, 0x0

    .line 1678
    :goto_4
    :try_start_7
    invoke-virtual {p1, v7, v2}, Lcom/autonavi/aps/amapapi/b;->a(ZLcom/autonavi/aps/amapapi/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v5

    if-eqz v5, :cond_6

    .line 1679
    invoke-virtual {v5}, Lcom/autonavi/aps/amapapi/model/a;->getErrorCode()I

    move-result v7
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    if-nez v7, :cond_6

    const/4 v4, 0x1

    :cond_6
    move-object v7, v5

    move v5, v4

    const/4 v4, 0x1

    goto :goto_6

    :catchall_3
    move-exception v7

    :try_start_8
    const-string v8, "apsLocation:doFirstNetLocate"

    .line 1687
    invoke-static {v7, v0, v8}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    move-object v7, v5

    const/4 v4, 0x1

    goto :goto_5

    :catchall_4
    move-exception v1

    move-object v7, v5

    goto/16 :goto_b

    :cond_7
    move-object v7, v5

    :goto_5
    const/4 v5, 0x0

    :goto_6
    if-eqz v7, :cond_8

    .line 1697
    :try_start_9
    invoke-virtual {v7}, Lcom/autonavi/aps/amapapi/model/a;->k()Ljava/lang/String;

    move-result-object v1

    .line 1698
    invoke-virtual {v7}, Lcom/autonavi/aps/amapapi/model/a;->clone()Lcom/amap/api/location/AMapLocation;

    move-result-object v8
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    move-object v12, v8

    move-object v8, v1

    move-object v1, v12

    goto :goto_7

    :catchall_5
    move-exception v1

    goto/16 :goto_b

    :cond_8
    move-object v8, v1

    .line 1701
    :goto_7
    :try_start_a
    iget-object v9, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v9}, Lcom/amap/api/location/AMapLocationClientOption;->isLocationCacheEnable()Z

    move-result v9

    if-eqz v9, :cond_9

    iget-object v9, p0, Lcom/amap/api/col/3l/d;->j:Lcom/amap/api/col/3l/j;

    if-eqz v9, :cond_9

    .line 1702
    iget-object v9, p0, Lcom/amap/api/col/3l/d;->j:Lcom/amap/api/col/3l/j;

    iget-object v10, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v10}, Lcom/amap/api/location/AMapLocationClientOption;->getLastLocationLifeCycle()J

    move-result-wide v10

    invoke-virtual {v9, v1, v8, v10, v11}, Lcom/amap/api/col/3l/j;->a(Lcom/amap/api/location/AMapLocation;Ljava/lang/String;J)Lcom/amap/api/location/AMapLocation;

    move-result-object v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    goto :goto_8

    :catchall_6
    move-exception v8

    :try_start_b
    const-string v9, "fixLastLocation"

    .line 1705
    invoke-static {v8, v0, v9}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 1709
    :cond_9
    :goto_8
    :try_start_c
    iget-object v8, p0, Lcom/amap/api/col/3l/d;->K:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v8}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result v8

    if-eqz v8, :cond_a

    iget-object v8, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    if-eqz v8, :cond_a

    .line 1710
    iget-object v8, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    const/16 v9, 0xd

    invoke-virtual {v8, v9}, Lcom/amap/api/col/3l/d$c;->removeMessages(I)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    .line 1716
    :catchall_7
    :cond_a
    :try_start_d
    new-instance v8, Landroid/os/Bundle;

    invoke-direct {v8}, Landroid/os/Bundle;-><init>()V

    if-eqz v1, :cond_b

    const-string v9, "loc"

    .line 1718
    invoke-virtual {v8, v9, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const-string v1, "nb"

    .line 1719
    invoke-virtual {v7}, Lcom/autonavi/aps/amapapi/model/a;->k()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v1, v9}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "statics"

    .line 1721
    invoke-virtual {v8, v1, v2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 1727
    :cond_b
    invoke-direct {p0, v8}, Lcom/amap/api/col/3l/d;->a(Landroid/os/Bundle;)V

    if-eqz v5, :cond_c

    .line 1729
    invoke-static {p1, v7}, Lcom/amap/api/col/3l/d;->a(Lcom/autonavi/aps/amapapi/b;Lcom/autonavi/aps/amapapi/model/a;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    goto :goto_9

    :catchall_8
    move-exception v1

    :try_start_e
    const-string v2, "apsLocation:callback"

    .line 1732
    invoke-static {v1, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    :goto_9
    if-eqz v4, :cond_d

    if-eqz v3, :cond_d

    .line 1736
    sget-boolean v1, Lcom/amap/api/col/3l/d;->g:Z

    if-nez v1, :cond_d

    .line 1737
    sput-boolean v6, Lcom/amap/api/col/3l/d;->g:Z

    .line 1738
    invoke-static {p1}, Lcom/amap/api/col/3l/d;->a(Lcom/autonavi/aps/amapapi/b;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 1746
    :cond_d
    :goto_a
    :try_start_f
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/b;->e()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    goto :goto_c

    :catchall_9
    move-exception v2

    move-object v7, v1

    move-object v1, v2

    :goto_b
    :try_start_10
    const-string v2, "apsLocation"

    .line 1741
    invoke-static {v1, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_b

    goto :goto_a

    :catchall_a
    :goto_c
    return-object v7

    :catchall_b
    move-exception v0

    .line 1746
    :try_start_11
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/b;->e()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_c

    .line 1751
    :catchall_c
    throw v0
.end method

.method private b(Landroid/os/Looper;)V
    .locals 3

    const-string v0, "ALManager"

    if-nez p1, :cond_1

    .line 645
    :try_start_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object p1

    if-nez p1, :cond_0

    .line 646
    new-instance p1, Lcom/amap/api/col/3l/d$c;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p1, p0, v1}, Lcom/amap/api/col/3l/d$c;-><init>(Lcom/amap/api/col/3l/d;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    goto :goto_0

    .line 648
    :cond_0
    new-instance p1, Lcom/amap/api/col/3l/d$c;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3l/d$c;-><init>(Lcom/amap/api/col/3l/d;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    goto :goto_0

    .line 651
    :cond_1
    new-instance v1, Lcom/amap/api/col/3l/d$c;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3l/d$c;-><init>(Lcom/amap/api/col/3l/d;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v1, "init 1"

    .line 654
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 659
    :goto_0
    :try_start_1
    new-instance p1, Lcom/amap/api/col/3l/j;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-direct {p1, v1}, Lcom/amap/api/col/3l/j;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/d;->j:Lcom/amap/api/col/3l/j;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_2
    const-string v1, "init 2"

    .line 661
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 666
    :goto_1
    new-instance p1, Lcom/amap/api/col/3l/d$b;

    const-string v1, "amapLocManagerThread"

    invoke-direct {p1, v1, p0}, Lcom/amap/api/col/3l/d$b;-><init>(Ljava/lang/String;Lcom/amap/api/col/3l/d;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/d;->o:Lcom/amap/api/col/3l/d$b;

    const/4 v1, 0x5

    .line 667
    invoke-virtual {p1, v1}, Lcom/amap/api/col/3l/d$b;->setPriority(I)V

    .line 668
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->o:Lcom/amap/api/col/3l/d$b;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/d$b;->start()V

    .line 669
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->o:Lcom/amap/api/col/3l/d$b;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/d$b;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->a(Landroid/os/Looper;)Lcom/amap/api/col/3l/d$a;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/d;->z:Lcom/amap/api/col/3l/d$a;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    const-string v1, "init 5"

    .line 672
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 677
    :goto_2
    :try_start_3
    new-instance p1, Lcom/amap/api/col/3l/h;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    invoke-direct {p1, v1, v2}, Lcom/amap/api/col/3l/h;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    .line 678
    new-instance p1, Lcom/amap/api/col/3l/g;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    invoke-direct {p1, v1, v2}, Lcom/amap/api/col/3l/g;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/d;->D:Lcom/amap/api/col/3l/g;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    const-string v1, "init 3"

    .line 680
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 685
    :goto_3
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->s:Lcom/autonavi/aps/amapapi/utils/g;

    if-nez p1, :cond_2

    .line 686
    new-instance p1, Lcom/autonavi/aps/amapapi/utils/g;

    invoke-direct {p1}, Lcom/autonavi/aps/amapapi/utils/g;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/d;->s:Lcom/autonavi/aps/amapapi/utils/g;

    .line 690
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {p1}, Lcom/amap/api/col/3l/d;->a(Landroid/content/Context;)V

    return-void
.end method

.method private b(Landroid/os/Message;)V
    .locals 4

    .line 2270
    :try_start_0
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/amap/api/location/AMapLocation;

    .line 2271
    iget-boolean v0, p0, Lcom/amap/api/col/3l/d;->h:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->k:Landroid/os/Messenger;

    if-eqz v0, :cond_1

    .line 2272
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v2, "optBundle"

    .line 2273
    iget-object v3, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-static {v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v2, 0x0

    .line 2274
    invoke-direct {p0, v2, v0}, Lcom/amap/api/col/3l/d;->a(ILandroid/os/Bundle;)V

    .line 2275
    iget-boolean v0, p0, Lcom/amap/api/col/3l/d;->F:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    .line 2276
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/d;->a(ILandroid/os/Bundle;)V

    .line 2278
    :cond_0
    iput-boolean v2, p0, Lcom/amap/api/col/3l/d;->h:Z

    .line 2280
    :cond_1
    invoke-direct {p0, p1, v1}, Lcom/amap/api/col/3l/d;->a(Lcom/amap/api/location/AMapLocation;Lcom/autonavi/aps/amapapi/a;)V

    const/16 p1, 0x401

    .line 2282
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->a(I)V

    const-wide/32 v2, 0x493e0

    .line 2283
    invoke-direct {p0, p1, v1, v2, v3}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "resultGpsLocationSuccess"

    .line 2285
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3l/d;Landroid/os/Message;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->a(Landroid/os/Message;)V

    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3l/d;Lcom/amap/api/location/AMapLocation;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->g(Lcom/amap/api/location/AMapLocation;)V

    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3l/d;Lcom/amap/api/location/AMapLocationListener;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->d(Lcom/amap/api/location/AMapLocationListener;)V

    return-void
.end method

.method private static b(Lcom/amap/api/location/AMapLocation;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    .line 1024
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result v1

    if-eq v0, v1, :cond_1

    const/4 v0, 0x4

    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result v1

    if-ne v0, v1, :cond_2

    .line 1025
    :cond_1
    invoke-virtual {p0}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v0

    .line 1026
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v4, v2, v0

    if-lez v4, :cond_2

    .line 1028
    invoke-virtual {p0, v2, v3}, Lcom/amap/api/location/AMapLocation;->setTime(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3l/d;Z)Z
    .locals 0

    .line 67
    iput-boolean p1, p0, Lcom/amap/api/col/3l/d;->H:Z

    return p1
.end method

.method static synthetic b(Z)Z
    .locals 0

    .line 67
    sput-boolean p0, Lcom/amap/api/col/3l/d;->I:Z

    return p0
.end method

.method static synthetic c(Lcom/amap/api/col/3l/d;)Landroid/content/Context;
    .locals 0

    .line 67
    iget-object p0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    return-object p0
.end method

.method private c(Landroid/os/Message;)V
    .locals 4

    const-string v0, "h"

    const-string v1, "i"

    if-nez p1, :cond_0

    return-void

    .line 2327
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x0

    .line 2331
    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 2332
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/app/Notification;

    .line 2333
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->q()Landroid/content/Intent;

    move-result-object v3

    .line 2334
    invoke-virtual {v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2335
    invoke-virtual {v3, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string p1, "g"

    const/4 v0, 0x1

    .line 2336
    invoke-virtual {v3, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2337
    invoke-direct {p0, v3, v0}, Lcom/amap/api/col/3l/d;->a(Landroid/content/Intent;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "doEnableBackgroundLocation"

    .line 2339
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic c(Lcom/amap/api/col/3l/d;Landroid/os/Message;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->c(Landroid/os/Message;)V

    return-void
.end method

.method private c(Lcom/amap/api/location/AMapLocation;)V
    .locals 8

    if-eqz p1, :cond_7

    .line 1038
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLocationDetail()Ljava/lang/String;

    move-result-object v0

    .line 1040
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1041
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_0

    .line 1043
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object v0, v1

    .line 1045
    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v2, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19XSUZJX1NUQVRF"

    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    .line 1046
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v3, "WYW5kcm9pZC5wZXJtaXNzaW9uLkNIQU5HRV9XSUZJX1NUQVRF"

    invoke-static {v2, v3}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    .line 1047
    iget-object v3, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v4, "WYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19MT0NBVElPTl9FWFRSQV9DT01NQU5EUw=="

    invoke-static {v3, v4}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    .line 1048
    iget-object v4, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v5, "EYW5kcm9pZC5wZXJtaXNzaW9uLlJFQURfUEhPTkVfU1RBVEU="

    invoke-static {v4, v5}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    .line 1049
    iget-object v5, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v6, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O"

    invoke-static {v5, v6}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    .line 1050
    iget-object v6, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v7, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19DT0FSU0VfTE9DQVRJT04="

    invoke-static {v6, v7}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v6

    if-eqz v1, :cond_1

    const-string v1, "#pm1"

    goto :goto_1

    :cond_1
    const-string v1, "#pm0"

    .line 1051
    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, "1"

    const-string v7, "0"

    if-eqz v2, :cond_2

    move-object v2, v1

    goto :goto_2

    :cond_2
    move-object v2, v7

    .line 1052
    :goto_2
    :try_start_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_3

    move-object v2, v1

    goto :goto_3

    :cond_3
    move-object v2, v7

    .line 1053
    :goto_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_4

    move-object v2, v1

    goto :goto_4

    :cond_4
    move-object v2, v7

    .line 1054
    :goto_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_5

    move-object v2, v1

    goto :goto_5

    :cond_5
    move-object v2, v7

    .line 1055
    :goto_5
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v6, :cond_6

    goto :goto_6

    :cond_6
    move-object v1, v7

    .line 1056
    :goto_6
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1057
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    nop

    :catchall_0
    :cond_7
    return-void
.end method

.method private c(Lcom/amap/api/location/AMapLocationListener;)V
    .locals 1

    if-eqz p1, :cond_2

    .line 1260
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->e:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    .line 1261
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/d;->e:Ljava/util/ArrayList;

    .line 1263
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1264
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    return-void

    .line 1258
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "listener\u53c2\u6570\u4e0d\u80fd\u4e3anull"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private d(Landroid/os/Message;)V
    .locals 2

    const-string v0, "j"

    if-nez p1, :cond_0

    return-void

    .line 2370
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 2374
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 2375
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->q()Landroid/content/Intent;

    move-result-object v1

    .line 2376
    invoke-virtual {v1, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p1, "g"

    const/4 v0, 0x2

    .line 2377
    invoke-virtual {v1, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 p1, 0x0

    .line 2378
    invoke-direct {p0, v1, p1}, Lcom/amap/api/col/3l/d;->a(Landroid/content/Intent;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "doDisableBackgroundLocation"

    .line 2380
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic d(Lcom/amap/api/col/3l/d;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->p()V

    return-void
.end method

.method static synthetic d(Lcom/amap/api/col/3l/d;Landroid/os/Message;)V
    .locals 0

    .line 67
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->d(Landroid/os/Message;)V

    return-void
.end method

.method private d(Lcom/amap/api/location/AMapLocation;)V
    .locals 2

    .line 1072
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/d$c;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xa

    .line 1073
    iput v1, v0, Landroid/os/Message;->what:I

    .line 1074
    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1075
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/d$c;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method private d(Lcom/amap/api/location/AMapLocationListener;)V
    .locals 1

    .line 1435
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1436
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1438
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1439
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->l()V

    :cond_1
    return-void
.end method

.method static synthetic e(Lcom/amap/api/col/3l/d;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->j()V

    return-void
.end method

.method private declared-synchronized e(Lcom/amap/api/location/AMapLocation;)V
    .locals 3

    monitor-enter p0

    if-nez p1, :cond_0

    .line 1089
    :try_start_0
    new-instance p1, Lcom/amap/api/location/AMapLocation;

    const-string v0, ""

    invoke-direct {p1, v0}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x8

    .line 1090
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    const-string v0, "coarse amapLocation is null#2005"

    .line 1091
    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    .line 1094
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    if-nez v0, :cond_1

    .line 1095
    new-instance v0, Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationQualityReport;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1098
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)V

    .line 1099
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->D:Lcom/amap/api/col/3l/g;

    if-eqz v0, :cond_2

    .line 1100
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getSatellites()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setGPSSatellites(I)V

    .line 1101
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->D:Lcom/amap/api/col/3l/g;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/g;->b()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setGpsStatus(I)V

    .line 1105
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->g(Landroid/content/Context;)Z

    move-result v0

    .line 1106
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-virtual {v1, v0}, Lcom/amap/api/location/AMapLocationQualityReport;->setWifiAble(Z)V

    .line 1107
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetworkType(Ljava/lang/String;)V

    .line 1108
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetUseTime(J)V

    .line 1109
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    sget-boolean v1, Lcom/amap/api/col/3l/d;->I:Z

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationQualityReport;->setInstallHighDangerMockApp(Z)V

    .line 1110
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-virtual {p1, v0}, Lcom/amap/api/location/AMapLocation;->setLocationQualityReport(Lcom/amap/api/location/AMapLocationQualityReport;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1112
    :try_start_1
    iget-boolean v0, p0, Lcom/amap/api/col/3l/d;->F:Z

    if-eqz v0, :cond_3

    .line 1117
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;Lcom/amap/api/location/AMapLocation;)V

    .line 1119
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->clone()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/d;->d(Lcom/amap/api/location/AMapLocation;)V

    .line 1121
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/f;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/utils/f;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/autonavi/aps/amapapi/utils/f;->a(Lcom/amap/api/location/AMapLocation;)V

    .line 1122
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/f;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/utils/f;

    move-result-object p1

    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/utils/f;->b()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :try_start_2
    const-string v0, "ALManager"

    const-string v1, "handlerCoarseLocation part"

    .line 1126
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1129
    :cond_3
    :goto_0
    iget-boolean p1, p0, Lcom/amap/api/col/3l/d;->p:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz p1, :cond_4

    .line 1130
    monitor-exit p0

    return-void

    .line 1135
    :cond_4
    :try_start_3
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->D:Lcom/amap/api/col/3l/g;

    if-eqz p1, :cond_5

    .line 1136
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->l()V

    :cond_5
    const/16 p1, 0xe

    const/4 v0, 0x0

    .line 1138
    invoke-direct {p0, p1, v0}, Lcom/amap/api/col/3l/d;->a(ILandroid/os/Bundle;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1141
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    :try_start_4
    const-string v0, "ALManager"

    const-string v1, "handlerCoarseLocation part2"

    .line 1140
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 1142
    monitor-exit p0

    return-void

    :catchall_2
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method static synthetic f(Lcom/amap/api/col/3l/d;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->l()V

    return-void
.end method

.method private f(Lcom/amap/api/location/AMapLocation;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 2156
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/j;->b:Lcom/autonavi/aps/amapapi/storage/b;

    if-nez v1, :cond_1

    .line 2157
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->j:Lcom/amap/api/col/3l/j;

    if-eqz v1, :cond_2

    .line 2158
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->j:Lcom/amap/api/col/3l/j;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/j;->b()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    goto :goto_0

    .line 2161
    :cond_1
    sget-object v0, Lcom/amap/api/col/3l/j;->b:Lcom/autonavi/aps/amapapi/storage/b;

    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/storage/b;->a()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    .line 2163
    :cond_2
    :goto_0
    invoke-static {v0, p1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method static synthetic g(Lcom/amap/api/col/3l/d;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->r()V

    return-void
.end method

.method private g(Lcom/amap/api/location/AMapLocation;)V
    .locals 3

    .line 2201
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/d;->i:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->k:Landroid/os/Messenger;

    if-eqz v0, :cond_1

    .line 2202
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "optBundle"

    .line 2203
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const/4 v1, 0x0

    .line 2204
    invoke-direct {p0, v1, v0}, Lcom/amap/api/col/3l/d;->a(ILandroid/os/Bundle;)V

    .line 2205
    iget-boolean v0, p0, Lcom/amap/api/col/3l/d;->F:Z

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    const/4 v2, 0x0

    .line 2206
    invoke-direct {p0, v0, v2}, Lcom/amap/api/col/3l/d;->a(ILandroid/os/Bundle;)V

    .line 2208
    :cond_0
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->i:Z

    .line 2210
    :cond_1
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/d;->e(Lcom/amap/api/location/AMapLocation;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "resultGpsLocationSuccess"

    .line 2212
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private h()V
    .locals 3

    .line 449
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->r:Ljava/lang/Object;

    monitor-enter v0

    .line 450
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->z:Lcom/amap/api/col/3l/d$a;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 451
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->z:Lcom/amap/api/col/3l/d$a;

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/d$a;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 453
    :cond_0
    iput-object v2, p0, Lcom/amap/api/col/3l/d;->z:Lcom/amap/api/col/3l/d$a;

    .line 454
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method static synthetic h(Lcom/amap/api/col/3l/d;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->n()V

    return-void
.end method

.method static synthetic i(Lcom/amap/api/col/3l/d;)V
    .locals 1

    const/16 v0, 0x401

    .line 67
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/d;->a(I)V

    return-void
.end method

.method private i()Z
    .locals 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :cond_0
    const/4 v2, 0x1

    .line 753
    :try_start_0
    iget-object v3, p0, Lcom/amap/api/col/3l/d;->k:Landroid/os/Messenger;

    if-nez v3, :cond_1

    const-wide/16 v3, 0x64

    .line 754
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V

    add-int/2addr v1, v2

    const/16 v3, 0x32

    if-lt v1, v3, :cond_0

    .line 761
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->k:Landroid/os/Messenger;

    if-nez v1, :cond_3

    .line 762
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 763
    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 764
    new-instance v4, Lcom/amap/api/location/AMapLocation;

    const-string v5, ""

    invoke-direct {v4, v5}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const/16 v5, 0xa

    .line 765
    invoke-virtual {v4, v5}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    .line 766
    iget-object v5, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5}, Lcom/autonavi/aps/amapapi/utils/i;->k(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "\u8bf7\u68c0\u67e5\u914d\u7f6e\u6587\u4ef6\u662f\u5426\u914d\u7f6e\u670d\u52a1\uff0c\u5e76\u4e14manifest\u4e2dservice\u6807\u7b7e\u662f\u5426\u914d\u7f6e\u5728application\u6807\u7b7e\u5185#1003"

    .line 767
    invoke-virtual {v4, v5}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    const-string v5, "\u542f\u52a8ApsServcie\u5931\u8d25#1001"

    .line 769
    invoke-virtual {v4, v5}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    :goto_0
    const-string v5, "loc"

    .line 771
    invoke-virtual {v3, v5, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 772
    invoke-virtual {v1, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 773
    iput v2, v1, Landroid/os/Message;->what:I

    .line 774
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    invoke-virtual {v2, v1}, Lcom/amap/api/col/3l/d$c;->sendMessage(Landroid/os/Message;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    goto :goto_1

    :catchall_0
    move-exception v1

    const-string v2, "ALManager"

    const-string v3, "checkAPSManager"

    .line 779
    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    if-nez v0, :cond_5

    .line 782
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/autonavi/aps/amapapi/utils/i;->k(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_4

    const/16 v1, 0x837

    .line 786
    invoke-static {v2, v1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    goto :goto_2

    :cond_4
    const/16 v1, 0x835

    .line 791
    invoke-static {v2, v1}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    :cond_5
    :goto_2
    return v0
.end method

.method private declared-synchronized j()V
    .locals 10

    monitor-enter p0

    .line 1276
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-ge v0, v1, :cond_0

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v0, v2, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v2, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19DT0FSU0VfTE9DQVRJT04="

    invoke-static {v0, v2}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v2, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O"

    invoke-static {v0, v2}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-ge v0, v2, :cond_1

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    .line 1277
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v3, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O"

    invoke-static {v0, v3}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-ge v0, v2, :cond_2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v1, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    .line 1278
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-ge v0, v1, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v1, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19DT0FSU0VfTE9DQVRJT04="

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v1, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O"

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v2, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v1, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19DT0FSU0VfTE9DQVRJT04="

    .line 1279
    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-string v1, "EYW5kcm9pZC5wZXJtaXNzaW9uLkFDQ0VTU19GSU5FX0xPQ0FUSU9O"

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/i;->c(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 1280
    :cond_3
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->k()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1281
    monitor-exit p0

    return-void

    .line 1284
    :cond_4
    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    if-nez v0, :cond_5

    .line 1285
    new-instance v0, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {v0}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    .line 1287
    :cond_5
    iget-boolean v0, p0, Lcom/amap/api/col/3l/d;->F:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_6

    .line 1288
    monitor-exit p0

    return-void

    :cond_6
    const/4 v0, 0x1

    .line 1290
    :try_start_2
    iput-boolean v0, p0, Lcom/amap/api/col/3l/d;->F:Z

    .line 1291
    sget-object v1, Lcom/amap/api/col/3l/d$3;->a:[I

    iget-object v2, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/16 v2, 0x3f9

    const/16 v3, 0x403

    const/16 v4, 0x3f8

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    if-eq v1, v0, :cond_c

    const/4 v0, 0x2

    const/16 v8, 0x402

    const/16 v9, 0x3f7

    if-eq v1, v0, :cond_a

    const/4 v0, 0x3

    if-eq v1, v0, :cond_7

    goto :goto_0

    .line 1312
    :cond_7
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1314
    invoke-direct {p0, v4}, Lcom/amap/api/col/3l/d;->a(I)V

    .line 1315
    invoke-direct {p0, v2, v7, v5, v6}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V

    .line 1316
    invoke-direct {p0, v8, v7, v5, v6}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-void

    .line 1319
    :cond_8
    :try_start_3
    invoke-direct {p0, v3, v7, v5, v6}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V

    .line 1320
    invoke-direct {p0, v9, v7, v5, v6}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V

    .line 1321
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isGpsFirst()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1322
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getGpsFirstTimeout()J

    move-result-wide v5

    .line 1324
    :cond_9
    invoke-direct {p0, v4, v7, v5, v6}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 1330
    :goto_0
    monitor-exit p0

    return-void

    .line 1300
    :cond_a
    :try_start_4
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->m(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1301
    invoke-direct {p0, v4}, Lcom/amap/api/col/3l/d;->a(I)V

    .line 1302
    invoke-direct {p0, v2, v7, v5, v6}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V

    .line 1303
    invoke-direct {p0, v8, v7, v5, v6}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return-void

    .line 1305
    :cond_b
    :try_start_5
    invoke-direct {p0, v4}, Lcom/amap/api/col/3l/d;->a(I)V

    .line 1306
    invoke-direct {p0, v3, v7, v5, v6}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V

    .line 1307
    invoke-direct {p0, v9, v7, v5, v6}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 1309
    monitor-exit p0

    return-void

    .line 1294
    :cond_c
    :try_start_6
    invoke-direct {p0, v3, v7, v5, v6}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V

    .line 1295
    invoke-direct {p0, v2, v7, v5, v6}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V

    .line 1296
    invoke-direct {p0, v4, v7, v5, v6}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 1297
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method static synthetic j(Lcom/amap/api/col/3l/d;)V
    .locals 0

    .line 67
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->s()V

    return-void
.end method

.method private k()V
    .locals 4

    .line 1337
    new-instance v0, Lcom/amap/api/location/AMapLocation;

    const-string v1, ""

    invoke-direct {v0, v1}, Lcom/amap/api/location/AMapLocation;-><init>(Ljava/lang/String;)V

    const/16 v1, 0xc

    .line 1338
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setErrorCode(I)V

    const-string v1, "\u5b9a\u4f4d\u6743\u9650\u88ab\u7981\u7528,\u8bf7\u6388\u4e88\u5e94\u7528\u5b9a\u4f4d\u6743\u9650 #1201"

    .line 1339
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setLocationDetail(Ljava/lang/String;)V

    .line 1342
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    if-nez v1, :cond_0

    .line 1343
    new-instance v1, Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-direct {v1}, Lcom/amap/api/location/AMapLocationQualityReport;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    .line 1345
    :cond_0
    new-instance v1, Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-direct {v1}, Lcom/amap/api/location/AMapLocationQualityReport;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    const/4 v2, 0x4

    .line 1346
    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setGpsStatus(I)V

    .line 1347
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setGPSSatellites(I)V

    .line 1348
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v2, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)V

    .line 1349
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v2, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/i;->g(Landroid/content/Context;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setWifiAble(Z)V

    .line 1350
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    iget-object v2, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/i;->h(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetworkType(Ljava/lang/String;)V

    .line 1351
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    const-wide/16 v2, 0x0

    invoke-virtual {v1, v2, v3}, Lcom/amap/api/location/AMapLocationQualityReport;->setNetUseTime(J)V

    .line 1352
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->w:Lcom/amap/api/location/AMapLocationQualityReport;

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setLocationQualityReport(Lcom/amap/api/location/AMapLocationQualityReport;)V

    const/4 v1, 0x0

    const/16 v2, 0x849

    .line 1354
    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    .line 1355
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/d;->d(Lcom/amap/api/location/AMapLocation;)V

    return-void
.end method

.method private l()V
    .locals 3

    const/16 v0, 0x401

    .line 1366
    :try_start_0
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/d;->a(I)V

    .line 1367
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    if-eqz v0, :cond_0

    .line 1368
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/h;->a()V

    .line 1370
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->D:Lcom/amap/api/col/3l/g;

    if-eqz v0, :cond_1

    .line 1371
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->D:Lcom/amap/api/col/3l/g;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/g;->a()V

    :cond_1
    const/16 v0, 0x3f8

    .line 1373
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/d;->a(I)V

    const/4 v0, 0x0

    .line 1374
    iput-boolean v0, p0, Lcom/amap/api/col/3l/d;->F:Z

    .line 1375
    iput v0, p0, Lcom/amap/api/col/3l/d;->n:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "stopLocation"

    .line 1377
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private m()V
    .locals 4

    .line 1526
    new-instance v0, Lcom/autonavi/aps/amapapi/b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/b;-><init>(Z)V

    .line 1527
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/d;->b(Lcom/autonavi/aps/amapapi/b;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v0

    .line 1529
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->i()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 1531
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    if-eqz v0, :cond_1

    .line 1540
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    .line 1541
    invoke-virtual {v0}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_1

    :cond_0
    const-string v0, "1"

    goto :goto_0

    :cond_1
    const-string v0, "0"

    .line 1546
    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "optBundle"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const-string v2, "isCacheLoc"

    .line 1547
    invoke-virtual {v1, v2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1551
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/d;->a(ILandroid/os/Bundle;)V

    .line 1552
    iget-boolean v0, p0, Lcom/amap/api/col/3l/d;->F:Z

    if-eqz v0, :cond_2

    const/16 v0, 0xd

    const/4 v1, 0x0

    .line 1553
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/d;->a(ILandroid/os/Bundle;)V

    :cond_2
    return-void
.end method

.method private n()V
    .locals 5

    const-string v0, "ALManager"

    .line 1770
    :try_start_0
    sget-boolean v1, Lcom/amap/api/col/3l/d;->G:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lcom/amap/api/col/3l/d;->t:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/amap/api/col/3l/d;->N:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v1, :cond_0

    goto :goto_1

    .line 1777
    :cond_0
    :try_start_1
    iget-boolean v1, p0, Lcom/amap/api/col/3l/d;->t:Z

    if-eqz v1, :cond_1

    .line 1778
    invoke-virtual {p0}, Lcom/amap/api/col/3l/d;->a()Z

    move-result v1

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/amap/api/col/3l/d;->y:Z

    if-nez v1, :cond_1

    .line 1780
    iput-boolean v3, p0, Lcom/amap/api/col/3l/d;->y:Z

    .line 1781
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->p()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 1784
    :try_start_2
    iput-boolean v3, p0, Lcom/amap/api/col/3l/d;->y:Z

    const-string v4, "doLBSLocation reStartService"

    .line 1785
    invoke-static {v1, v0, v4}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1787
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->i()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1789
    iput-boolean v2, p0, Lcom/amap/api/col/3l/d;->y:Z

    .line 1790
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "optBundle"

    .line 1791
    iget-object v4, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-static {v4}, Lcom/autonavi/aps/amapapi/utils/b;->a(Lcom/amap/api/location/AMapLocationClientOption;)Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    const-string v2, "d"

    .line 1792
    invoke-static {}, Lcom/amap/api/location/UmidtokenInfo;->getUmidtoken()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1793
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    invoke-virtual {v2}, Lcom/amap/api/col/3l/h;->b()Z

    move-result v2

    if-nez v2, :cond_3

    .line 1794
    invoke-direct {p0, v3, v1}, Lcom/amap/api/col/3l/d;->a(ILandroid/os/Bundle;)V

    goto :goto_2

    .line 1771
    :cond_2
    :goto_1
    sput-boolean v2, Lcom/amap/api/col/3l/d;->G:Z

    .line 1772
    iput-boolean v3, p0, Lcom/amap/api/col/3l/d;->N:Z

    .line 1773
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->m()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1802
    :cond_3
    :goto_2
    :try_start_3
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1803
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->o()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :cond_4
    return-void

    :catchall_2
    move-exception v1

    :try_start_4
    const-string v2, "doLBSLocation"

    .line 1799
    invoke-static {v1, v0, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 1802
    :try_start_5
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v0

    if-nez v0, :cond_5

    .line 1803
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->o()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    :cond_5
    return-void

    :catchall_4
    move-exception v0

    .line 1802
    :try_start_6
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v1}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v1

    if-nez v1, :cond_6

    .line 1803
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->o()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 1807
    :catchall_5
    :cond_6
    throw v0
.end method

.method private o()V
    .locals 7

    .line 1812
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    sget-object v1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Device_Sensors:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    if-eq v0, v1, :cond_1

    const/16 v0, 0x3f8

    const/4 v1, 0x0

    .line 1814
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    cmp-long v6, v2, v4

    if-gez v6, :cond_0

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getInterval()J

    move-result-wide v4

    .line 1813
    :goto_0
    invoke-direct {p0, v0, v1, v4, v5}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V

    :cond_1
    return-void
.end method

.method private p()V
    .locals 2

    .line 1872
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->l:Landroid/os/Messenger;

    if-nez v0, :cond_0

    .line 1876
    new-instance v0, Landroid/os/Messenger;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    invoke-direct {v0, v1}, Landroid/os/Messenger;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/d;->l:Landroid/os/Messenger;

    .line 1878
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->q()Landroid/content/Intent;

    move-result-object v0

    .line 1881
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/d;->a(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private q()Landroid/content/Intent;
    .locals 3

    .line 1900
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->m:Landroid/content/Intent;

    if-nez v0, :cond_0

    .line 1901
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const-class v2, Lcom/amap/api/location/APSService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/d;->m:Landroid/content/Intent;

    .line 1905
    :cond_0
    :try_start_0
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption;->getAPIKEY()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1906
    invoke-static {}, Lcom/amap/api/location/AMapLocationClientOption;->getAPIKEY()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 1908
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/fj;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "startServiceImpl p2"

    .line 1911
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, ""

    .line 1913
    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->m:Landroid/content/Intent;

    const-string v2, "a"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1914
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->m:Landroid/content/Intent;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3l/fj;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "b"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1915
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->m:Landroid/content/Intent;

    invoke-static {}, Lcom/amap/api/location/UmidtokenInfo;->getUmidtoken()Ljava/lang/String;

    move-result-object v1

    const-string v2, "d"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1916
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->m:Landroid/content/Intent;

    return-object v0
.end method

.method private r()V
    .locals 3

    .line 2125
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 2126
    new-instance v1, Lcom/autonavi/aps/amapapi/a;

    invoke-direct {v1}, Lcom/autonavi/aps/amapapi/a;-><init>()V

    const-string v2, "#2001"

    .line 2127
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/a;->f(Ljava/lang/String;)V

    const-string v1, "\u6a21\u7cca\u6743\u9650\u4e0b\u4e0d\u652f\u6301\u4f4e\u529f\u8017\u5b9a\u4f4d#2001"

    .line 2128
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    const/16 v2, 0x869

    .line 2129
    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Ljava/lang/String;I)V

    .line 2131
    new-instance v1, Lcom/autonavi/aps/amapapi/model/a;

    const-string v2, ""

    invoke-direct {v1, v2}, Lcom/autonavi/aps/amapapi/model/a;-><init>(Ljava/lang/String;)V

    const/16 v2, 0x14

    .line 2132
    invoke-virtual {v1, v2}, Lcom/autonavi/aps/amapapi/model/a;->setErrorCode(I)V

    .line 2133
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setLocationDetail(Ljava/lang/String;)V

    .line 2135
    invoke-direct {p0, v1}, Lcom/amap/api/col/3l/d;->g(Lcom/amap/api/location/AMapLocation;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "apsLocation:callback"

    .line 2137
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private s()V
    .locals 3

    .line 2169
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->d:Lcom/amap/api/col/3l/h;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/h;->b(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 2170
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->D:Lcom/amap/api/col/3l/g;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/g;->b(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 2171
    iget-boolean v0, p0, Lcom/amap/api/col/3l/d;->F:Z

    if-eqz v0, :cond_0

    .line 2173
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->q:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2174
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->l()V

    .line 2175
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->j()V

    .line 2178
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getLocationMode()Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/d;->q:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    .line 2180
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->s:Lcom/autonavi/aps/amapapi/utils/g;

    if-eqz v0, :cond_2

    .line 2181
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->isOnceLocation()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2182
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->s:Lcom/autonavi/aps/amapapi/utils/g;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;I)V

    goto :goto_0

    .line 2184
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->s:Lcom/autonavi/aps/amapapi/utils/g;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;I)V

    .line 2186
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->s:Lcom/autonavi/aps/amapapi/utils/g;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    iget-object v2, p0, Lcom/amap/api/col/3l/d;->b:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;Lcom/amap/api/location/AMapLocationClientOption;)V

    :cond_2
    return-void
.end method

.method private t()Z
    .locals 7

    .line 2393
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v0}, Lcom/autonavi/aps/amapapi/utils/i;->j(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    const/4 v2, 0x0

    .line 2397
    :try_start_0
    iget-object v3, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    .line 2398
    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    check-cast v3, Landroid/app/Application;

    invoke-virtual {v3}, Landroid/app/Application;->getBaseContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "checkSelfPermission"

    new-array v5, v1, [Ljava/lang/Object;

    const-string v6, "android.permission.FOREGROUND_SERVICE"

    aput-object v6, v5, v2

    .line 2397
    invoke-static {v3, v4, v5}, Lcom/autonavi/aps/amapapi/utils/e;->b(Ljava/lang/Object;Ljava/lang/String;[Ljava/lang/Object;)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    :goto_0
    if-eqz v0, :cond_0

    return v2

    :cond_0
    return v1
.end method


# virtual methods
.method public final a(ILandroid/app/Notification;)V
    .locals 3

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 2309
    :cond_0
    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "i"

    .line 2310
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "h"

    .line 2311
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    const/16 p1, 0x3ff

    const-wide/16 v1, 0x0

    .line 2312
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ALManager"

    const-string v0, "disableBackgroundLocation"

    .line 2314
    invoke-static {p1, p2, v0}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final a(Landroid/webkit/WebView;)V
    .locals 2

    .line 613
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->L:Lcom/amap/api/col/3l/i;

    if-nez v0, :cond_0

    .line 614
    new-instance v0, Lcom/amap/api/col/3l/i;

    iget-object v1, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/amap/api/col/3l/i;-><init>(Landroid/content/Context;Landroid/webkit/WebView;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/d;->L:Lcom/amap/api/col/3l/i;

    .line 616
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/d;->L:Lcom/amap/api/col/3l/i;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/i;->a()V

    return-void
.end method

.method public final a(Lcom/amap/api/location/AMapLocationClientOption;)V
    .locals 3

    .line 477
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->clone()Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/d;->K:Lcom/amap/api/location/AMapLocationClientOption;

    const/16 v0, 0x3fa

    .line 478
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClientOption;->clone()Lcom/amap/api/location/AMapLocationClientOption;

    move-result-object p1

    const-wide/16 v1, 0x0

    invoke-direct {p0, v0, p1, v1, v2}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "setLocationOption"

    .line 480
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Lcom/amap/api/location/AMapLocationListener;)V
    .locals 3

    const/16 v0, 0x3ea

    const-wide/16 v1, 0x0

    .line 492
    :try_start_0
    invoke-direct {p0, v0, p1, v1, v2}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "setLocationListener"

    .line 494
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Z)V
    .locals 3

    .line 2353
    :try_start_0
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "j"

    .line 2354
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const/16 p1, 0x400

    const-wide/16 v1, 0x0

    .line 2355
    invoke-direct {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "disableBackgroundLocation"

    .line 2357
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a()Z
    .locals 1

    .line 430
    iget-boolean v0, p0, Lcom/amap/api/col/3l/d;->E:Z

    return v0
.end method

.method public final b()V
    .locals 4

    .line 522
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->K:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 523
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    if-eqz v0, :cond_0

    .line 524
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    const/16 v1, 0xd

    iget-object v2, p0, Lcom/amap/api/col/3l/d;->K:Lcom/amap/api/location/AMapLocationClientOption;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocationClientOption;->getCacheCallBackTime()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/amap/api/col/3l/d$c;->sendEmptyMessageDelayed(IJ)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    const/16 v0, 0x3eb

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    .line 530
    :try_start_1
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    :catchall_1
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "startLocation"

    .line 532
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final b(Lcom/amap/api/location/AMapLocationListener;)V
    .locals 3

    const/16 v0, 0x3ed

    const-wide/16 v1, 0x0

    .line 505
    :try_start_0
    invoke-direct {p0, v0, p1, v1, v2}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ALManager"

    const-string v1, "unRegisterLocationListener"

    .line 507
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final c()V
    .locals 4

    const/16 v0, 0x3ec

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    .line 544
    :try_start_0
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "stopLocation"

    .line 546
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final d()V
    .locals 4

    .line 560
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->L:Lcom/amap/api/col/3l/i;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 561
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->L:Lcom/amap/api/col/3l/i;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/i;->b()V

    .line 562
    iput-object v1, p0, Lcom/amap/api/col/3l/d;->L:Lcom/amap/api/col/3l/i;

    :cond_0
    const/16 v0, 0x3f3

    const-wide/16 v2, 0x0

    .line 564
    invoke-direct {p0, v0, v1, v2, v3}, Lcom/amap/api/col/3l/d;->a(ILjava/lang/Object;J)V

    const/4 v0, 0x1

    .line 565
    iput-boolean v0, p0, Lcom/amap/api/col/3l/d;->p:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "onDestroy"

    .line 567
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final e()Lcom/amap/api/location/AMapLocation;
    .locals 4

    const/4 v0, 0x0

    .line 580
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->j:Lcom/amap/api/col/3l/j;

    if-eqz v1, :cond_0

    .line 581
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->j:Lcom/amap/api/col/3l/j;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/j;->b()Lcom/amap/api/location/AMapLocation;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    .line 583
    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocation;->setTrustedLevel(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    const-string v2, "ALManager"

    const-string v3, "getLastKnownLocation"

    .line 587
    invoke-static {v1, v2, v3}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-object v0
.end method

.method public final f()V
    .locals 3

    .line 627
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->L:Lcom/amap/api/col/3l/i;

    if-eqz v0, :cond_0

    .line 628
    iget-object v0, p0, Lcom/amap/api/col/3l/d;->L:Lcom/amap/api/col/3l/i;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/i;->b()V

    const/4 v0, 0x0

    .line 629
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->L:Lcom/amap/api/col/3l/i;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ALManager"

    const-string v2, "stopAssistantLocation"

    .line 633
    invoke-static {v0, v1, v2}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method final g()V
    .locals 5

    const/4 v0, 0x0

    const/16 v1, 0xc

    .line 1448
    invoke-direct {p0, v1, v0}, Lcom/amap/api/col/3l/d;->a(ILandroid/os/Bundle;)V

    const/4 v1, 0x1

    .line 1450
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->h:Z

    .line 1451
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->i:Z

    const/4 v1, 0x0

    .line 1452
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->E:Z

    .line 1453
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->t:Z

    .line 1454
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->l()V

    .line 1456
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->s:Lcom/autonavi/aps/amapapi/utils/g;

    if-eqz v2, :cond_0

    .line 1457
    iget-object v3, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/autonavi/aps/amapapi/utils/g;->b(Landroid/content/Context;)V

    .line 1460
    :cond_0
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/f;->a(Landroid/content/Context;)Lcom/autonavi/aps/amapapi/utils/f;

    move-result-object v2

    invoke-virtual {v2}, Lcom/autonavi/aps/amapapi/utils/f;->a()V

    .line 1461
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/g;->a(Landroid/content/Context;)V

    .line 1464
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->u:Lcom/amap/api/col/3l/e;

    if-eqz v2, :cond_1

    .line 1465
    invoke-virtual {v2}, Lcom/amap/api/col/3l/e;->b()Landroid/os/Handler;

    move-result-object v2

    const/16 v3, 0xb

    invoke-virtual {v2, v3}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_0

    .line 1467
    :cond_1
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->M:Landroid/content/ServiceConnection;

    if-eqz v2, :cond_2

    .line 1468
    iget-object v3, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-virtual {v3, v2}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 1476
    :cond_2
    :goto_0
    :try_start_0
    iget-boolean v2, p0, Lcom/amap/api/col/3l/d;->B:Z

    if-eqz v2, :cond_3

    .line 1477
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->C:Landroid/content/Context;

    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->q()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    nop

    .line 1481
    :cond_3
    :goto_1
    iput-boolean v1, p0, Lcom/amap/api/col/3l/d;->B:Z

    .line 1486
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->e:Ljava/util/ArrayList;

    if-eqz v2, :cond_4

    .line 1487
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 1488
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->e:Ljava/util/ArrayList;

    .line 1490
    :cond_4
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->M:Landroid/content/ServiceConnection;

    .line 1492
    invoke-direct {p0}, Lcom/amap/api/col/3l/d;->h()V

    .line 1493
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->o:Lcom/amap/api/col/3l/d$b;

    if-eqz v2, :cond_6

    .line 1494
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x12

    if-lt v2, v3, :cond_5

    .line 1496
    :try_start_1
    iget-object v2, p0, Lcom/amap/api/col/3l/d;->o:Lcom/amap/api/col/3l/d$b;

    const-class v3, Landroid/os/HandlerThread;

    const-string v4, "quitSafely"

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v3, v4, v1}, Lcom/autonavi/aps/amapapi/utils/e;->a(Ljava/lang/Object;Ljava/lang/Class;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    .line 1501
    :catchall_1
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->o:Lcom/amap/api/col/3l/d$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/d$b;->quit()Z

    goto :goto_2

    .line 1504
    :cond_5
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->o:Lcom/amap/api/col/3l/d$b;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/d$b;->quit()Z

    .line 1508
    :cond_6
    :goto_2
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->o:Lcom/amap/api/col/3l/d$b;

    .line 1509
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->c:Lcom/amap/api/col/3l/d$c;

    if-eqz v1, :cond_7

    .line 1510
    invoke-virtual {v1, v0}, Lcom/amap/api/col/3l/d$c;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 1513
    :cond_7
    iget-object v1, p0, Lcom/amap/api/col/3l/d;->j:Lcom/amap/api/col/3l/j;

    if-eqz v1, :cond_8

    .line 1514
    invoke-virtual {v1}, Lcom/amap/api/col/3l/j;->c()V

    .line 1515
    iput-object v0, p0, Lcom/amap/api/col/3l/d;->j:Lcom/amap/api/col/3l/j;

    :cond_8
    return-void
.end method

.class public final Lcom/amap/api/col/3sl/m;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Lcom/amap/api/col/3sl/cv$a;
.implements Lcom/amap/api/col/3sl/l$a;
.implements Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;
.implements Lcom/autonavi/base/amap/mapcore/interfaces/IAMapListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/m$b;,
        Lcom/amap/api/col/3sl/m$c;,
        Lcom/amap/api/col/3sl/m$d;,
        Lcom/amap/api/col/3sl/m$a;
    }
.end annotation


# instance fields
.field private A:Z

.field private final B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

.field private C:Lcom/amap/api/col/3sl/ej;

.field private final D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

.field private E:Z

.field private F:I

.field private G:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private H:Z

.field private I:Z

.field private J:Z

.field private K:Lcom/amap/api/col/3sl/cm;

.field private L:Lcom/amap/api/maps/LocationSource;

.field private M:Z

.field private N:Z

.field private O:Lcom/amap/api/maps/model/Marker;

.field private P:Lcom/amap/api/maps/model/GLTFOverlay;

.field private Q:Z

.field private R:Z

.field private S:Z

.field private T:Z

.field private U:I

.field private V:Z

.field private W:Z

.field private X:Landroid/graphics/Rect;

.field private Y:I

.field private Z:Lcom/amap/api/maps/model/MyTrafficStyle;

.field protected a:Z

.field private aA:Ljava/util/concurrent/locks/Lock;

.field private aB:I

.field private aC:I

.field private aD:I

.field private aE:Lcom/amap/api/col/3sl/m$b;

.field private aF:Lcom/amap/api/col/3sl/cr;

.field private aG:Lcom/amap/api/maps/AMap$OnMultiPointClickListener;

.field private aH:Lcom/amap/api/col/3sl/l;

.field private aI:J

.field private aJ:Lcom/amap/api/col/3sl/m$a;

.field private aK:Lcom/amap/api/col/3sl/m$a;

.field private aL:Lcom/amap/api/col/3sl/m$a;

.field private aM:Lcom/amap/api/col/3sl/m$a;

.field private aN:Lcom/amap/api/col/3sl/m$a;

.field private aO:Lcom/amap/api/col/3sl/m$a;

.field private aP:Lcom/amap/api/col/3sl/m$a;

.field private aQ:Lcom/amap/api/col/3sl/m$a;

.field private aR:Lcom/amap/api/col/3sl/m$a;

.field private aS:Lcom/amap/api/col/3sl/m$a;

.field private aT:Lcom/amap/api/col/3sl/m$a;

.field private aU:Lcom/amap/api/col/3sl/m$a;

.field private aV:Lcom/amap/api/col/3sl/m$a;

.field private aW:Ljava/lang/Runnable;

.field private aX:Lcom/amap/api/col/3sl/m$a;

.field private aY:Lcom/autonavi/extra/b;

.field private aZ:Ljava/lang/String;

.field private aa:Ljava/lang/Thread;

.field private ab:Ljava/lang/Thread;

.field private ac:Lcom/amap/api/col/3sl/w;

.field private ad:Z

.field private ae:Z

.field private af:I

.field private ag:Lcom/amap/api/maps/CustomRenderer;

.field private ah:I

.field private ai:I

.field private aj:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/amap/api/col/3sl/ad;",
            ">;"
        }
    .end annotation
.end field

.field private ak:Lcom/amap/api/col/3sl/ct;

.field private al:Lcom/amap/api/col/3sl/cv;

.field private am:J

.field private an:Lcom/autonavi/base/ae/gmap/GLMapRender;

.field private ao:Lcom/amap/api/col/3sl/aa;

.field private ap:Z

.field private aq:F

.field private ar:F

.field private as:F

.field private at:Z

.field private au:Z

.field private av:Z

.field private volatile aw:Z

.field private volatile ax:Z

.field private ay:Z

.field private az:Z

.field protected b:Lcom/autonavi/base/amap/mapcore/MapConfig;

.field private ba:Ljava/lang/String;

.field private bb:Z

.field private bc:Z

.field private bd:I

.field private be:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

.field private bf:J

.field private bg:Lcom/amap/api/col/3sl/av;

.field private bh:[Lcom/autonavi/amap/mapcore/IPoint;

.field protected c:Lcom/amap/api/col/3sl/av;

.field d:Lcom/amap/api/col/3sl/dp;

.field protected e:Landroid/content/Context;

.field protected f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

.field public g:I

.field public h:I

.field i:Z

.field protected final j:Landroid/os/Handler;

.field k:Landroid/graphics/Point;

.field protected l:Ljava/lang/String;

.field m:[F

.field n:[F

.field o:[F

.field p:[F

.field q:Ljava/lang/String;

.field r:Ljava/lang/String;

.field s:I

.field private t:Lcom/amap/api/col/3sl/q;

.field private u:Lcom/amap/api/col/3sl/r;

.field private v:Lcom/amap/api/maps/model/AMapGestureListener;

.field private w:Lcom/amap/api/col/3sl/aw;

.field private x:Lcom/amap/api/maps/UiSettings;

.field private y:Lcom/autonavi/base/amap/api/mapcore/IProjectionDelegate;

.field private final z:Lcom/amap/api/col/3sl/ah;


# direct methods
.method public constructor <init>(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 939
    invoke-direct {p0, p1, p2, v0}, Lcom/amap/api/col/3sl/m;-><init>(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;Landroid/content/Context;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;Landroid/content/Context;Z)V
    .locals 6

    .line 942
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->t:Lcom/amap/api/col/3sl/q;

    .line 218
    new-instance v1, Lcom/amap/api/col/3sl/r;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/r;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->a:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->A:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->E:Z

    .line 241
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->H:Z

    .line 247
    new-instance v2, Lcom/autonavi/base/amap/mapcore/MapConfig;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;-><init>(Z)V

    iput-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->I:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->J:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->M:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->N:Z

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->Q:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->R:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->S:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->T:Z

    iput v1, p0, Lcom/amap/api/col/3sl/m;->U:I

    iput-boolean v3, p0, Lcom/amap/api/col/3sl/m;->V:Z

    iput-boolean v3, p0, Lcom/amap/api/col/3sl/m;->W:Z

    .line 272
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/amap/api/col/3sl/m;->X:Landroid/graphics/Rect;

    iput v3, p0, Lcom/amap/api/col/3sl/m;->Y:I

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->Z:Lcom/amap/api/maps/model/MyTrafficStyle;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->ad:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->ae:Z

    iput v1, p0, Lcom/amap/api/col/3sl/m;->af:I

    const/4 v2, -0x1

    iput v2, p0, Lcom/amap/api/col/3sl/m;->ah:I

    iput v2, p0, Lcom/amap/api/col/3sl/m;->ai:I

    .line 294
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aj:Ljava/util/List;

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->d:Lcom/amap/api/col/3sl/dp;

    const-wide/16 v4, -0x1

    iput-wide v4, p0, Lcom/amap/api/col/3sl/m;->am:J

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->ap:Z

    const/4 v4, 0x0

    iput v4, p0, Lcom/amap/api/col/3sl/m;->aq:F

    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, p0, Lcom/amap/api/col/3sl/m;->ar:F

    iput v4, p0, Lcom/amap/api/col/3sl/m;->as:F

    iput-boolean v3, p0, Lcom/amap/api/col/3sl/m;->at:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->au:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->av:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->ay:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->az:Z

    .line 351
    new-instance v4, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v4}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aA:Ljava/util/concurrent/locks/Lock;

    iput v1, p0, Lcom/amap/api/col/3sl/m;->aB:I

    iput-boolean v3, p0, Lcom/amap/api/col/3sl/m;->i:Z

    .line 381
    new-instance v4, Lcom/amap/api/col/3sl/m$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, p0, v5}, Lcom/amap/api/col/3sl/m$1;-><init>(Lcom/amap/api/col/3sl/m;Landroid/os/Looper;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    .line 777
    new-instance v4, Lcom/amap/api/col/3sl/m$11;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$11;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aJ:Lcom/amap/api/col/3sl/m$a;

    .line 789
    new-instance v4, Lcom/amap/api/col/3sl/m$21;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$21;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aK:Lcom/amap/api/col/3sl/m$a;

    .line 801
    new-instance v4, Lcom/amap/api/col/3sl/m$32;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$32;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aL:Lcom/amap/api/col/3sl/m$a;

    .line 809
    new-instance v4, Lcom/amap/api/col/3sl/m$41;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$41;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aM:Lcom/amap/api/col/3sl/m$a;

    .line 817
    new-instance v4, Lcom/amap/api/col/3sl/m$42;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$42;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aN:Lcom/amap/api/col/3sl/m$a;

    .line 825
    new-instance v4, Lcom/amap/api/col/3sl/m$43;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$43;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aO:Lcom/amap/api/col/3sl/m$a;

    .line 837
    new-instance v4, Lcom/amap/api/col/3sl/m$44;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$44;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aP:Lcom/amap/api/col/3sl/m$a;

    .line 849
    new-instance v4, Lcom/amap/api/col/3sl/m$45;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$45;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aQ:Lcom/amap/api/col/3sl/m$a;

    .line 861
    new-instance v4, Lcom/amap/api/col/3sl/m$2;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$2;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aR:Lcom/amap/api/col/3sl/m$a;

    .line 873
    new-instance v4, Lcom/amap/api/col/3sl/m$3;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$3;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aS:Lcom/amap/api/col/3sl/m$a;

    .line 885
    new-instance v4, Lcom/amap/api/col/3sl/m$4;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$4;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aT:Lcom/amap/api/col/3sl/m$a;

    .line 897
    new-instance v4, Lcom/amap/api/col/3sl/m$5;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$5;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aU:Lcom/amap/api/col/3sl/m$a;

    .line 905
    new-instance v4, Lcom/amap/api/col/3sl/m$6;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$6;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aV:Lcom/amap/api/col/3sl/m$a;

    .line 917
    new-instance v4, Lcom/amap/api/col/3sl/m$7;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$7;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aW:Ljava/lang/Runnable;

    .line 930
    new-instance v4, Lcom/amap/api/col/3sl/m$8;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$8;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aX:Lcom/amap/api/col/3sl/m$a;

    const-string v4, ""

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aZ:Ljava/lang/String;

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->ba:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->bb:Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->bc:Z

    iput v1, p0, Lcom/amap/api/col/3sl/m;->bd:I

    .line 1407
    new-instance v4, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    invoke-direct {v4}, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;-><init>()V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->be:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    .line 2243
    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->k:Landroid/graphics/Point;

    const-wide/16 v4, 0x0

    iput-wide v4, p0, Lcom/amap/api/col/3sl/m;->bf:J

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->l:Ljava/lang/String;

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->bg:Lcom/amap/api/col/3sl/av;

    const/16 v4, 0x10

    new-array v5, v4, [F

    iput-object v5, p0, Lcom/amap/api/col/3sl/m;->m:[F

    new-array v5, v4, [F

    iput-object v5, p0, Lcom/amap/api/col/3sl/m;->n:[F

    new-array v4, v4, [F

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->o:[F

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->bh:[Lcom/autonavi/amap/mapcore/IPoint;

    const/16 v0, 0xc

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->p:[F

    const-string v0, "precision highp float;\nattribute vec3 aVertex;//\u9876\u70b9\u6570\u7ec4,\u4e09\u7ef4\u5750\u6807\nuniform mat4 aMVPMatrix;//mvp\u77e9\u9635\nvoid main(){\n  gl_Position = aMVPMatrix * vec4(aVertex, 1.0);\n}"

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->q:Ljava/lang/String;

    const-string v0, "//\u6709\u989c\u8272 \u6ca1\u6709\u7eb9\u7406\nprecision highp float;\nvoid main(){\n  gl_FragColor = vec4(1.0,0,0,1.0);\n}"

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->r:Ljava/lang/String;

    iput v2, p0, Lcom/amap/api/col/3sl/m;->s:I

    iput-object p2, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 945
    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/amap/api/col/3sl/iq;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/ir;

    move-result-object v0

    .line 947
    iget-object v2, v0, Lcom/amap/api/col/3sl/ir;->a:Lcom/amap/api/col/3sl/iq$c;

    sget-object v4, Lcom/amap/api/col/3sl/iq$c;->a:Lcom/amap/api/col/3sl/iq$c;

    if-ne v2, v4, :cond_0

    .line 949
    invoke-static {p2}, Lcom/amap/api/col/3sl/ea;->a(Landroid/content/Context;)V

    .line 950
    sget-object v2, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v4, "init map delegate"

    invoke-static {v2, v4}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 954
    :cond_0
    new-instance v2, Lcom/autonavi/extra/b;

    invoke-direct {v2}, Lcom/autonavi/extra/b;-><init>()V

    iput-object v2, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    .line 956
    invoke-virtual {v2}, Lcom/autonavi/extra/b;->a()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    .line 959
    invoke-virtual {v2}, Lcom/autonavi/extra/b;->b()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 973
    invoke-static {v2}, Lcom/amap/api/col/3sl/jx;->a(Landroid/content/Context;)V

    .line 976
    invoke-static {}, Lcom/amap/api/col/3sl/dm;->a()Lcom/amap/api/col/3sl/dm;

    move-result-object v2

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-virtual {v2, v4}, Lcom/amap/api/col/3sl/dm;->a(Landroid/content/Context;)V

    .line 977
    invoke-static {p2}, Lcom/amap/api/col/3sl/ih;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/amap/api/col/3sl/x;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 978
    invoke-static {v2}, Lcom/amap/api/col/3sl/dd;->a(Landroid/content/Context;)V

    .line 980
    new-instance v2, Lcom/amap/api/col/3sl/aa;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3sl/aa;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v2, p0, Lcom/amap/api/col/3sl/m;->ao:Lcom/amap/api/col/3sl/aa;

    .line 982
    new-instance v2, Lcom/autonavi/base/ae/gmap/GLMapRender;

    invoke-direct {v2, p0}, Lcom/autonavi/base/ae/gmap/GLMapRender;-><init>(Lcom/autonavi/amap/mapcore/interfaces/IAMap;)V

    iput-object v2, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    .line 984
    invoke-interface {p1, v2}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 985
    new-instance v2, Lcom/amap/api/col/3sl/ab;

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {v2, p0, v4}, Lcom/amap/api/col/3sl/ab;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;)V

    iput-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 987
    new-instance v4, Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v5, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {v4, v5, p0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 988
    new-instance v4, Lcom/amap/api/col/3sl/ei;

    iget-object v5, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {v4, v5, p0, v2}, Lcom/amap/api/col/3sl/ei;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Lcom/amap/api/maps/interfaces/IGlOverlayLayer;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 990
    new-instance v4, Lcom/amap/api/col/3sl/ah;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/ah;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 991
    new-instance v5, Lcom/amap/api/col/3sl/m$c;

    invoke-direct {v5, p0, v1}, Lcom/amap/api/col/3sl/m$c;-><init>(Lcom/amap/api/col/3sl/m;B)V

    invoke-interface {v4, v5}, Lcom/amap/api/col/3sl/ej;->a(Lcom/amap/api/col/3sl/eg$a;)V

    .line 992
    new-instance v4, Lcom/amap/api/col/3sl/m$b;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3sl/m$b;-><init>(Lcom/amap/api/col/3sl/m;)V

    iput-object v4, p0, Lcom/amap/api/col/3sl/m;->aE:Lcom/amap/api/col/3sl/m$b;

    .line 994
    invoke-interface {p1, v1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setRenderMode(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/high16 v4, 0x41700000    # 15.0f

    .line 995
    invoke-virtual {p1, v4}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 997
    invoke-virtual {p1, p0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setMapListener(Lcom/autonavi/base/amap/mapcore/interfaces/IAMapListener;)V

    .line 999
    new-instance p1, Lcom/amap/api/col/3sl/ae;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3sl/ae;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->y:Lcom/autonavi/base/amap/api/mapcore/IProjectionDelegate;

    .line 1001
    new-instance p1, Lcom/amap/api/col/3sl/q;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3sl/q;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->t:Lcom/amap/api/col/3sl/q;

    .line 1003
    new-instance p1, Lcom/amap/api/col/3sl/aw;

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {p1, v4}, Lcom/amap/api/col/3sl/aw;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->w:Lcom/amap/api/col/3sl/aw;

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 1006
    invoke-virtual {p1, v4}, Lcom/amap/api/col/3sl/aw;->a(Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->w:Lcom/amap/api/col/3sl/aw;

    .line 1010
    new-instance v4, Lcom/amap/api/col/3sl/co;

    invoke-direct {v4, v2, p2}, Lcom/amap/api/col/3sl/co;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Landroid/content/Context;)V

    invoke-virtual {p1, v4}, Lcom/amap/api/col/3sl/aw;->b(Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;)V

    .line 1015
    new-instance p1, Lcom/amap/api/col/3sl/u;

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {p1, p2, p0}, Lcom/amap/api/col/3sl/u;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->aa:Ljava/lang/Thread;

    .line 1017
    new-instance p1, Lcom/amap/api/col/3sl/ax;

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/amap/api/col/3sl/ax;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->L:Lcom/amap/api/maps/LocationSource;

    .line 1020
    new-instance p1, Lcom/amap/api/col/3sl/ct;

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {p1, p2, p0}, Lcom/amap/api/col/3sl/ct;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->ak:Lcom/amap/api/col/3sl/ct;

    .line 1022
    new-instance p1, Lcom/amap/api/col/3sl/cv;

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/amap/api/col/3sl/cv;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->al:Lcom/amap/api/col/3sl/cv;

    .line 1023
    invoke-virtual {p1, p0}, Lcom/amap/api/col/3sl/cv;->a(Lcom/amap/api/col/3sl/cv$a;)V

    .line 1025
    invoke-direct {p0, p3}, Lcom/amap/api/col/3sl/m;->a(Z)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_1

    .line 1028
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isAbroadEnable()Z

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 1030
    :goto_0
    new-instance p2, Lcom/amap/api/col/3sl/l;

    iget-object p3, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {p2, p0, p3, p1}, Lcom/amap/api/col/3sl/l;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;Z)V

    iput-object p2, p0, Lcom/amap/api/col/3sl/m;->aH:Lcom/amap/api/col/3sl/l;

    .line 1031
    invoke-virtual {p2, p0}, Lcom/amap/api/col/3sl/l;->a(Lcom/amap/api/col/3sl/l$a;)V

    .line 1033
    iget-object p1, v0, Lcom/amap/api/col/3sl/ir;->a:Lcom/amap/api/col/3sl/iq$c;

    sget-object p2, Lcom/amap/api/col/3sl/iq$c;->a:Lcom/amap/api/col/3sl/iq$c;

    if-eq p1, p2, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1034
    invoke-virtual {p1, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapEnable(Z)V

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 1037
    invoke-virtual {p1, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getEngineIDWithType(I)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/m;->F:I

    return-void
.end method

.method private a(ILandroid/graphics/Rect;II)I
    .locals 10

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    .line 3573
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getEngineIDWithType(I)I

    move-result p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3574
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->isEngineCreated(I)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 3578
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 3580
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 3581
    invoke-static {}, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->getInstance()Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->setDensity(F)V

    .line 3583
    new-instance v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;

    invoke-direct {v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;-><init>()V

    .line 3584
    iput p1, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->engineId:I

    .line 3585
    iget v4, p2, Landroid/graphics/Rect;->left:I

    iput v4, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->x:I

    .line 3586
    iget v4, p2, Landroid/graphics/Rect;->top:I

    iput v4, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->y:I

    .line 3587
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v4

    iput v4, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->width:I

    .line 3588
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    iput p2, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->height:I

    .line 3589
    iput p3, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->screenWidth:I

    .line 3590
    iput p4, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->screenHeight:I

    .line 3592
    iput v2, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->screenScale:F

    iget p2, p0, Lcom/amap/api/col/3sl/m;->as:F

    mul-float p2, p2, v2

    .line 3593
    iput p2, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->textScale:F

    iget p2, p0, Lcom/amap/api/col/3sl/m;->ar:F

    .line 3594
    iput p2, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->mapZoomScale:F

    const/4 p2, 0x3

    .line 3597
    iput p2, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->taskThreadCount:I

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3599
    invoke-virtual {p2, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->createAMapEngineWithFrame(Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3603
    invoke-virtual {p2, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getMapState(I)Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object p2

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3604
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapZoomer(F)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3605
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSC()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/autonavi/base/ae/gmap/GLMapState;->setCameraDegree(F)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3606
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSR()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapAngle(F)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3607
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v2

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v4

    invoke-virtual {p2, v2, v3, v4, v5}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapGeoCenter(DD)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3608
    invoke-virtual {v2, p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setMapState(ILcom/autonavi/base/ae/gmap/GLMapState;)V

    .line 3610
    invoke-virtual {p2, p3, p4, v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->calMapZoomScalefactor(III)F

    move-result p2

    iput p2, p0, Lcom/amap/api/col/3sl/m;->ar:F

    .line 3613
    new-instance p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;

    invoke-direct {p2, p1, p0}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;-><init>(ILcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iget-object p3, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3614
    invoke-virtual {p3, p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setOvelayBundle(ILcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;)V

    goto :goto_0

    .line 3617
    :cond_0
    iget v4, p2, Landroid/graphics/Rect;->left:I

    iget v5, p2, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v6

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v7

    move-object v2, p0

    move v3, p1

    move v8, p3

    move v9, p4

    invoke-direct/range {v2 .. v9}, Lcom/amap/api/col/3sl/m;->a(IIIIIII)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 3620
    invoke-virtual {p2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return p1
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/m;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 212
    iget-object p0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method private a(DD)V
    .locals 8

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    .line 2338
    new-instance v7, Lcom/amap/api/col/3sl/m$10;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/amap/api/col/3sl/m$10;-><init>(Lcom/amap/api/col/3sl/m;DD)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private a(I)V
    .locals 2

    iget v0, p0, Lcom/amap/api/col/3sl/m;->ai:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    int-to-float v0, v0

    .line 2616
    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    .line 2617
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 2618
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->isInMapAction(I)Z

    move-result v0

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->au:Z

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 2620
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->isInMapAnimation(I)Z

    move-result p1

    const/16 v0, 0xf

    const/high16 v1, 0x41f00000    # 30.0f

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    .line 2621
    invoke-virtual {p1, v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    .line 2623
    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->resetTickCount(I)V

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 2626
    invoke-interface {p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->isGLTFAnimated()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    .line 2627
    invoke-virtual {p1, v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    .line 2629
    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->resetTickCount(I)V

    goto :goto_1

    :cond_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/high16 v0, 0x41700000    # 15.0f

    .line 2633
    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    goto :goto_1

    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/high16 v0, 0x42200000    # 40.0f

    .line 2619
    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    :goto_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2637
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isWorldMapEnable()Z

    move-result p1

    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isLoadWorldGridMap()Z

    move-result v0

    if-eq p1, v0, :cond_5

    .line 2638
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->b()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2639
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isLoadWorldGridMap()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setWorldMapEnable(Z)V

    :cond_5
    return-void
.end method

.method private a(IIIIIII)V
    .locals 8

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    .line 3650
    invoke-virtual/range {v0 .. v7}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setServiceViewRect(IIIIIII)V

    :cond_0
    return-void
.end method

.method private declared-synchronized a(IIIZ[Lcom/autonavi/base/ae/gmap/style/StyleItem;)V
    .locals 8

    monitor-enter p0

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->a:Z

    if-eqz v0, :cond_0

    .line 3085
    invoke-direct {p0, p3}, Lcom/amap/api/col/3sl/m;->e(I)V

    .line 3088
    new-instance v0, Lcom/amap/api/col/3sl/m$14;

    move-object v1, v0

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/amap/api/col/3sl/m$14;-><init>(Lcom/amap/api/col/3sl/m;IIIZ[Lcom/autonavi/base/ae/gmap/style/StyleItem;)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    :cond_0
    :try_start_1
    iget-object p4, p0, Lcom/amap/api/col/3sl/m;->aL:Lcom/amap/api/col/3sl/m$a;

    .line 3102
    iput p1, p4, Lcom/amap/api/col/3sl/m$a;->f:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aL:Lcom/amap/api/col/3sl/m$a;

    .line 3103
    iput p2, p1, Lcom/amap/api/col/3sl/m$a;->d:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aL:Lcom/amap/api/col/3sl/m$a;

    .line 3104
    iput p3, p1, Lcom/amap/api/col/3sl/m$a;->e:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aL:Lcom/amap/api/col/3sl/m$a;

    const/4 p2, 0x1

    .line 3105
    iput-boolean p2, p1, Lcom/amap/api/col/3sl/m$a;->b:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3107
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private a(IILcom/autonavi/base/amap/mapcore/FPoint;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1681
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 1686
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getMapState(I)Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1688
    invoke-virtual {v0, p1, p2, p3}, Lcom/autonavi/base/ae/gmap/GLMapState;->p20ToScreenPoint(IILcom/autonavi/base/amap/mapcore/FPoint;)V

    :cond_1
    return-void
.end method

.method private a(Landroid/view/MotionEvent;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->M:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_1

    .line 1341
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 1342
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/high16 v1, 0x42700000    # 60.0f

    sub-float/2addr p1, v1

    float-to-int p1, p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    .line 1343
    invoke-virtual {v1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1345
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v1

    .line 1346
    invoke-virtual {p0, v0, p1, v1}, Lcom/amap/api/col/3sl/m;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 1347
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v4, v1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 1348
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    .line 1349
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setPosition(Lcom/amap/api/maps/model/LatLng;)V

    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 1351
    const-class v0, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1352
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1353
    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x0

    .line 1354
    :goto_0
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 1355
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    invoke-interface {v1, v2}, Lcom/amap/api/maps/AMap$OnMarkerDragListener;->onMarkerDrag(Lcom/amap/api/maps/model/Marker;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1357
    :cond_0
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_1
    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/m;Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 0

    .line 212
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/maps/model/CameraPosition;)V

    return-void
.end method

.method private a(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->I:Z

    .line 3785
    iput-boolean v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->isUseAnchor:Z

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->I:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3787
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result v0

    iput v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->anchorX:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3788
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorY()I

    move-result v0

    iput v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->anchorY:I

    .line 3790
    :cond_0
    iget v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->width:I

    if-nez v0, :cond_1

    .line 3791
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapWidth()I

    move-result v0

    iput v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->width:I

    .line 3793
    :cond_1
    iget v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->height:I

    if-nez v0, :cond_2

    .line 3794
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapHeight()I

    move-result v0

    iput v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->height:I

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3796
    iput-object v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->mapConfig:Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;

    return-void
.end method

.method private a(Lcom/autonavi/base/ae/gmap/GLMapState;IILcom/autonavi/amap/mapcore/DPoint;)V
    .locals 2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 1623
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 1624
    invoke-virtual {p1, p2, p3, v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->screenToP20Point(IILandroid/graphics/Point;)V

    .line 1625
    iget p1, v0, Landroid/graphics/Point;->x:I

    int-to-long p1, p1

    iget p3, v0, Landroid/graphics/Point;->y:I

    int-to-long v0, p3

    const/16 p3, 0x14

    invoke-static {p1, p2, v0, v1, p3}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->pixelsToLatLong(JJI)Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 1626
    iget-wide p2, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    iput-wide p2, p4, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    .line 1627
    iget-wide p2, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iput-wide p2, p4, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    .line 1630
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    :cond_0
    return-void
.end method

.method private a(Z)V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    if-eqz v0, :cond_4

    .line 1049
    invoke-virtual {v0}, Lcom/autonavi/extra/b;->j()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1050
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    .line 1053
    move-object v3, v0

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v1, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAbroadEnable(Z)V

    :cond_1
    if-eqz p1, :cond_2

    .line 1057
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1059
    invoke-static {v2}, Lcom/amap/api/maps/MapsInitializer;->setSupportRecycleView(Z)V

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    .line 1064
    invoke-virtual {p1}, Lcom/autonavi/extra/b;->j()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1065
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 1066
    move-object v1, p1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/amap/api/col/3sl/ej;->a(Z)V

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    .line 1070
    invoke-virtual {v0}, Lcom/autonavi/extra/b;->j()Ljava/lang/Object;

    move-result-object v0

    if-eqz p1, :cond_4

    .line 1071
    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_4

    .line 1072
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/m;->af:I

    :cond_4
    return-void
.end method

.method private a(Z[BZ)V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6542
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomStyleEnable(Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6545
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isHideLogoEnable()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    xor-int/lit8 v3, p1, 0x1

    .line 6546
    invoke-virtual {v0, v3}, Lcom/amap/api/col/3sl/ah;->setLogoEnable(Z)V

    :cond_0
    if-eqz p1, :cond_9

    iget p1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 6550
    invoke-virtual {p0, p1, v2}, Lcom/amap/api/col/3sl/m;->c(IZ)V

    .line 6551
    new-instance p1, Lcom/amap/api/col/3sl/da;

    invoke-direct {p1}, Lcom/amap/api/col/3sl/da;-><init>()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->Z:Lcom/amap/api/maps/model/MyTrafficStyle;

    if-eqz v0, :cond_1

    .line 6555
    invoke-virtual {v0}, Lcom/amap/api/maps/model/MyTrafficStyle;->getTrafficRoadBackgroundColor()I

    move-result v0

    const/4 v3, -0x1

    if-eq v0, v3, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->Z:Lcom/amap/api/maps/model/MyTrafficStyle;

    .line 6556
    invoke-virtual {v0}, Lcom/amap/api/maps/model/MyTrafficStyle;->getTrafficRoadBackgroundColor()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/da;->a(I)V

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6562
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomTextureResourcePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const/4 v1, 0x1

    :cond_2
    const/4 v0, 0x0

    if-eqz p2, :cond_3

    .line 6570
    invoke-virtual {p1, p2, v1}, Lcom/amap/api/col/3sl/da;->a([BZ)Lcom/amap/api/col/3sl/db;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 6572
    invoke-virtual {p2}, Lcom/amap/api/col/3sl/db;->c()[Lcom/autonavi/base/ae/gmap/style/StyleItem;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6575
    invoke-virtual {v3, v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setUseProFunction(Z)V

    goto :goto_0

    :cond_3
    move-object p2, v0

    :cond_4
    :goto_0
    if-nez v0, :cond_5

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6581
    invoke-virtual {p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStylePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Lcom/amap/api/col/3sl/da;->a(Ljava/lang/String;Z)Lcom/amap/api/col/3sl/db;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 6583
    invoke-virtual {p2}, Lcom/amap/api/col/3sl/db;->c()[Lcom/autonavi/base/ae/gmap/style/StyleItem;

    move-result-object v0

    .line 6587
    :cond_5
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/da;->a()I

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6588
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/da;->a()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomBackgroundColor(I)V

    :cond_6
    if-eqz p2, :cond_7

    .line 6592
    invoke-virtual {p2}, Lcom/amap/api/col/3sl/db;->d()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->al:Lcom/amap/api/col/3sl/cv;

    if-eqz p1, :cond_8

    .line 6595
    invoke-virtual {p2}, Lcom/amap/api/col/3sl/db;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iget-object p3, p0, Lcom/amap/api/col/3sl/m;->al:Lcom/amap/api/col/3sl/cv;

    .line 6596
    invoke-virtual {p3, p1}, Lcom/amap/api/col/3sl/cv;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->al:Lcom/amap/api/col/3sl/cv;

    .line 6597
    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/cv;->a(Lcom/amap/api/col/3sl/db;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->al:Lcom/amap/api/col/3sl/cv;

    .line 6598
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/cv;->b()V

    return-void

    .line 6602
    :cond_7
    invoke-direct {p0, v0, p3}, Lcom/amap/api/col/3sl/m;->a([Lcom/autonavi/base/ae/gmap/style/StyleItem;Z)V

    :cond_8
    return-void

    :cond_9
    iget p1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 6605
    invoke-virtual {p0, p1, v1}, Lcom/amap/api/col/3sl/m;->c(IZ)V

    iget p1, p0, Lcom/amap/api/col/3sl/m;->F:I

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6606
    invoke-virtual {p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapStyleMode()I

    move-result p2

    iget-object p3, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapStyleTime()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/amap/api/col/3sl/m;->a(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 6609
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method private a([Lcom/autonavi/base/ae/gmap/style/StyleItem;Z)V
    .locals 6

    if-nez p2, :cond_1

    if-eqz p1, :cond_0

    .line 6626
    array-length p2, p1

    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    const/4 p2, 0x0

    .line 6631
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/dv;->a(Landroid/content/Context;Z)V

    return-void

    :cond_1
    :goto_0
    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v0, p0

    move-object v5, p1

    .line 6628
    invoke-direct/range {v0 .. v5}, Lcom/amap/api/col/3sl/m;->a(IIIZ[Lcom/autonavi/base/ae/gmap/style/StyleItem;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    const/4 p2, 0x1

    .line 6629
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/dv;->a(Landroid/content/Context;Z)V

    return-void
.end method

.method private a(II)Z
    .locals 3

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1179
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->c()F

    move-result v0

    float-to-int v0, v0

    int-to-float v0, v0

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1180
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMaxZoomLevel()F

    move-result v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_2

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->I:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    .line 1192
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ah;->isZoomInByScreenCenter()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->k:Landroid/graphics/Point;

    .line 1193
    iput p1, v0, Landroid/graphics/Point;->x:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->k:Landroid/graphics/Point;

    .line 1194
    iput p2, p1, Landroid/graphics/Point;->y:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->k:Landroid/graphics/Point;

    .line 1195
    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/am;->a(FLandroid/graphics/Point;)Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 1198
    invoke-static {v1, p1}, Lcom/amap/api/col/3sl/am;->a(FLandroid/graphics/Point;)Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    .line 1203
    :goto_0
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->animateCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    const-string p2, "AMapDelegateImp"

    const-string v0, "onDoubleTap"

    .line 1205
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1206
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 1209
    :goto_1
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method private static a(Lcom/amap/api/maps/model/LatLngBounds;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 5534
    iget-object v0, p0, Lcom/amap/api/maps/model/LatLngBounds;->northeast:Lcom/amap/api/maps/model/LatLng;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lcom/amap/api/maps/model/LatLngBounds;->southwest:Lcom/amap/api/maps/model/LatLng;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private a(ZZ)Z
    .locals 1

    const/4 v0, 0x1

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/m;->bc:Z

    if-eqz p1, :cond_0

    const-string p1, "setCustomMapStyle \u548c setWorldVectorMapStyle \u4e0d\u80fd\u540c\u65f6\u4f7f\u7528\uff0csetCustomMapStyle\u5c06\u4e0d\u4f1a\u751f\u6548"

    .line 7327
    invoke-static {p1}, Lcom/amap/api/col/3sl/de;->a(Ljava/lang/String;)V

    return v0

    :cond_0
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->bb:Z

    :cond_1
    if-eqz p2, :cond_3

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/m;->bb:Z

    if-eqz p1, :cond_2

    const-string p1, "setCustomMapStyle \u548c setWorldVectorMapStyle \u4e0d\u80fd\u540c\u65f6\u4f7f\u7528\uff0csetWorldVectorMapStyle\u5c06\u4e0d\u4f1a\u751f\u6548"

    .line 7335
    invoke-static {p1}, Lcom/amap/api/col/3sl/de;->a(Ljava/lang/String;)V

    return v0

    :cond_2
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->bc:Z

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/r;
    .locals 0

    .line 212
    iget-object p0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    return-object p0
.end method

.method private b(I)V
    .locals 1

    .line 2821
    new-instance v0, Lcom/amap/api/col/3sl/m$13;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3sl/m$13;-><init>(Lcom/amap/api/col/3sl/m;I)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method private b(Landroid/view/MotionEvent;)V
    .locals 6

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->N:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1377
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 1378
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/high16 v1, 0x42700000    # 60.0f

    sub-float/2addr p1, v1

    float-to-int p1, p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    .line 1379
    invoke-virtual {v1}, Lcom/amap/api/maps/model/GLTFOverlay;->getLatlng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1381
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v1

    .line 1382
    invoke-virtual {p0, v0, p1, v1}, Lcom/amap/api/col/3sl/m;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 1383
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v4, v1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 1384
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    .line 1385
    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GLTFOverlay;->setLatLng(Lcom/amap/api/maps/model/LatLng;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private b(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 674
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "en"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 675
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->c(Lcom/amap/api/maps/model/CameraPosition;)Z

    move-result p1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->W:Z

    if-eq p1, v0, :cond_0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->W:Z

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 678
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/m;->b(IZ)V

    :cond_0
    return-void

    :cond_1
    iget-boolean p1, p0, Lcom/amap/api/col/3sl/m;->W:Z

    if-nez p1, :cond_2

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->W:Z

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 683
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/m;->b(IZ)V

    :cond_2
    return-void
.end method

.method private b(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->at:Z

    return-void
.end method

.method private c()F
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 1165
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ej;
    .locals 0

    .line 212
    iget-object p0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    return-object p0
.end method

.method private c(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->au:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->au:Z

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_1

    .line 2911
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->renderPause()V

    .line 2914
    :cond_1
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->f(I)V

    return-void
.end method

.method private c(Landroid/view/MotionEvent;)V
    .locals 1

    .line 2324
    new-instance v0, Lcom/amap/api/col/3sl/m$9;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3sl/m$9;-><init>(Lcom/amap/api/col/3sl/m;Landroid/view/MotionEvent;)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method private c(Lcom/amap/api/maps/model/CameraPosition;)Z
    .locals 3

    .line 690
    iget v0, p1, Lcom/amap/api/maps/model/CameraPosition;->zoom:F

    const/high16 v1, 0x40c00000    # 6.0f

    const/4 v2, 0x0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    return v2

    .line 695
    :cond_0
    iget-boolean p1, p1, Lcom/amap/api/maps/model/CameraPosition;->isAbroad:Z

    const/4 v0, 0x1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_2

    .line 699
    :try_start_0
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getGeoRectangle()Lcom/autonavi/base/amap/mapcore/Rectangle;

    move-result-object p1

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/Rectangle;->getClipRect()[Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3sl/dr;->a([Lcom/autonavi/amap/mapcore/IPoint;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/lit8 v2, p1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 701
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 702
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    :cond_2
    :goto_0
    return v2
.end method

.method private d()V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->ao:Lcom/amap/api/col/3sl/aa;

    .line 1271
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/aa;->a()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ap:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->au:Z

    .line 1277
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->stopAnimation()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private d(I)V
    .locals 0

    .line 2922
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->f(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz p1, :cond_0

    .line 2925
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->renderResume()V

    :cond_0
    return-void
.end method

.method private d(Landroid/view/MotionEvent;)Z
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 2353
    const-class v2, Lcom/amap/api/maps/AMap$OnPolylineClickListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 2354
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 2356
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v2

    .line 2357
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v3, p1, v2}, Lcom/amap/api/col/3sl/m;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2358
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v2, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v5, v2, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v3, v4, v5, v6}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 2359
    invoke-virtual {v2}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v3, 0x2

    .line 2362
    invoke-interface {v2, p1, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getHitOverlay(Lcom/amap/api/maps/model/LatLng;I)Lcom/amap/api/maps/model/Polyline;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2364
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2365
    :try_start_1
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/AMap$OnPolylineClickListener;

    .line 2366
    invoke-interface {v3, p1}, Lcom/amap/api/maps/AMap$OnPolylineClickListener;->onPolylineClick(Lcom/amap/api/maps/model/Polyline;)V

    goto :goto_0

    .line 2368
    :cond_0
    monitor-exit v1

    return v0

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_1
    return v0
.end method

.method static synthetic d(Lcom/amap/api/col/3sl/m;)Z
    .locals 0

    .line 212
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/m;->V:Z

    return p0
.end method

.method private e()V
    .locals 6

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ap:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->au:Z

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m;->R:Z

    if-eqz v1, :cond_0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->R:Z

    :cond_0
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m;->Q:Z

    if-eqz v1, :cond_1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->Q:Z

    :cond_1
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m;->S:Z

    if-eqz v1, :cond_2

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->S:Z

    :cond_2
    const/4 v1, 0x0

    :try_start_0
    iget-boolean v2, p0, Lcom/amap/api/col/3sl/m;->M:Z

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 1301
    const-class v3, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 1303
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_4

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    if-eqz v3, :cond_4

    .line 1306
    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x0

    .line 1307
    :goto_0
    :try_start_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 1309
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    iget-object v5, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    invoke-interface {v4, v5}, Lcom/amap/api/maps/AMap$OnMarkerDragListener;->onMarkerDragEnd(Lcom/amap/api/maps/model/Marker;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1312
    :cond_3
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    iput-object v1, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v3

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v3

    :cond_4
    :goto_1
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->M:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    const-string v3, "AMapDelegateImp"

    const-string v4, "OnMarkerDragListener.onMarkerDragEnd"

    .line 1318
    invoke-static {v2, v3, v4}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1319
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_5
    :goto_2
    iget-boolean v2, p0, Lcom/amap/api/col/3sl/m;->N:Z

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    if-eqz v2, :cond_6

    iput-object v1, p0, Lcom/amap/api/col/3sl/m;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    :cond_6
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->N:Z

    :cond_7
    return-void
.end method

.method private e(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    .line 3118
    invoke-interface {v0}, Lcom/amap/api/col/3sl/ej;->b()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 3119
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Lcom/amap/api/col/3sl/ej;->g(Ljava/lang/Boolean;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 3120
    invoke-interface {p1}, Lcom/amap/api/col/3sl/ej;->c()V

    return-void

    .line 3124
    :cond_0
    invoke-interface {v0}, Lcom/amap/api/col/3sl/ej;->b()Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 3125
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Lcom/amap/api/col/3sl/ej;->g(Ljava/lang/Boolean;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 3126
    invoke-interface {p1}, Lcom/amap/api/col/3sl/ej;->c()V

    :cond_1
    return-void
.end method

.method private e(Landroid/view/MotionEvent;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2382
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    .line 2383
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v1, p1, v0}, Lcom/amap/api/col/3sl/m;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2384
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v3, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 2385
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v1, 0x1

    .line 2390
    invoke-interface {v0, p1, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getHitBaseOverlay(Lcom/amap/api/maps/model/LatLng;I)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    .line 2391
    instance-of v0, p1, Lcom/amap/api/maps/model/Marker;

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    move-object v0, p1

    check-cast v0, Lcom/amap/api/maps/model/Marker;

    .line 2392
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v3, "MARKER"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 2401
    :try_start_0
    check-cast p1, Lcom/amap/api/maps/model/Marker;

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 2402
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->set2Top(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 2404
    const-class v3, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 2405
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_4

    .line 2406
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2407
    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v1, :cond_1

    .line 2409
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    invoke-interface {v3, p1}, Lcom/amap/api/maps/AMap$OnMarkerClickListener;->onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 2411
    monitor-exit v0

    return v1

    :cond_0
    move v1, v3

    goto :goto_1

    .line 2415
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    .line 2416
    invoke-interface {v5, p1}, Lcom/amap/api/maps/AMap$OnMarkerClickListener;->onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z

    move-result v5

    or-int/2addr v4, v5

    goto :goto_0

    :cond_2
    if-eqz v4, :cond_3

    .line 2419
    monitor-exit v0

    return v1

    :cond_3
    move v1, v4

    .line 2423
    :goto_1
    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1

    :cond_4
    :goto_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 2429
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->showInfoWindow(Ljava/lang/String;)V

    .line 2430
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->isViewMode()Z

    move-result v0

    if-nez v0, :cond_5

    .line 2431
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    if-eqz p1, :cond_5

    .line 2433
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v0

    .line 2434
    iget-wide v4, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v6, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    move-object v3, p0

    move-object v8, v0

    invoke-virtual/range {v3 .. v8}, Lcom/amap/api/col/3sl/m;->latlon2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 2435
    invoke-static {v0}, Lcom/amap/api/col/3sl/am;->a(Landroid/graphics/Point;)Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->moveCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_5
    return v1

    :catchall_1
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "onMarkerTap"

    .line 2440
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2441
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_6
    return v2
.end method

.method static synthetic e(Lcom/amap/api/col/3sl/m;)Z
    .locals 0

    .line 212
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/m;->av:Z

    return p0
.end method

.method private f()V
    .locals 5

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 1838
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNewMapState(I)Lcom/autonavi/amap/api/mapcore/IGLMapState;

    move-result-object v0

    check-cast v0, Lcom/autonavi/base/ae/gmap/GLMapState;

    if-eqz v0, :cond_0

    .line 1840
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v1

    .line 1841
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->recalculate()V

    .line 1842
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapGeoCenter(Lcom/autonavi/amap/mapcore/IPoint;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1843
    iget v3, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-double v3, v3

    invoke-virtual {v2, v3, v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSX(D)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1844
    iget v3, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-double v3, v3

    invoke-virtual {v2, v3, v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSY(D)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1845
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapZoomer()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSZ(F)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1846
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getCameraDegree()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSC(F)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1847
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapAngle()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSR(F)V

    .line 1848
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V

    .line 1850
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    :cond_0
    return-void
.end method

.method private f(I)V
    .locals 1

    .line 3137
    new-instance v0, Lcom/amap/api/col/3sl/m$15;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3sl/m$15;-><init>(Lcom/amap/api/col/3sl/m;I)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method private f(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 2454
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    .line 2455
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v1, p1, v0}, Lcom/amap/api/col/3sl/m;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2456
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v3, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 2457
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v1, 0x3

    .line 2459
    invoke-interface {v0, p1, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getHitBaseOverlay(Lcom/amap/api/maps/model/LatLng;I)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    .line 2461
    instance-of v0, p1, Lcom/amap/api/maps/model/GLTFOverlay;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2465
    :cond_0
    check-cast p1, Lcom/amap/api/maps/model/GLTFOverlay;

    .line 2467
    invoke-virtual {p1}, Lcom/amap/api/maps/model/GLTFOverlay;->isClickable()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 2472
    invoke-virtual {p1}, Lcom/amap/api/maps/model/GLTFOverlay;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->set2Top(Ljava/lang/String;)V

    .line 2474
    invoke-virtual {p1}, Lcom/amap/api/maps/model/GLTFOverlay;->tapClick()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v2, "onGLTFTap"

    .line 2477
    invoke-static {p1, v0, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2478
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return v1
.end method

.method static synthetic f(Lcom/amap/api/col/3sl/m;)Z
    .locals 1

    const/4 v0, 0x0

    .line 212
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->av:Z

    return v0
.end method

.method static synthetic g(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;
    .locals 0

    .line 212
    iget-object p0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    return-object p0
.end method

.method private g()Lcom/amap/api/maps/model/LatLng;
    .locals 8

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 2020
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v0

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v2

    const/16 v4, 0x14

    invoke-static {v0, v1, v2, v3, v4}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->pixelsToLatLong(DDI)Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    .line 2021
    new-instance v7, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v4, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    const/4 v6, 0x0

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/amap/api/maps/model/LatLng;-><init>(DDZ)V

    .line 2023
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    return-object v7

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private g(I)Z
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    const/4 v1, 0x7

    .line 3662
    invoke-virtual {v0, p1, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getSrvViewStateBoolValue(II)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private g(Landroid/view/MotionEvent;)Z
    .locals 6

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aG:Lcom/amap/api/maps/AMap$OnMultiPointClickListener;

    if-eqz v0, :cond_1

    .line 2491
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v2, :cond_1

    .line 2493
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v2, p1, v0}, Lcom/amap/api/col/3sl/m;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2494
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v4, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 2495
    invoke-interface {v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getMultiPointItem(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MultiPointItem;

    move-result-object p1

    if-nez p1, :cond_0

    return v1

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->aG:Lcom/amap/api/maps/AMap$OnMultiPointClickListener;

    .line 2499
    invoke-interface {v1, p1}, Lcom/amap/api/maps/AMap$OnMultiPointClickListener;->onPointClick(Lcom/amap/api/maps/model/MultiPointItem;)Z

    move-result p1

    .line 2500
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    return p1

    :cond_1
    return v1
.end method

.method private declared-synchronized h()V
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aj:Ljava/util/List;

    .line 2074
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->aj:Ljava/util/List;

    .line 2075
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->aj:Ljava/util/List;

    .line 2077
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/col/3sl/ad;

    invoke-virtual {v3}, Lcom/amap/api/col/3sl/ad;->a()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/maps/model/BitmapDescriptor;->recycle()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->aj:Ljava/util/List;

    .line 2079
    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2080
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit p0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method private h(I)V
    .locals 5

    iput p1, p0, Lcom/amap/api/col/3sl/m;->Y:I

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_0

    :goto_0
    const/4 p1, 0x0

    :goto_1
    const/4 v2, 0x0

    goto :goto_2

    :cond_0
    const/4 v2, 0x2

    if-ne p1, v2, :cond_1

    const/4 p1, 0x0

    const/4 v2, 0x1

    goto :goto_2

    :cond_1
    const/4 v3, 0x3

    if-ne p1, v3, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x4

    if-ne p1, v4, :cond_3

    const/4 p1, 0x0

    goto :goto_2

    :cond_3
    const/4 v4, 0x6

    if-ne p1, v4, :cond_4

    const/4 p1, 0x1

    goto :goto_2

    :cond_4
    const/4 v2, 0x5

    if-ne p1, v2, :cond_5

    const/4 p1, 0x0

    const/4 v2, 0x3

    goto :goto_2

    :cond_5
    :try_start_0
    iput v0, p0, Lcom/amap/api/col/3sl/m;->Y:I

    goto :goto_0

    :goto_2
    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 4413
    invoke-virtual {v3, v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapStyleMode(I)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 4414
    invoke-virtual {v3, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapStyleTime(I)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 4415
    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result v3

    if-eqz v3, :cond_7

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->aH:Lcom/amap/api/col/3sl/l;

    if-eqz v3, :cond_6

    .line 4416
    invoke-virtual {v3}, Lcom/amap/api/col/3sl/l;->d()Z

    move-result v3

    if-eqz v3, :cond_6

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aH:Lcom/amap/api/col/3sl/l;

    .line 4417
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/l;->e()V

    goto :goto_3

    :cond_6
    iget v3, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4419
    invoke-virtual {p0, v3, v2, p1}, Lcom/amap/api/col/3sl/m;->a(III)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 4420
    invoke-virtual {p1, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomStyleEnable(Z)V

    :goto_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    .line 4422
    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/ah;->setLogoEnable(Z)V

    goto :goto_4

    :cond_7
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 4424
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "en"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "zh_cn"

    .line 4425
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->setMapLanguage(Ljava/lang/String;)V

    :cond_8
    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4427
    invoke-virtual {p0, v0, v2, p1}, Lcom/amap/api/col/3sl/m;->a(III)V

    .line 4429
    :goto_4
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "setMaptype"

    .line 4431
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 4432
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 4433
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method private h(Landroid/view/MotionEvent;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 2518
    const-class v2, Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->w:Lcom/amap/api/col/3sl/aw;

    .line 2520
    invoke-virtual {v2, p1}, Lcom/amap/api/col/3sl/aw;->a(Landroid/view/MotionEvent;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2521
    instance-of v2, p1, Lcom/amap/api/maps/model/Marker;

    if-eqz v2, :cond_1

    .line 2522
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x0

    .line 2523
    :goto_0
    :try_start_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 2524
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;

    move-object v4, p1

    check-cast v4, Lcom/amap/api/maps/model/Marker;

    invoke-interface {v3, v4}, Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;->onInfoWindowClick(Lcom/amap/api/maps/model/Marker;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2526
    :cond_0
    monitor-exit v1

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_1
    :cond_1
    return v0
.end method

.method static synthetic h(Lcom/amap/api/col/3sl/m;)Z
    .locals 0

    .line 212
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/m;->T:Z

    return p0
.end method

.method private i()V
    .locals 8

    iget v0, p0, Lcom/amap/api/col/3sl/m;->U:I

    if-lez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 2645
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->canStopMapRender(I)Z

    move-result v0

    if-nez v0, :cond_1

    iget v1, p0, Lcom/amap/api/col/3sl/m;->U:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/amap/api/col/3sl/m;->U:I

    if-gtz v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 2654
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->renderAMap()V

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x0

    iput v1, p0, Lcom/amap/api/col/3sl/m;->U:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v3, p0, Lcom/amap/api/col/3sl/m;->F:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 2649
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapWidth()I

    move-result v6

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapHeight()I

    move-result v7

    invoke-virtual/range {v2 .. v7}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getScreenShot(IIIII)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    const/16 v3, 0xf

    .line 2650
    invoke-virtual {v2, v3, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 2651
    iput v0, v1, Landroid/os/Message;->arg1:I

    .line 2652
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic i(Lcom/amap/api/col/3sl/m;)Z
    .locals 1

    const/4 v0, 0x0

    .line 212
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->T:Z

    return v0
.end method

.method static synthetic j(Lcom/amap/api/col/3sl/m;)I
    .locals 0

    .line 212
    iget p0, p0, Lcom/amap/api/col/3sl/m;->F:I

    return p0
.end method

.method private j()V
    .locals 9

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2660
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 2664
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getMapState(I)Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2668
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getViewMatrix()[F

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->getViewMatrix([F)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2669
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getProjectionMatrix()[F

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->getProjectionMatrix([F)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2670
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->updateFinalMatrix()V

    .line 2673
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapGeoCenter()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2674
    iget-wide v3, v1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-virtual {v2, v3, v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSX(D)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2675
    iget-wide v3, v1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    invoke-virtual {v2, v3, v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSY(D)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2676
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapZoomer()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSZ(F)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2677
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getCameraDegree()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSC(F)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2678
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapAngle()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSR(F)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2681
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getSkyHeight()F

    move-result v0

    invoke-virtual {v2, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSkyHeight(F)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2683
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isMapStateChange()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 2685
    iget-wide v2, v1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    iget-wide v0, v1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    const/16 v4, 0x14

    invoke-static {v2, v3, v0, v1, v4}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->pixelsToLatLong(DDI)Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    .line 2686
    new-instance v1, Lcom/amap/api/maps/model/CameraPosition;

    new-instance v8, Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v5, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    const/4 v7, 0x0

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/amap/api/maps/model/LatLng;-><init>(DDZ)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2687
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSC()F

    move-result v3

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2688
    invoke-virtual {v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSR()F

    move-result v4

    invoke-direct {v1, v8, v2, v3, v4}, Lcom/amap/api/maps/model/CameraPosition;-><init>(Lcom/amap/api/maps/model/LatLng;FFF)V

    .line 2691
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    .line 2693
    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v2, 0xa

    .line 2694
    iput v2, v0, Landroid/os/Message;->what:I

    .line 2695
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    .line 2696
    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->av:Z

    .line 2699
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->redrawInfoWindow()V

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    .line 2705
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ah;->isZoomControlsEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isNeedUpdateZoomControllerState()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 2706
    const-class v2, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2707
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 2708
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v2, 0x0

    .line 2709
    :goto_0
    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 2710
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v4

    invoke-interface {v3, v4}, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;->invalidateZoomController(F)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2712
    :cond_1
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v1

    :cond_2
    :goto_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2716
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getChangeGridRatio()D

    move-result-wide v2

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, v2, v4

    if-eqz v0, :cond_3

    .line 2717
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->b()V

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    .line 2723
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ah;->isCompassEnabled()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isTiltChanged()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2724
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isBearingChanged()Z

    move-result v0

    if-eqz v0, :cond_6

    :cond_4
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 2727
    const-class v2, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 2728
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_6

    .line 2729
    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const/4 v2, 0x0

    .line 2730
    :goto_2
    :try_start_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 2731
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-interface {v3}, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;->invalidateCompassView()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 2733
    :cond_5
    monitor-exit v0

    goto :goto_3

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v1

    :cond_6
    :goto_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    .line 2737
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ah;->isScaleControlsEnabled()Z

    move-result v0

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 2738
    const-class v2, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 2739
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_8

    .line 2740
    monitor-enter v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 2741
    :goto_4
    :try_start_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_7

    .line 2742
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-interface {v2}, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;->invalidateScaleView()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 2744
    :cond_7
    monitor-exit v0

    return-void

    :catchall_2
    move-exception v1

    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :cond_8
    return-void

    :catchall_3
    move-exception v0

    .line 2748
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    :cond_9
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->au:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 2752
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getAnimateionsCount()I

    move-result v0

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getStateMessageCount()I

    move-result v0

    if-nez v0, :cond_a

    .line 2753
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->onChangeFinish()V

    :cond_a
    return-void
.end method

.method static synthetic k(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/aw;
    .locals 0

    .line 212
    iget-object p0, p0, Lcom/amap/api/col/3sl/m;->w:Lcom/amap/api/col/3sl/aw;

    return-object p0
.end method

.method private k()V
    .locals 7

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->J:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    const/16 v2, 0x10

    .line 2767
    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->J:Z

    .line 2770
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->b()V

    :cond_0
    iget-wide v2, p0, Lcom/amap/api/col/3sl/m;->bf:J

    const-wide/16 v4, 0x2

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    const-wide/16 v0, 0x1

    add-long/2addr v2, v0

    iput-wide v2, p0, Lcom/amap/api/col/3sl/m;->bf:J

    return-void

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 2778
    invoke-interface {v0}, Lcom/amap/api/col/3sl/ej;->d()Lcom/amap/api/col/3sl/ee;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2779
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ee;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_2

    .line 2782
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    iget-wide v5, p0, Lcom/amap/api/col/3sl/m;->aI:J

    sub-long/2addr v2, v5

    .line 2783
    invoke-static {v4, v2, v3}, Lcom/amap/api/col/3sl/dv;->a(Landroid/content/Context;J)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    .line 2785
    new-instance v3, Lcom/amap/api/col/3sl/m$12;

    invoke-direct {v3, p0, v0}, Lcom/amap/api/col/3sl/m$12;-><init>(Lcom/amap/api/col/3sl/m;Lcom/amap/api/col/3sl/ee;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v2, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 2806
    invoke-virtual {v0, v2, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setStyleChangeGradualEnable(IZ)V

    :cond_2
    return-void
.end method

.method static synthetic l(Lcom/amap/api/col/3sl/m;)I
    .locals 0

    .line 212
    iget p0, p0, Lcom/amap/api/col/3sl/m;->aC:I

    return p0
.end method

.method private l()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    .line 2975
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->resetTickCount(I)V

    :cond_0
    return-void
.end method

.method static synthetic m(Lcom/amap/api/col/3sl/m;)I
    .locals 0

    .line 212
    iget p0, p0, Lcom/amap/api/col/3sl/m;->aD:I

    return p0
.end method

.method private m()V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    .line 2995
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->isRenderPause()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2996
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->requestRender()V

    :cond_0
    return-void
.end method

.method private n()V
    .locals 2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ad:Z

    if-nez v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aa:Ljava/lang/Thread;

    const-string v1, "AuthThread"

    .line 3033
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aa:Ljava/lang/Thread;

    .line 3034
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ad:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3037
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 3038
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method static synthetic n(Lcom/amap/api/col/3sl/m;)Z
    .locals 0

    .line 212
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/m;->H:Z

    return p0
.end method

.method private o()V
    .locals 2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ae:Z

    if-nez v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->ab:Ljava/lang/Thread;

    if-nez v0, :cond_0

    .line 3051
    new-instance v0, Lcom/amap/api/col/3sl/s;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {v0, v1, p0}, Lcom/amap/api/col/3sl/s;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->ab:Ljava/lang/Thread;

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->ab:Ljava/lang/Thread;

    const-string v1, "AuthProThread"

    .line 3053
    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->ab:Ljava/lang/Thread;

    .line 3054
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ae:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3057
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 3058
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method

.method static synthetic o(Lcom/amap/api/col/3sl/m;)Z
    .locals 0

    .line 212
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    return p0
.end method

.method static synthetic p(Lcom/amap/api/col/3sl/m;)Lcom/autonavi/base/ae/gmap/GLMapRender;
    .locals 0

    .line 212
    iget-object p0, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    return-object p0
.end method

.method private p()V
    .locals 8

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 5546
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getLimitLatLngBounds()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v1, :cond_0

    .line 5547
    invoke-static {v0}, Lcom/amap/api/col/3sl/m;->a(Lcom/amap/api/maps/model/LatLngBounds;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 5548
    new-instance v1, Lcom/autonavi/base/ae/gmap/GLMapState;

    iget v2, p0, Lcom/amap/api/col/3sl/m;->F:I

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeInstance()J

    move-result-wide v3

    invoke-direct {v1, v2, v3, v4}, Lcom/autonavi/base/ae/gmap/GLMapState;-><init>(IJ)V

    .line 5550
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v2

    .line 5551
    iget-object v3, v0, Lcom/amap/api/maps/model/LatLngBounds;->northeast:Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v3, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-object v5, v0, Lcom/amap/api/maps/model/LatLngBounds;->northeast:Lcom/amap/api/maps/model/LatLng;

    iget-wide v5, v5, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v3, v4, v5, v6, v2}, Lcom/autonavi/base/ae/gmap/GLMapState;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 5553
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v3

    .line 5554
    iget-object v4, v0, Lcom/amap/api/maps/model/LatLngBounds;->southwest:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-object v0, v0, Lcom/amap/api/maps/model/LatLngBounds;->southwest:Lcom/amap/api/maps/model/LatLng;

    iget-wide v6, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v4, v5, v6, v7, v3}, Lcom/autonavi/base/ae/gmap/GLMapState;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/autonavi/amap/mapcore/IPoint;

    const/4 v4, 0x0

    aput-object v2, v0, v4

    const/4 v2, 0x1

    aput-object v3, v0, v2

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 5558
    invoke-virtual {v2, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setLimitIPoints([Lcom/autonavi/amap/mapcore/IPoint;)V

    .line 5560
    invoke-virtual {v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5566
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    const/4 v1, 0x0

    .line 5568
    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setLimitIPoints([Lcom/autonavi/amap/mapcore/IPoint;)V

    return-void
.end method

.method static synthetic q(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/m$b;
    .locals 0

    .line 212
    iget-object p0, p0, Lcom/amap/api/col/3sl/m;->aE:Lcom/amap/api/col/3sl/m$b;

    return-object p0
.end method

.method private q()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 5941
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/r;->a()V

    :cond_0
    return-void
.end method

.method static synthetic r(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/av;
    .locals 0

    .line 212
    iget-object p0, p0, Lcom/amap/api/col/3sl/m;->bg:Lcom/amap/api/col/3sl/av;

    return-object p0
.end method

.method private r()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aF:Lcom/amap/api/col/3sl/cr;

    if-eqz v0, :cond_0

    .line 7346
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cr;->a()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->aF:Lcom/amap/api/col/3sl/cr;

    :cond_0
    return-void
.end method

.method static synthetic s(Lcom/amap/api/col/3sl/m;)Lcom/amap/api/col/3sl/ah;
    .locals 0

    .line 212
    iget-object p0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    return-object p0
.end method


# virtual methods
.method public final a(Landroid/util/Size;)Landroid/util/Size;
    .locals 11

    .line 6940
    new-instance v0, Landroid/util/Size;

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapHeight()I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/util/Size;-><init>(II)V

    .line 6942
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getNativeEngineID()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 6943
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/Size;)I

    move-result v7

    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/Size;)I

    move-result v8

    .line 6944
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/Size;)I

    move-result v9

    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/Size;)I

    move-result v10

    move-object v3, p0

    .line 6942
    invoke-direct/range {v3 .. v10}, Lcom/amap/api/col/3sl/m;->a(IIIIIII)V

    .line 6946
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    .line 6947
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/Size;)I

    move-result v2

    .line 6948
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/Size;)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 6949
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getGLMapView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 6950
    invoke-interface {v2}, Lcom/amap/api/col/3sl/ej;->f()Lcom/amap/api/col/3sl/em;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/amap/api/col/3sl/em;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 6951
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/Size;)I

    move-result v1

    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/Size;)I

    move-result p1

    invoke-virtual {p0, v1, p1}, Lcom/amap/api/col/3sl/m;->changeSize(II)V

    const/4 p1, 0x0

    .line 6952
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->b(Z)V

    return-object v0
.end method

.method public final a()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    if-eqz v0, :cond_0

    .line 6440
    invoke-virtual {v0}, Lcom/autonavi/extra/b;->i()V

    :cond_0
    return-void
.end method

.method public final declared-synchronized a(III)V
    .locals 6

    monitor-enter p0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    .line 3075
    :try_start_0
    invoke-direct/range {v0 .. v5}, Lcom/amap/api/col/3sl/m;->a(IIIZ[Lcom/autonavi/base/ae/gmap/style/StyleItem;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3076
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final a(IZ)V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    if-eqz v0, :cond_0

    .line 3193
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 3194
    new-instance v0, Lcom/amap/api/col/3sl/m$16;

    invoke-direct {v0, p0, p1, p2}, Lcom/amap/api/col/3sl/m$16;-><init>(Lcom/amap/api/col/3sl/m;IZ)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aN:Lcom/amap/api/col/3sl/m$a;

    .line 3205
    iput-boolean p2, v0, Lcom/amap/api/col/3sl/m$a;->c:Z

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->aN:Lcom/amap/api/col/3sl/m$a;

    const/4 v0, 0x1

    .line 3206
    iput-boolean v0, p2, Lcom/amap/api/col/3sl/m$a;->b:Z

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->aN:Lcom/amap/api/col/3sl/m$a;

    .line 3207
    iput p1, p2, Lcom/amap/api/col/3sl/m$a;->f:I

    return-void
.end method

.method protected final a(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_7

    .line 5589
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getChangedCounter()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->au:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 5598
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getAnimateionsCount()I

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getStateMessageCount()I

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->v:Lcom/amap/api/maps/model/AMapGestureListener;

    if-eqz v0, :cond_1

    .line 5604
    invoke-interface {v0}, Lcom/amap/api/maps/model/AMapGestureListener;->onMapStable()V

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    .line 5607
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->isEnabled()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v0, :cond_2

    return-void

    :cond_2
    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 5612
    const-class v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 5613
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v1, :cond_5

    if-nez p1, :cond_3

    .line 5616
    :try_start_2
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_3
    const-string v2, "AMapDelegateImp"

    const-string v3, "cameraChangeFinish"

    .line 5618
    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 5619
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 5622
    :cond_3
    :goto_0
    monitor-enter v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 5623
    :try_start_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    .line 5624
    invoke-interface {v2, p1}, Lcom/amap/api/maps/AMap$OnCameraChangeListener;->onCameraChangeFinish(Lcom/amap/api/maps/model/CameraPosition;)V

    goto :goto_1

    .line 5626
    :cond_4
    monitor-exit v0

    goto :goto_2

    :catchall_1
    move-exception p1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :try_start_5
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    :cond_5
    :goto_2
    :try_start_6
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 5634
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->resetChangedCounter()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :cond_6
    return-void

    :catchall_3
    move-exception p1

    .line 5642
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 5643
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_7
    :goto_3
    return-void
.end method

.method public final a(Ljava/lang/String;Lcom/amap/api/col/3sl/db;)V
    .locals 0

    .line 6618
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->setCustomTextureResourcePath(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6619
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result p1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 6620
    invoke-virtual {p2}, Lcom/amap/api/col/3sl/db;->c()[Lcom/autonavi/base/ae/gmap/style/StyleItem;

    move-result-object p1

    const/4 p2, 0x0

    .line 6621
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/m;->a([Lcom/autonavi/base/ae/gmap/style/StyleItem;Z)V

    :cond_0
    return-void
.end method

.method public final accelerateNetworkInChinese(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    if-eqz v0, :cond_0

    .line 5159
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    invoke-virtual {v0}, Lcom/autonavi/extra/b;->i()V

    :cond_0
    return-void
.end method

.method public final add3DModelTileOverlay(Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;)Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4285
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v1, "AMAP3DMODELTILE"

    .line 4286
    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4287
    new-instance v1, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v1, v2, p1, v0}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 4288
    invoke-interface {v2, v0, v1, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p1

    .line 4291
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final addAMapAppResourceListener(Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7247
    const-class v1, Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addArc(Lcom/amap/api/maps/model/ArcOptions;)Lcom/amap/api/maps/model/Arc;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 4039
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4041
    invoke-virtual {p1}, Lcom/amap/api/maps/model/ArcOptions;->clone()Lcom/amap/api/maps/model/ArcOptions;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "ARC"

    .line 4042
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4043
    new-instance v2, Lcom/amap/api/maps/model/Arc;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/Arc;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/ArcOptions;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v3, :cond_1

    .line 4045
    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/amap/api/maps/model/Arc;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v2

    :catchall_0
    move-exception p1

    .line 4049
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addBuildingOverlay()Lcom/amap/api/maps/model/BuildingOverlay;
    .locals 6

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 3908
    invoke-static {v1}, Lcom/amap/api/col/3sl/dv;->h(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "BUILDINGOVERLAY"

    .line 3909
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3910
    new-instance v2, Lcom/amap/api/maps/model/BuildingOverlay;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, v1}, Lcom/amap/api/maps/model/BuildingOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Ljava/lang/String;)V

    .line 3912
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "buildingOverlayTotalOptions"

    .line 3914
    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    if-nez v3, :cond_0

    return-object v0

    .line 3918
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    const/4 v4, 0x1

    .line 3919
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 3920
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v4, :cond_1

    .line 3921
    instance-of v5, v3, Lcom/amap/api/maps/model/BaseOptions;

    if-eqz v5, :cond_1

    .line 3922
    check-cast v3, Lcom/amap/api/maps/model/BaseOptions;

    invoke-interface {v4, v1, v2, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lcom/amap/api/maps/model/BuildingOverlay;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object v2

    :catch_0
    move-exception v1

    .line 3926
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 3927
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addCircle(Lcom/amap/api/maps/model/CircleOptions;)Lcom/amap/api/maps/model/Circle;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 4017
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4019
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CircleOptions;->clone()Lcom/amap/api/maps/model/CircleOptions;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "CIRCLE"

    .line 4020
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4021
    new-instance v2, Lcom/amap/api/maps/model/Circle;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/Circle;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/CircleOptions;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v3, :cond_1

    .line 4023
    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/amap/api/maps/model/Circle;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v2

    :catchall_0
    move-exception p1

    .line 4027
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addContourLineOverlay(Lcom/amap/api/col/3sl/ep;)Lcom/amap/api/col/3sl/eq;
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v1, "CONTOURLINE"

    .line 4300
    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4301
    new-instance v1, Lcom/amap/api/col/3sl/eq;

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v1, v2, p1, v0}, Lcom/amap/api/col/3sl/eq;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/col/3sl/ep;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 4302
    invoke-interface {v2, v0, v1, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p1

    .line 4305
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final addCrossVector(Lcom/amap/api/maps/model/CrossOverlayOptions;)Lcom/amap/api/maps/model/CrossOverlay;
    .locals 3

    if-eqz p1, :cond_2

    .line 6259
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CrossOverlayOptions;->getRes()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 6263
    :cond_0
    new-instance v0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v1, v2, p0}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;-><init>(ILandroid/content/Context;Lcom/autonavi/amap/mapcore/interfaces/IAMap;)V

    if-eqz p1, :cond_1

    .line 6265
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CrossOverlayOptions;->getAttribute()Lcom/autonavi/base/ae/gmap/gloverlay/AVectorCrossAttr;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->setAttribute(Lcom/autonavi/base/ae/gmap/gloverlay/AVectorCrossAttr;)V

    .line 6267
    :cond_1
    new-instance v1, Lcom/amap/api/col/3sl/m$36;

    invoke-direct {v1, p0, v0}, Lcom/amap/api/col/3sl/m$36;-><init>(Lcom/amap/api/col/3sl/m;Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;)V

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    .line 6278
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CrossOverlayOptions;->getRes()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->resumeMarker(Landroid/graphics/Bitmap;)V

    .line 6279
    new-instance v1, Lcom/amap/api/maps/model/CrossOverlay;

    invoke-direct {v1, p1, v0}, Lcom/amap/api/maps/model/CrossOverlay;-><init>(Lcom/amap/api/maps/model/CrossOverlayOptions;Lcom/autonavi/amap/mapcore/interfaces/ICrossVectorOverlay;)V

    return-object v1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final addGLModel(Lcom/amap/api/maps/model/GL3DModelOptions;)Lcom/amap/api/maps/model/GL3DModel;
    .locals 3

    .line 3934
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v1, "GL3DMODEL"

    .line 3935
    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3936
    new-instance v1, Lcom/amap/api/maps/model/GL3DModel;

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v1, v2, p1, v0}, Lcom/amap/api/maps/model/GL3DModel;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/GL3DModelOptions;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 3937
    invoke-interface {v2, v0, v1, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    return-object v1
.end method

.method public final addGLTFOverlay(Lcom/amap/api/maps/model/GLTFOverlayOptions;)Lcom/amap/api/maps/model/GLTFOverlay;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 4263
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/y;->a()Lcom/amap/api/col/3sl/y;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/y;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/amap/api/col/3sl/y;->a()Lcom/amap/api/col/3sl/y;

    move-result-object v1

    const-string v2, "feature_gltf"

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/y;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 4264
    new-instance p1, Lcom/amap/api/maps/AMapException;

    const-string v1, "GLTF\u529f\u80fd\u4e0d\u652f\u6301"

    invoke-direct {p1, v1}, Lcom/amap/api/maps/AMapException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-object v0

    .line 4267
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4268
    invoke-virtual {p1}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->clone()Lcom/amap/api/maps/model/GLTFOverlayOptions;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "GLTFOVERLAY"

    .line 4269
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4270
    new-instance v2, Lcom/amap/api/maps/model/GLTFOverlay;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/GLTFOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/GLTFOverlayOptions;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 4271
    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception p1

    .line 4274
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addGestureMapMessage(ILcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;)V
    .locals 7

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->I:Z

    .line 2889
    iput-boolean v0, p2, Lcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;->isUseAnchor:Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2890
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result v0

    iput v0, p2, Lcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;->anchorX:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2891
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorY()I

    move-result v0

    iput v0, p2, Lcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;->anchorY:I

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    .line 2892
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ah;->isGestureScaleByMapCenter()Z

    move-result v4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result v5

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorY()I

    move-result v6

    move v2, p1

    move-object v3, p2

    invoke-virtual/range {v1 .. v6}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->addGestureMessage(ILcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;ZII)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method public final addGroundOverlay(Lcom/amap/api/maps/model/GroundOverlayOptions;)Lcom/amap/api/maps/model/GroundOverlay;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 4062
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4064
    invoke-virtual {p1}, Lcom/amap/api/maps/model/GroundOverlayOptions;->clone()Lcom/amap/api/maps/model/GroundOverlayOptions;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "GROUNDOVERLAY"

    .line 4065
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4066
    new-instance v2, Lcom/amap/api/maps/model/GroundOverlay;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/GroundOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/GroundOverlayOptions;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v3, :cond_1

    .line 4068
    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/amap/api/maps/model/GroundOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v2

    :catchall_0
    move-exception p1

    .line 4072
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addHeatMapGridLayer(Lcom/amap/api/maps/model/HeatMapGridLayerOptions;)Lcom/amap/api/maps/model/HeatMapGridLayer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 4243
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "HEATMAPGRIDLAYER"

    .line 4249
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4250
    new-instance v2, Lcom/amap/api/maps/model/HeatMapGridLayer;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/HeatMapGridLayer;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/HeatMapGridLayerOptions;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 4251
    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/HeatMapGridLayer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 4254
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addHeatMapLayer(Lcom/amap/api/maps/model/HeatMapLayerOptions;)Lcom/amap/api/maps/model/HeatMapLayer;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 4223
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "HEATMAPLAYER"

    .line 4229
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4230
    new-instance v2, Lcom/amap/api/maps/model/HeatMapLayer;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/HeatMapLayer;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/HeatMapLayerOptions;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 4231
    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/HeatMapLayer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 4234
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addMVTTileOverlay(Lcom/amap/api/maps/model/MVTTileOverlayOptions;)Lcom/amap/api/maps/model/MVTTileOverlay;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 4206
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/y;->a()Lcom/amap/api/col/3sl/y;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/col/3sl/y;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/amap/api/col/3sl/y;->a()Lcom/amap/api/col/3sl/y;

    move-result-object v1

    const-string v2, "feature_mvt"

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/y;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 4207
    new-instance p1, Lcom/amap/api/maps/AMapException;

    const-string v1, "MVT\u529f\u80fd\u4e0d\u652f\u6301"

    invoke-direct {p1, v1}, Lcom/amap/api/maps/AMapException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "MVTTILEOVERLAY"

    .line 4210
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4211
    new-instance v2, Lcom/amap/api/maps/model/MVTTileOverlay;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/MVTTileOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/MVTTileOverlayOptions;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 4212
    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception p1

    .line 4215
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4105
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4106
    invoke-virtual {p1}, Lcom/amap/api/maps/model/MarkerOptions;->clone()Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "MARKER"

    .line 4107
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4108
    new-instance v2, Lcom/amap/api/maps/model/Marker;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, v0, v1}, Lcom/amap/api/maps/model/Marker;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/MarkerOptions;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 4109
    invoke-interface {v3, v1, v2, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v0

    .line 4112
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 4113
    sget-object v1, Lcom/amap/api/col/3sl/dz;->d:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "addMarker failed "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/maps/model/MarkerOptions;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final addMarkers(Ljava/util/ArrayList;Z)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/model/MarkerOptions;",
            ">;Z)",
            "Ljava/util/ArrayList<",
            "Lcom/amap/api/maps/model/Marker;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4146
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4148
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4149
    invoke-static {}, Lcom/amap/api/maps/model/LatLngBounds;->builder()Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v1

    const/4 v2, 0x0

    .line 4150
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 4151
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/model/MarkerOptions;

    .line 4152
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 4153
    invoke-virtual {p0, v3}, Lcom/amap/api/col/3sl/m;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4154
    invoke-virtual {v3}, Lcom/amap/api/maps/model/MarkerOptions;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 4155
    invoke-virtual {v3}, Lcom/amap/api/maps/model/MarkerOptions;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 4159
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_2

    .line 4160
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMainHandler()Landroid/os/Handler;

    move-result-object p2

    new-instance v2, Lcom/amap/api/col/3sl/m$19;

    invoke-direct {v2, p0, v1}, Lcom/amap/api/col/3sl/m$19;-><init>(Lcom/amap/api/col/3sl/m;Lcom/amap/api/maps/model/LatLngBounds$Builder;)V

    const-wide/16 v3, 0x32

    invoke-virtual {p2, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-object v0

    :catchall_0
    move-exception p2

    .line 4175
    invoke-static {p2}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 4177
    sget-object v0, Lcom/amap/api/col/3sl/dz;->d:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addMarkers failed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final addMultiPointOverlay(Lcom/amap/api/maps/model/MultiPointOverlayOptions;)Lcom/amap/api/maps/model/MultiPointOverlay;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 4084
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4086
    invoke-virtual {p1}, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->clone()Lcom/amap/api/maps/model/MultiPointOverlayOptions;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "MULTIOVERLAY"

    .line 4087
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4088
    new-instance v2, Lcom/amap/api/maps/model/MultiPointOverlay;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/MultiPointOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/MultiPointOverlayOptions;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v3, :cond_1

    .line 4090
    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/amap/api/maps/model/MultiPointOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v2

    :catchall_0
    return-object v0
.end method

.method public final addNaviRouteOverlay()Lcom/amap/api/maps/model/RouteOverlay;
    .locals 3

    .line 6284
    new-instance v0, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v1, v2, p0}, Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;-><init>(ILandroid/content/Context;Lcom/autonavi/amap/mapcore/interfaces/IAMap;)V

    .line 6285
    new-instance v1, Lcom/amap/api/col/3sl/m$37;

    invoke-direct {v1, p0, v0}, Lcom/amap/api/col/3sl/m$37;-><init>(Lcom/amap/api/col/3sl/m;Lcom/autonavi/base/ae/gmap/gloverlay/RouteOverlayInner;)V

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    .line 6297
    new-instance v1, Lcom/amap/api/maps/model/RouteOverlay;

    invoke-direct {v1, v0}, Lcom/amap/api/maps/model/RouteOverlay;-><init>(Lcom/autonavi/base/ae/gmap/gloverlay/IRouteOverlayInner;)V

    return-object v1
.end method

.method public final addNavigateArrow(Lcom/amap/api/maps/model/NavigateArrowOptions;)Lcom/amap/api/maps/model/NavigateArrow;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 3969
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 3971
    invoke-virtual {p1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->clone()Lcom/amap/api/maps/model/NavigateArrowOptions;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "NAVIGATEARROW"

    .line 3972
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3973
    new-instance v2, Lcom/amap/api/maps/model/NavigateArrow;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/NavigateArrow;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/NavigateArrowOptions;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v3, :cond_1

    .line 3975
    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/amap/api/maps/model/NavigateArrow;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v2

    :catchall_0
    move-exception p1

    .line 3979
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addOnCameraChangeListener(Lcom/amap/api/maps/AMap$OnCameraChangeListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7070
    const-class v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnIndoorBuildingActiveListener(Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7140
    const-class v1, Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnInfoWindowClickListener(Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7132
    const-class v1, Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnMapClickListener(Lcom/amap/api/maps/AMap$OnMapClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7077
    const-class v1, Lcom/amap/api/maps/AMap$OnMapClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnMapLoadedListener(Lcom/amap/api/maps/AMap$OnMapLoadedListener;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7091
    const-class v1, Lcom/amap/api/maps/AMap$OnMapLoadedListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnMapLongClickListener(Lcom/amap/api/maps/AMap$OnMapLongClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7125
    const-class v1, Lcom/amap/api/maps/AMap$OnMapLongClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnMapTouchListener(Lcom/amap/api/maps/AMap$OnMapTouchListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7098
    const-class v1, Lcom/amap/api/maps/AMap$OnMapTouchListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnMarkerClickListener(Lcom/amap/api/maps/AMap$OnMarkerClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7105
    const-class v1, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnMarkerDragListener(Lcom/amap/api/maps/AMap$OnMarkerDragListener;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7084
    const-class v1, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnMyLocationChangeListener(Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7148
    const-class v1, Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnPOIClickListener(Lcom/amap/api/maps/AMap$OnPOIClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7119
    const-class v1, Lcom/amap/api/maps/AMap$OnPOIClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnPolylineClickListener(Lcom/amap/api/maps/AMap$OnPolylineClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7112
    const-class v1, Lcom/amap/api/maps/AMap$OnPolylineClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOverlayTexture(ILcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;)V
    .locals 8

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_2

    .line 6310
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getOverlayBundle(I)Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_2

    .line 6314
    iget-object v0, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 6317
    invoke-virtual {v0, p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->addOverlayTexture(ILcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;)V

    .line 6318
    iget v2, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mId:I

    iget v3, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mAnchor:I

    iget v4, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mXRatio:F

    iget v5, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mYRatio:F

    iget-object p1, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mBitmap:Landroid/graphics/Bitmap;

    .line 6322
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    iget-object p1, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mBitmap:Landroid/graphics/Bitmap;

    .line 6323
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 6318
    invoke-virtual/range {v1 .. v7}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;->addOverlayTextureItem(IIFFII)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :cond_2
    :goto_0
    return-void

    :catchall_0
    move-exception p1

    .line 6327
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final addParticleOverlay(Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;)Lcom/amap/api/maps/model/particle/ParticleOverlay;
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 3949
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 3950
    invoke-static {v1}, Lcom/amap/api/col/3sl/dv;->c(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "PARTICLEOVERLAY"

    .line 3951
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3952
    new-instance v2, Lcom/amap/api/maps/model/particle/ParticleOverlay;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/particle/ParticleOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 3953
    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/particle/ParticleOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 3956
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 3957
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-object v0
.end method

.method public final addPolygon(Lcom/amap/api/maps/model/PolygonOptions;)Lcom/amap/api/maps/model/Polygon;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 3992
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 3994
    invoke-virtual {p1}, Lcom/amap/api/maps/model/PolygonOptions;->clone()Lcom/amap/api/maps/model/PolygonOptions;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v3, "POLYGON"

    .line 3995
    invoke-interface {v2, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3996
    new-instance v3, Lcom/amap/api/maps/model/Polygon;

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v3, v4, v1, v2}, Lcom/amap/api/maps/model/Polygon;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/PolygonOptions;Ljava/lang/String;)V

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v4, :cond_1

    .line 3999
    invoke-interface {v4, v2, v3, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/amap/api/maps/model/Polygon;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-object v3

    :catchall_0
    move-exception v1

    .line 4003
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 4004
    sget-object v2, Lcom/amap/api/col/3sl/dz;->d:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "addPolygon failed "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, p1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/maps/model/PolygonOptions;)V

    return-object v0
.end method

.method public final addPolyline(Lcom/amap/api/maps/model/PolylineOptions;)Lcom/amap/api/maps/model/Polyline;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 3889
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "POLYLINE"

    .line 3891
    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3892
    new-instance v2, Lcom/amap/api/maps/model/Polyline;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/Polyline;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/PolylineOptions;Ljava/lang/String;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 3894
    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/model/Polyline;

    .line 3895
    sget-object v3, Lcom/amap/api/col/3sl/dz;->d:Ljava/lang/String;

    const-string v4, "addPolyline "

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/amap/api/col/3sl/ea;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v1

    .line 3898
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 3899
    sget-object v2, Lcom/amap/api/col/3sl/dz;->d:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "addPolyline failed "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, p1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/maps/model/PolylineOptions;)V

    return-object v0
.end method

.method public final addSignleClickInterceptorListener(Lcom/amap/api/maps/AMap$SignleClickInterceptorListener;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7299
    const-class v1, Lcom/amap/api/maps/AMap$SignleClickInterceptorListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addText(Lcom/amap/api/maps/model/TextOptions;)Lcom/amap/api/maps/model/Text;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4123
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v1, "TEXT"

    .line 4125
    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4126
    invoke-virtual {p1}, Lcom/amap/api/maps/model/TextOptions;->clone()Lcom/amap/api/maps/model/TextOptions;

    move-result-object p1

    .line 4128
    invoke-static {p1}, Lcom/amap/api/col/3sl/cp;->a(Lcom/amap/api/maps/model/TextOptions;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 4129
    new-instance v2, Lcom/amap/api/maps/model/Marker;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, v1, v0}, Lcom/amap/api/maps/model/Marker;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/MarkerOptions;Ljava/lang/String;)V

    .line 4131
    invoke-virtual {p1}, Lcom/amap/api/maps/model/TextOptions;->getObject()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/amap/api/maps/model/Marker;->setObject(Ljava/lang/Object;)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 4132
    invoke-interface {v3, v0, v2, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    .line 4133
    new-instance v0, Lcom/amap/api/maps/model/Text;

    invoke-direct {v0, v2, p1}, Lcom/amap/api/maps/model/Text;-><init>(Lcom/amap/api/maps/model/Marker;Lcom/amap/api/maps/model/TextOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p1

    .line 4137
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final addTileOverlay(Lcom/amap/api/maps/model/TileOverlayOptions;)Lcom/amap/api/maps/model/TileOverlay;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4186
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/maps/model/TileOverlayOptions;->getTileProvider()Lcom/amap/api/maps/model/TileProvider;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4187
    instance-of v0, v0, Lcom/amap/api/maps/model/HeatmapTileProvider;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 4188
    invoke-static {v0}, Lcom/amap/api/col/3sl/dv;->a(Landroid/content/Context;)V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v1, "TILEOVERLAY"

    .line 4191
    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4192
    new-instance v1, Lcom/amap/api/maps/model/TileOverlay;

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v1, v2, p1, v0}, Lcom/amap/api/maps/model/TileOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/TileOverlayOptions;Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 4193
    invoke-interface {v2, v0, v1, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p1

    .line 4197
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final afterAnimation()V
    .locals 0

    .line 6213
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->redrawInfoWindow()V

    return-void
.end method

.method public final afterDrawFrame(ILcom/autonavi/base/ae/gmap/GLMapState;)V
    .locals 1

    .line 6182
    invoke-virtual {p2}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapZoomer()F

    move-result p2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 6185
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->isInMapAction(I)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->isInMapAnimation(I)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_1

    :cond_0
    iget p1, p0, Lcom/amap/api/col/3sl/m;->ai:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    int-to-float p1, p1

    .line 6191
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/high16 v0, 0x41700000    # 15.0f

    .line 6193
    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    :goto_0
    iget p1, p0, Lcom/amap/api/col/3sl/m;->aq:F

    cmpl-float p1, p1, p2

    if-eqz p1, :cond_2

    iput p2, p0, Lcom/amap/api/col/3sl/m;->aq:F

    :cond_2
    :goto_1
    iget-boolean p1, p0, Lcom/amap/api/col/3sl/m;->az:Z

    if-nez p1, :cond_3

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->az:Z

    :cond_3
    return-void
.end method

.method public final afterDrawLabel(ILcom/autonavi/base/ae/gmap/GLMapState;)V
    .locals 2

    .line 6137
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->j()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_0

    .line 6139
    invoke-virtual {p1}, Lcom/autonavi/extra/b;->e()V

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_1

    .line 6145
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->pushRendererState()V

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget p2, p0, Lcom/amap/api/col/3sl/m;->af:I

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->i:Z

    const/4 v1, 0x1

    .line 6150
    invoke-interface {p1, v1, p2, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->draw(IIZ)Z

    move-result p1

    if-eqz p1, :cond_2

    iget p1, p0, Lcom/amap/api/col/3sl/m;->bd:I

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/amap/api/col/3sl/m;->bd:I

    add-int/2addr p1, v1

    :goto_0
    iput p1, p0, Lcom/amap/api/col/3sl/m;->bd:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_3

    .line 6154
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->popRendererState()V

    :cond_3
    return-void
.end method

.method public final afterRendererOver(ILcom/autonavi/base/ae/gmap/GLMapState;)V
    .locals 2

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_0

    .line 6165
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->pushRendererState()V

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget p2, p0, Lcom/amap/api/col/3sl/m;->af:I

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->i:Z

    const/4 v1, 0x2

    .line 6168
    invoke-interface {p1, v1, p2, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->draw(IIZ)Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_1

    .line 6171
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->popRendererState()V

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->ag:Lcom/amap/api/maps/CustomRenderer;

    if-eqz p1, :cond_2

    const/4 p2, 0x0

    .line 6174
    invoke-interface {p1, p2}, Lcom/amap/api/maps/CustomRenderer;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    :cond_2
    return-void
.end method

.method public final animateCamera(Lcom/amap/api/maps/CameraUpdate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 3805
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/maps/CameraUpdate;->getCameraUpdateFactoryDelegate()Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->animateCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V

    return-void
.end method

.method public final animateCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const-wide/16 v0, 0xfa

    const/4 v2, 0x0

    .line 3810
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3sl/m;->animateCameraWithDurationAndCallback(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;JLcom/amap/api/maps/AMap$CancelableCallback;)V

    return-void
.end method

.method public final animateCameraWithCallback(Lcom/amap/api/maps/CameraUpdate;Lcom/amap/api/maps/AMap$CancelableCallback;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-wide/16 v0, 0xfa

    .line 3818
    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/amap/api/col/3sl/m;->animateCameraWithDurationAndCallback(Lcom/amap/api/maps/CameraUpdate;JLcom/amap/api/maps/AMap$CancelableCallback;)V

    return-void
.end method

.method public final animateCameraWithDurationAndCallback(Lcom/amap/api/maps/CameraUpdate;JLcom/amap/api/maps/AMap$CancelableCallback;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 3826
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/maps/CameraUpdate;->getCameraUpdateFactoryDelegate()Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/amap/api/col/3sl/m;->animateCameraWithDurationAndCallback(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;JLcom/amap/api/maps/AMap$CancelableCallback;)V

    return-void
.end method

.method public final animateCameraWithDurationAndCallback(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;JLcom/amap/api/maps/AMap$CancelableCallback;)V
    .locals 1

    if-eqz p1, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 3832
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-nez v0, :cond_0

    goto :goto_1

    .line 3836
    :cond_0
    iput-object p4, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->mCallback:Lcom/amap/api/maps/AMap$CancelableCallback;

    .line 3837
    iput-wide p2, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->mDuration:J

    iget-boolean p2, p0, Lcom/amap/api/col/3sl/m;->H:Z

    if-nez p2, :cond_2

    .line 3838
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapHeight()I

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapWidth()I

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_1
    :try_start_0
    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3858
    invoke-virtual {p2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->interruptAnimation()V

    .line 3859
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 3860
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->a(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    const/4 p3, 0x1

    .line 3861
    invoke-virtual {p2, p1, p3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->addMessage(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 3863
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 3864
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    .line 3844
    :cond_2
    :goto_0
    :try_start_1
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->moveCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V

    .line 3846
    iget-object p2, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->mCallback:Lcom/amap/api/maps/AMap$CancelableCallback;

    if-eqz p2, :cond_3

    .line 3847
    iget-object p1, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->mCallback:Lcom/amap/api/maps/AMap$CancelableCallback;

    invoke-interface {p1}, Lcom/amap/api/maps/AMap$CancelableCallback;->onFinish()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_3
    return-void

    :catchall_1
    move-exception p1

    .line 3851
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 3852
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    return-void
.end method

.method final b()V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x11

    .line 2813
    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 2814
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final b(IZ)V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    if-eqz v0, :cond_0

    .line 3220
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 3221
    new-instance v0, Lcom/amap/api/col/3sl/m$17;

    invoke-direct {v0, p0, p2, p1}, Lcom/amap/api/col/3sl/m$17;-><init>(Lcom/amap/api/col/3sl/m;ZI)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aU:Lcom/amap/api/col/3sl/m$a;

    .line 3241
    iput-boolean p2, v0, Lcom/amap/api/col/3sl/m$a;->c:Z

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->aU:Lcom/amap/api/col/3sl/m$a;

    const/4 v0, 0x1

    .line 3242
    iput-boolean v0, p2, Lcom/amap/api/col/3sl/m$a;->b:Z

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->aU:Lcom/amap/api/col/3sl/m$a;

    .line 3243
    iput p1, p2, Lcom/amap/api/col/3sl/m$a;->f:I

    return-void
.end method

.method public final b(Landroid/util/Size;)V
    .locals 8

    .line 6958
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getNativeEngineID()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 6959
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/Size;)I

    move-result v4

    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/Size;)I

    move-result v5

    .line 6960
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/Size;)I

    move-result v6

    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/Size;)I

    move-result v7

    move-object v0, p0

    .line 6958
    invoke-direct/range {v0 .. v7}, Lcom/amap/api/col/3sl/m;->a(IIIIIII)V

    .line 6962
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 6965
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getGLMapView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 6966
    invoke-interface {v1}, Lcom/amap/api/col/3sl/ej;->f()Lcom/amap/api/col/3sl/em;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/amap/api/col/3sl/em;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 6967
    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/util/Size;)I

    move-result v0

    invoke-static {p1}, Landroidx/core/util/HalfKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/util/Size;)I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/m;->changeSize(II)V

    const/4 p1, 0x1

    .line 6968
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->b(Z)V

    return-void
.end method

.method public final beforeDrawLabel(ILcom/autonavi/base/ae/gmap/GLMapState;)V
    .locals 2

    .line 6119
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->j()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_0

    .line 6123
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->pushRendererState()V

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget p2, p0, Lcom/amap/api/col/3sl/m;->af:I

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->i:Z

    const/4 v1, 0x0

    .line 6127
    invoke-interface {p1, v1, p2, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->draw(IIZ)Z

    move-result p1

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/amap/api/col/3sl/m;->bd:I

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/amap/api/col/3sl/m;->bd:I

    add-int/lit8 p1, p1, 0x1

    :goto_0
    iput p1, p0, Lcom/amap/api/col/3sl/m;->bd:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_2

    .line 6131
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->popRendererState()V

    :cond_2
    return-void
.end method

.method public final c(IZ)V
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    if-eqz v0, :cond_0

    .line 3256
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 3257
    new-instance v0, Lcom/amap/api/col/3sl/m$18;

    invoke-direct {v0, p0, p2, p1}, Lcom/amap/api/col/3sl/m$18;-><init>(Lcom/amap/api/col/3sl/m;ZI)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aX:Lcom/amap/api/col/3sl/m$a;

    .line 3273
    iput-boolean p2, v0, Lcom/amap/api/col/3sl/m$a;->c:Z

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->aX:Lcom/amap/api/col/3sl/m$a;

    const/4 v0, 0x1

    .line 3274
    iput-boolean v0, p2, Lcom/amap/api/col/3sl/m$a;->b:Z

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->aX:Lcom/amap/api/col/3sl/m$a;

    .line 3275
    iput p1, p2, Lcom/amap/api/col/3sl/m$a;->f:I

    return-void
.end method

.method public final calculateZoomToSpanLevel(IIIILcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)Landroid/util/Pair;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IIII",
            "Lcom/amap/api/maps/model/LatLng;",
            "Lcom/amap/api/maps/model/LatLng;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Float;",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;"
        }
    .end annotation

    if-eqz p5, :cond_0

    if-eqz p6, :cond_0

    if-ne p1, p2, :cond_0

    if-ne p2, p3, :cond_0

    if-ne p3, p4, :cond_0

    .line 5427
    iget-wide v0, p5, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v2, p6, Lcom/amap/api/maps/model/LatLng;->latitude:D

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    iget-wide v0, p5, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide v2, p6, Lcom/amap/api/maps/model/LatLng;->longitude:D

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    .line 5431
    new-instance p1, Landroid/util/Pair;

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMaxZoomLevel()F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-direct {p1, p2, p5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    .line 5434
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    if-eqz p5, :cond_2

    if-eqz p6, :cond_2

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5435
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_2

    .line 5436
    new-instance v1, Lcom/amap/api/maps/model/LatLngBounds$Builder;

    invoke-direct {v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;-><init>()V

    .line 5437
    invoke-virtual {v1, p5}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    .line 5438
    invoke-virtual {v1, p6}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    .line 5439
    new-instance p5, Lcom/autonavi/base/ae/gmap/GLMapState;

    iget p6, p0, Lcom/amap/api/col/3sl/m;->F:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeInstance()J

    move-result-wide v2

    invoke-direct {p5, p6, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapState;-><init>(IJ)V

    .line 5441
    invoke-virtual {v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v5

    .line 5442
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapWidth()I

    move-result v6

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapHeight()I

    move-result v7

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 5440
    invoke-static/range {v0 .. v7}, Lcom/amap/api/col/3sl/dy;->a(Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;IIIILcom/amap/api/maps/model/LatLngBounds;II)Landroid/util/Pair;

    move-result-object p1

    .line 5443
    invoke-virtual {p5}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V

    if-eqz p1, :cond_1

    .line 5445
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p2

    .line 5446
    iget-object p3, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Lcom/autonavi/amap/mapcore/IPoint;

    iget p3, p3, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-long p3, p3

    iget-object p5, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p5, Lcom/autonavi/amap/mapcore/IPoint;

    iget p5, p5, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-long p5, p5

    invoke-static {p3, p4, p5, p6, p2}, Lcom/autonavi/base/ae/gmap/GLMapState;->geo2LonLat(JJLcom/autonavi/amap/mapcore/DPoint;)V

    .line 5447
    new-instance p3, Landroid/util/Pair;

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    new-instance p4, Lcom/amap/api/maps/model/LatLng;

    iget-wide p5, p2, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v0, p2, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p4, p5, p6, v0, v1}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-direct {p3, p1, p4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 5451
    invoke-virtual {p2}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    return-object p3

    :cond_1
    const/4 p1, 0x0

    return-object p1

    .line 5456
    :cond_2
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 5457
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide p2

    double-to-int p2, p2

    int-to-long p2, p2

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide p4

    double-to-int p4, p4

    int-to-long p4, p4

    invoke-static {p2, p3, p4, p5, p1}, Lcom/autonavi/base/ae/gmap/GLMapState;->geo2LonLat(JJLcom/autonavi/amap/mapcore/DPoint;)V

    .line 5458
    new-instance p2, Landroid/util/Pair;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result p3

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p3

    new-instance p4, Lcom/amap/api/maps/model/LatLng;

    iget-wide p5, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v0, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p4, p5, p6, v0, v1}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-direct {p2, p3, p4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 5461
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    return-object p2
.end method

.method public final canShowIndoorSwitch()Z
    .locals 3

    .line 2060
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getZoomLevel()F

    move-result v0

    const/high16 v1, 0x41880000    # 17.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/amap/api/col/3sl/av;->g:Landroid/graphics/Point;

    if-eqz v0, :cond_0

    .line 2062
    invoke-static {}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain()Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    .line 2063
    iget-object v1, v1, Lcom/amap/api/col/3sl/av;->g:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    iget-object v2, v2, Lcom/amap/api/col/3sl/av;->g:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-direct {p0, v1, v2, v0}, Lcom/amap/api/col/3sl/m;->a(IILcom/autonavi/base/amap/mapcore/FPoint;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->X:Landroid/graphics/Rect;

    .line 2065
    iget v2, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    float-to-int v2, v2

    iget v0, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    float-to-int v0, v0

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Rect;->contains(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final canStopMapRender()Z
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 6810
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->canStopMapRender(I)Z

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public final changeGLOverlayIndex()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 1481
    invoke-interface {v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->changeOverlayIndex()V

    return-void
.end method

.method public final changeLogoIconStyle(Ljava/lang/String;ZI)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 6990
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {v0, p1, p2, p3}, Lcom/amap/api/col/3sl/ej;->a(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)V

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    if-eqz p1, :cond_1

    .line 6994
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/ah;->requestRefreshLogo()V

    :cond_1
    return-void
.end method

.method public final changeMapLogo(IZ)V
    .locals 1

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 3009
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 3014
    const-class v0, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 3015
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    xor-int/lit8 p2, p2, 0x1

    .line 3016
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/amap/api/col/3sl/ej;->g(Ljava/lang/Boolean;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_1
    return-void
.end method

.method public final changeSize(II)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    iput p1, p0, Lcom/amap/api/col/3sl/m;->g:I

    iput p2, p0, Lcom/amap/api/col/3sl/m;->h:I

    .line 6934
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapWidth(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6935
    invoke-virtual {p1, p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapHeight(I)V

    :cond_0
    return-void
.end method

.method public final changeSurface(ILjavax/microedition/khronos/opengles/GL10;II)V
    .locals 4

    .line 3364
    sget-object v0, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "changeSurface "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->az:Z

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 3367
    invoke-virtual {p0, p1, p2, v1}, Lcom/amap/api/col/3sl/m;->createSurface(ILjavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->ao:Lcom/amap/api/col/3sl/aa;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    if-eqz v2, :cond_2

    iget v2, p0, Lcom/amap/api/col/3sl/m;->g:I

    .line 3371
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/aa;->b()I

    move-result v1

    if-ne v2, v1, :cond_1

    iget v1, p0, Lcom/amap/api/col/3sl/m;->h:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->ao:Lcom/amap/api/col/3sl/aa;

    invoke-virtual {v2}, Lcom/amap/api/col/3sl/aa;->c()I

    move-result v2

    if-eq v1, v2, :cond_2

    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    const-string v2, "window"

    .line 3374
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    if-eqz v1, :cond_2

    .line 3376
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 3377
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    if-eqz v1, :cond_2

    .line 3379
    invoke-virtual {v1, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->ao:Lcom/amap/api/col/3sl/aa;

    .line 3381
    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v1, v3, v2}, Lcom/amap/api/col/3sl/aa;->a(II)V

    :cond_2
    iput p3, p0, Lcom/amap/api/col/3sl/m;->g:I

    iput p4, p0, Lcom/amap/api/col/3sl/m;->h:I

    .line 3389
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v0, v0, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, p0, Lcom/amap/api/col/3sl/m;->X:Landroid/graphics/Rect;

    .line 3392
    new-instance v1, Landroid/graphics/Rect;

    iget v2, p0, Lcom/amap/api/col/3sl/m;->g:I

    iget v3, p0, Lcom/amap/api/col/3sl/m;->h:I

    invoke-direct {v1, v0, v0, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iget v2, p0, Lcom/amap/api/col/3sl/m;->g:I

    iget v3, p0, Lcom/amap/api/col/3sl/m;->h:I

    invoke-direct {p0, p1, v1, v2, v3}, Lcom/amap/api/col/3sl/m;->a(ILandroid/graphics/Rect;II)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 3393
    sget-object p1, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v1, "create engine with frame complete"

    invoke-static {p1, v1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_3

    iget v1, p0, Lcom/amap/api/col/3sl/m;->ar:F

    .line 3397
    invoke-virtual {p1, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapZoomScale(F)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3398
    invoke-virtual {p1, p3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapWidth(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3399
    invoke-virtual {p1, p4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapHeight(I)V

    :cond_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 3402
    invoke-virtual {p1, v1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setIndoorEnable(IZ)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 3405
    invoke-virtual {p1, v1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setSimple3DEnable(IZ)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 3408
    invoke-virtual {p1, v1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setStyleChangeGradualEnable(IZ)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    const-string v0, "{\"bounds\" : [{\"x2\" : 235405312,\"x1\" : 188874751,\"y2\" : 85065727,\"y1\" : 122421247}],\"sublyr\" : [{\"type\" : 4,\"sid\" : 9000006,\"zlevel\" : 2}],\"id\" : 9006,\"minzoom\" : 6,\"update_period\" : 90,\"maxzoom\" : 20,\"cachemode\" : 2,\"url\" : \"http://mpsapi.amap.com/ws/mps/lyrdata/ugc/\"}"

    .line 3410
    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->initMapOpenLayer(Ljava/lang/String;)V

    .line 3412
    new-instance p1, Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;

    invoke-direct {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;-><init>()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 3413
    invoke-static {v0, p1}, Lcom/autonavi/base/amap/mapcore/AeUtil;->initIntersectionRes(Landroid/content/Context;Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3415
    iget-object p1, p1, Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;->mIntersectionResPath:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setVectorOverlayPath(Ljava/lang/String;)V

    .line 3418
    :cond_4
    monitor-enter p0

    const/4 p1, 0x1

    :try_start_0
    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    .line 3420
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->I:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    shr-int/lit8 v1, p3, 0x1

    .line 3424
    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorX(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    shr-int/lit8 v1, p4, 0x1

    .line 3425
    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorY(I)V

    goto :goto_0

    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget v1, p0, Lcom/amap/api/col/3sl/m;->aC:I

    add-int/lit8 v2, p3, -0x1

    .line 3427
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorX(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget v1, p0, Lcom/amap/api/col/3sl/m;->aD:I

    add-int/lit8 v2, p4, -0x1

    .line 3428
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorY(I)V

    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3431
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorY()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setProjectionCenter(III)V

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->a:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aU:Lcom/amap/api/col/3sl/m$a;

    .line 3434
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aU:Lcom/amap/api/col/3sl/m$a;

    .line 3435
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_6
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aL:Lcom/amap/api/col/3sl/m$a;

    .line 3438
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    if-eqz p1, :cond_7

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aL:Lcom/amap/api/col/3sl/m$a;

    .line 3439
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_7
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aM:Lcom/amap/api/col/3sl/m$a;

    .line 3442
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aM:Lcom/amap/api/col/3sl/m$a;

    .line 3443
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_8
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aJ:Lcom/amap/api/col/3sl/m$a;

    .line 3446
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    if-eqz p1, :cond_9

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aJ:Lcom/amap/api/col/3sl/m$a;

    .line 3447
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_9
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aN:Lcom/amap/api/col/3sl/m$a;

    .line 3451
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    if-eqz p1, :cond_a

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aN:Lcom/amap/api/col/3sl/m$a;

    .line 3452
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_a
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aX:Lcom/amap/api/col/3sl/m$a;

    .line 3455
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aX:Lcom/amap/api/col/3sl/m$a;

    .line 3456
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_b
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aO:Lcom/amap/api/col/3sl/m$a;

    .line 3459
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aO:Lcom/amap/api/col/3sl/m$a;

    .line 3460
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_c
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aP:Lcom/amap/api/col/3sl/m$a;

    .line 3463
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    if-eqz p1, :cond_d

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aP:Lcom/amap/api/col/3sl/m$a;

    .line 3464
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_d
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aQ:Lcom/amap/api/col/3sl/m$a;

    .line 3467
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    if-eqz p1, :cond_e

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aQ:Lcom/amap/api/col/3sl/m$a;

    .line 3468
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_e
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aV:Lcom/amap/api/col/3sl/m$a;

    .line 3471
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aV:Lcom/amap/api/col/3sl/m$a;

    .line 3472
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_f
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aK:Lcom/amap/api/col/3sl/m$a;

    .line 3475
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    if-eqz p1, :cond_10

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aK:Lcom/amap/api/col/3sl/m$a;

    .line 3476
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_10
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aR:Lcom/amap/api/col/3sl/m$a;

    .line 3479
    iget-boolean p1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aR:Lcom/amap/api/col/3sl/m$a;

    .line 3480
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_11
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aS:Lcom/amap/api/col/3sl/m$a;

    if-eqz p1, :cond_12

    .line 3484
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_12
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aT:Lcom/amap/api/col/3sl/m$a;

    if-eqz p1, :cond_13

    .line 3488
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/m$a;->run()V

    :cond_13
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->ag:Lcom/amap/api/maps/CustomRenderer;

    if-eqz p1, :cond_14

    .line 3492
    invoke-interface {p1, p2, p3, p4}, Lcom/amap/api/maps/CustomRenderer;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V

    :cond_14
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_15

    .line 3495
    invoke-virtual {p1}, Lcom/autonavi/extra/b;->d()V

    :cond_15
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    if-eqz p1, :cond_16

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->aW:Ljava/lang/Runnable;

    .line 3498
    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3502
    :cond_16
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->redrawInfoWindow()V

    return-void

    :catchall_0
    move-exception p1

    .line 3420
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final changeSurface(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 1

    const/4 v0, 0x1

    .line 6776
    :try_start_0
    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/amap/api/col/3sl/m;->changeSurface(ILjavax/microedition/khronos/opengles/GL10;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 6778
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 6779
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final checkMapState(Lcom/autonavi/amap/api/mapcore/IGLMapState;)V
    .locals 12

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 6839
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6842
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getLimitLatLngBounds()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    if-eqz v0, :cond_6

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6845
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getLimitIPoints()[Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    .line 6848
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v1

    .line 6849
    iget-object v4, v0, Lcom/amap/api/maps/model/LatLngBounds;->northeast:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-object v6, v0, Lcom/amap/api/maps/model/LatLngBounds;->northeast:Lcom/amap/api/maps/model/LatLng;

    iget-wide v6, v6, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v4, v5, v6, v7, v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 6851
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v4

    .line 6852
    iget-object v5, v0, Lcom/amap/api/maps/model/LatLngBounds;->southwest:Lcom/amap/api/maps/model/LatLng;

    iget-wide v5, v5, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-object v0, v0, Lcom/amap/api/maps/model/LatLngBounds;->southwest:Lcom/amap/api/maps/model/LatLng;

    iget-wide v7, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v5, v6, v7, v8, v4}, Lcom/autonavi/base/ae/gmap/GLMapState;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/autonavi/amap/mapcore/IPoint;

    aput-object v1, v0, v3

    aput-object v4, v0, v2

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6855
    invoke-virtual {v1, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setLimitIPoints([Lcom/autonavi/amap/mapcore/IPoint;)V

    move-object v1, v0

    :cond_1
    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6860
    aget-object v0, v1, v3

    iget v5, v0, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    aget-object v0, v1, v3

    iget v6, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    aget-object v0, v1, v2

    iget v7, v0, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    aget-object v0, v1, v2

    iget v8, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapWidth()I

    move-result v9

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapHeight()I

    move-result v10

    invoke-static/range {v4 .. v10}, Lcom/amap/api/col/3sl/dy;->a(Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;IIIIII)F

    move-result v0

    .line 6861
    invoke-interface {p1}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->getMapZoomer()F

    move-result v4

    iget-object v5, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6862
    invoke-virtual {v5}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isSetLimitZoomLevel()Z

    move-result v5

    if-eqz v5, :cond_4

    iget-object v5, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6864
    invoke-virtual {v5}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMaxZoomLevel()F

    move-result v5

    iget-object v6, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6865
    invoke-virtual {v6}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMinZoomLevel()F

    move-result v6

    .line 6868
    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    cmpl-float v0, v0, v5

    if-lez v0, :cond_2

    goto :goto_0

    :cond_2
    move v5, v4

    :goto_0
    cmpg-float v0, v5, v6

    if-gez v0, :cond_3

    move v0, v6

    goto :goto_1

    :cond_3
    move v0, v5

    goto :goto_1

    :cond_4
    const/4 v5, 0x0

    cmpl-float v5, v0, v5

    if-lez v5, :cond_5

    cmpg-float v5, v4, v0

    if-gez v5, :cond_5

    goto :goto_1

    :cond_5
    move v0, v4

    .line 6882
    :goto_1
    invoke-interface {p1, v0}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->setMapZoomer(F)V

    .line 6885
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v0

    .line 6886
    invoke-interface {p1, v0}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->getMapGeoCenter(Lcom/autonavi/amap/mapcore/IPoint;)V

    .line 6887
    iget v10, v0, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 6888
    iget v11, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 6891
    aget-object v4, v1, v3

    iget v4, v4, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    aget-object v5, v1, v3

    iget v5, v5, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    aget-object v6, v1, v2

    iget v6, v6, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    aget-object v1, v1, v2

    iget v7, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    iget-object v8, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-object v9, p1

    invoke-static/range {v4 .. v11}, Lcom/amap/api/col/3sl/dy;->a(IIIILcom/autonavi/amap/mapcore/interfaces/IMapConfig;Lcom/autonavi/amap/api/mapcore/IGLMapState;II)[I

    move-result-object v1

    .line 6894
    aget v3, v1, v3

    .line 6895
    aget v1, v1, v2

    int-to-double v2, v3

    int-to-double v4, v1

    .line 6897
    invoke-interface {p1, v2, v3, v4, v5}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->setMapGeoCenter(DD)V

    .line 6899
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    return-void

    :cond_6
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6902
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isSetLimitZoomLevel()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 6903
    invoke-interface {p1}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->getMapZoomer()F

    move-result v0

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6905
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMaxZoomLevel()F

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6906
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMinZoomLevel()F

    move-result v2

    .line 6907
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 6908
    invoke-interface {p1, v0}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->setMapZoomer(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_7
    return-void

    :catchall_0
    move-exception p1

    .line 6912
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_8
    :goto_2
    return-void
.end method

.method public final checkZoomLevel(F)F
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1486
    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/dy;->a(Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;F)F

    move-result p1

    return p1
.end method

.method public final clear()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 4313
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->clear(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "AMapDelegateImp"

    const-string v2, "clear"

    .line 4315
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 4316
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 4317
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final clear(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4324
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->hideInfoWindow()V

    const-string v0, ""

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    .line 4330
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/cm;->d()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    .line 4331
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cm;->e()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 4333
    :cond_0
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/cm;->f()V

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 4337
    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->clear([Ljava/lang/String;)V

    .line 4343
    new-instance p1, Lcom/amap/api/col/3sl/m$20;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3sl/m$20;-><init>(Lcom/amap/api/col/3sl/m;)V

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    .line 4353
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "clear"

    .line 4355
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 4360
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 4361
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final clearTileCache()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 1412
    invoke-interface {v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->clearTileCache()V

    return-void
.end method

.method public final createGLOverlay(I)J
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 6242
    invoke-virtual {v0, v1, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->createOverlay(II)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method public final createId(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 6663
    invoke-interface {v0, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final createOverlayTexture(ILandroid/graphics/Bitmap;)I
    .locals 2

    const/4 v0, -0x1

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v1, :cond_1

    if-nez p2, :cond_0

    return v0

    .line 6339
    :cond_0
    invoke-virtual {v1, p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->createOverlayTexture(ILandroid/graphics/Bitmap;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 6342
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_1
    return v0
.end method

.method public final declared-synchronized createSurface(ILjavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 3

    monitor-enter p0

    .line 3293
    :try_start_0
    sget-object p1, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v0, "createSurface"

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3294
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/m;->aI:J

    iget p1, p0, Lcom/amap/api/col/3sl/m;->Y:I

    const/4 v0, 0x3

    if-eq p1, v0, :cond_1

    const/4 v0, 0x6

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 3298
    invoke-interface {p1}, Lcom/amap/api/col/3sl/ej;->d()Lcom/amap/api/col/3sl/ee;

    move-result-object p1

    sget v0, Lcom/amap/api/col/3sl/ee;->a:I

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/ee;->a(I)V

    goto :goto_1

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 3296
    invoke-interface {p1}, Lcom/amap/api/col/3sl/ej;->d()Lcom/amap/api/col/3sl/ee;

    move-result-object p1

    sget v0, Lcom/amap/api/col/3sl/ee;->b:I

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/ee;->a(I)V

    :goto_1
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    .line 3302
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/m;->g:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    .line 3303
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/m;->h:I

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->az:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 3307
    invoke-static {p1}, Lcom/autonavi/base/amap/mapcore/AeUtil;->loadLib(Landroid/content/Context;)Z

    .line 3308
    sget-object p1, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v0, "load lib complete"

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 3310
    invoke-static {p1}, Lcom/autonavi/base/amap/mapcore/AeUtil;->initCrashHandle(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 3312
    invoke-static {p1}, Lcom/autonavi/base/amap/mapcore/AeUtil;->initResource(Landroid/content/Context;)Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;

    move-result-object p1

    .line 3313
    sget-object v0, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v1, "load res complete"

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3316
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->createAMapInstance(Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;)Z

    .line 3317
    sget-object p1, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v0, "create engine complete"

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3322
    new-instance p1, Lcom/amap/api/col/3sl/cr;

    invoke-direct {p1}, Lcom/amap/api/col/3sl/cr;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->aF:Lcom/amap/api/col/3sl/cr;

    .line 3323
    sget-object p1, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v0, "init shader complete"

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_2

    .line 3326
    invoke-virtual {p1}, Lcom/autonavi/extra/b;->i()V

    :cond_2
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    const/16 p1, 0x1f01

    .line 3332
    invoke-interface {p2, p1}, Ljavax/microedition/khronos/opengles/GL10;->glGetString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->l:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p1

    .line 3334
    :try_start_2
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    const-string v0, "AMapDElegateImp"

    const-string v1, "createSurface"

    .line 3335
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 3336
    sget-object v0, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createSurface failed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ea;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 3337
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "init failed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/dv;->b(Landroid/content/Context;Ljava/lang/String;)V

    :goto_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 3340
    invoke-static {}, Lcom/amap/api/col/3sl/dy;->a()Lcom/amap/api/col/3sl/it;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/iq;->a(Landroid/content/Context;Lcom/amap/api/col/3sl/it;)Lcom/amap/api/col/3sl/ir;

    move-result-object p1

    .line 3341
    iget-object p1, p1, Lcom/amap/api/col/3sl/ir;->a:Lcom/amap/api/col/3sl/iq$c;

    sget-object v0, Lcom/amap/api/col/3sl/iq$c;->a:Lcom/amap/api/col/3sl/iq$c;

    if-ne p1, v0, :cond_3

    .line 3342
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->n()V

    .line 3346
    :cond_3
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isTerrainEnable()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->ac:Lcom/amap/api/col/3sl/w;

    if-nez p1, :cond_4

    .line 3348
    new-instance p1, Lcom/amap/api/col/3sl/w;

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {p1, v0, p0}, Lcom/amap/api/col/3sl/w;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->ac:Lcom/amap/api/col/3sl/w;

    const-wide/16 v0, 0x0

    .line 3349
    invoke-virtual {p1, v0, v1}, Lcom/amap/api/col/3sl/w;->a(J)V

    :cond_4
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->ag:Lcom/amap/api/maps/CustomRenderer;

    if-eqz p1, :cond_5

    .line 3354
    invoke-interface {p1, p2, p3}, Lcom/amap/api/maps/CustomRenderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    :cond_5
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_6

    .line 3357
    invoke-virtual {p1}, Lcom/autonavi/extra/b;->c()V

    :cond_6
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 3359
    invoke-interface {p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->onCreateAMapInstance()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 3360
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final createSurface(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 2

    .line 6788
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3sl/m;->am:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 6790
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 6791
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :goto_0
    const/4 v0, 0x1

    .line 6794
    :try_start_1
    invoke-virtual {p0, v0, p1, p2}, Lcom/amap/api/col/3sl/m;->createSurface(ILjavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    :catchall_1
    move-exception p1

    .line 6796
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 6797
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final destroy()V
    .locals 5

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    .line 5811
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 5813
    sget-object v0, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v1, "destroy map"

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->L:Lcom/amap/api/maps/LocationSource;

    if-eqz v0, :cond_0

    .line 5818
    invoke-interface {v0}, Lcom/amap/api/maps/LocationSource;->deactivate()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->L:Lcom/amap/api/maps/LocationSource;

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->aE:Lcom/amap/api/col/3sl/m$b;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v1, :cond_1

    .line 5825
    invoke-virtual {v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->renderPause()V

    .line 5828
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->h()V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->aa:Ljava/lang/Thread;

    if-eqz v1, :cond_2

    .line 5831
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->aa:Ljava/lang/Thread;

    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->ab:Ljava/lang/Thread;

    if-eqz v1, :cond_3

    .line 5836
    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->ab:Ljava/lang/Thread;

    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->ac:Lcom/amap/api/col/3sl/w;

    if-eqz v1, :cond_4

    .line 5841
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/w;->a()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->ac:Lcom/amap/api/col/3sl/w;

    :cond_4
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->ak:Lcom/amap/api/col/3sl/ct;

    if-eqz v1, :cond_5

    .line 5846
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/ct;->a()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->ak:Lcom/amap/api/col/3sl/ct;

    :cond_5
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->al:Lcom/amap/api/col/3sl/cv;

    if-eqz v1, :cond_6

    .line 5850
    invoke-virtual {v1, v0}, Lcom/amap/api/col/3sl/cv;->a(Lcom/amap/api/col/3sl/cv$a;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->al:Lcom/amap/api/col/3sl/cv;

    .line 5851
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/cv;->a()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->al:Lcom/amap/api/col/3sl/cv;

    .line 5858
    :cond_6
    invoke-static {}, Lcom/amap/api/col/3sl/dm;->b()V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v1, :cond_7

    .line 5861
    invoke-virtual {v1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setMapListener(Lcom/autonavi/base/amap/mapcore/interfaces/IAMapListener;)V

    .line 5863
    new-instance v1, Lcom/amap/api/col/3sl/m$35;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/m$35;-><init>(Lcom/amap/api/col/3sl/m;)V

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_7

    add-int/lit8 v2, v1, 0x1

    const/16 v3, 0x32

    if-ge v1, v3, :cond_7

    const-wide/16 v3, 0x14

    .line 5883
    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 5885
    :try_start_2
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :goto_1
    move v1, v2

    goto :goto_0

    :cond_7
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v1, :cond_8

    .line 5894
    :try_start_3
    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->onDetachedGLThread()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catch_1
    move-exception v1

    .line 5896
    :try_start_4
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 5897
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_8
    :goto_2
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v1, :cond_9

    .line 5903
    invoke-interface {v1}, Lcom/amap/api/col/3sl/ej;->g()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    :cond_9
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    if-eqz v1, :cond_a

    .line 5908
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/cm;->c()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    :cond_a
    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->L:Lcom/amap/api/maps/LocationSource;

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->t:Lcom/amap/api/col/3sl/q;

    .line 5914
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->q()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->Z:Lcom/amap/api/maps/model/MyTrafficStyle;

    .line 5918
    invoke-static {}, Lcom/amap/api/col/3sl/ea;->a()V

    .line 5919
    invoke-static {}, Lcom/amap/api/col/3sl/jx;->b()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "AMapDelegateImp"

    const-string v2, "destroy"

    .line 5925
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 5930
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 5931
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final destroySurface(I)V
    .locals 1

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aA:Ljava/util/concurrent/locks/Lock;

    .line 3507
    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->lock()V

    :try_start_0
    iget-boolean p1, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz p1, :cond_3

    .line 3511
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    sget-object p1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    .line 3514
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->r()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_2

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 3520
    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getOverlayBundle(I)Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;

    move-result-object p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 3521
    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getOverlayBundle(I)Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;->removeAll(Z)V

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3523
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->destroyAMapEngine()V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget p1, p0, Lcom/amap/api/col/3sl/m;->bd:I

    if-lez p1, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 3526
    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/dv;->a(Landroid/content/Context;I)V

    .line 3528
    :cond_1
    sget-object p1, Lcom/amap/api/col/3sl/dz;->c:Ljava/lang/String;

    const-string v0, "destroy engine complete"

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/ea;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_3

    .line 3532
    invoke-virtual {p1}, Lcom/autonavi/extra/b;->f()V

    :cond_3
    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->az:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aA:Ljava/util/concurrent/locks/Lock;

    .line 3542
    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    .line 3540
    :try_start_1
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aA:Ljava/util/concurrent/locks/Lock;

    .line 3542
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 3543
    goto :goto_2

    :goto_1
    throw p1

    :goto_2
    goto :goto_1
.end method

.method public final drawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 2

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2541
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 2546
    :cond_0
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object p1

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne p1, v0, :cond_1

    return-void

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_2

    .line 2550
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isMapEnable()Z

    move-result p1

    if-nez p1, :cond_2

    const/16 p1, 0x4100

    .line 2552
    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    return-void

    :cond_2
    iget p1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 2555
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->a(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 2557
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->renderAMap()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 2558
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->pushRendererState()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    const/16 v0, 0x1e

    .line 2560
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aH:Lcom/amap/api/col/3sl/l;

    if-eqz p1, :cond_3

    .line 2563
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/l;->a()V

    .line 2567
    :cond_3
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->i()V

    .line 2568
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->k()V

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/m;->ay:Z

    if-nez p1, :cond_4

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->ay:Z

    :cond_4
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 2577
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->popRendererState()V

    .line 2580
    invoke-static {}, Lcom/amap/api/col/3sl/dp;->a()Z

    move-result p1

    if-eqz p1, :cond_9

    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    .line 2582
    instance-of p1, p1, Lcom/amap/api/col/3sl/p;

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->d:Lcom/amap/api/col/3sl/dp;

    if-nez p1, :cond_5

    .line 2584
    new-instance p1, Lcom/amap/api/col/3sl/dp;

    invoke-direct {p1}, Lcom/amap/api/col/3sl/dp;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->d:Lcom/amap/api/col/3sl/dp;

    :cond_5
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->d:Lcom/amap/api/col/3sl/dp;

    .line 2586
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/dp;->e()V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->d:Lcom/amap/api/col/3sl/dp;

    .line 2587
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/dp;->f()Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->d:Lcom/amap/api/col/3sl/dp;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/dp;->d()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    .line 2588
    check-cast p1, Lcom/amap/api/col/3sl/p;

    invoke-virtual {p1}, Lcom/amap/api/col/3sl/p;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->d:Lcom/amap/api/col/3sl/dp;

    .line 2589
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/dp;->a(Landroid/graphics/Bitmap;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 2592
    invoke-static {}, Lcom/amap/api/col/3sl/dp;->b()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 2594
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->removecache()V

    .line 2597
    :cond_6
    invoke-static {}, Lcom/amap/api/col/3sl/dp;->c()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 2599
    invoke-static {}, Lcom/amap/api/col/3sl/dp;->g()V

    .line 2602
    :cond_7
    sget-object p1, Lcom/amap/api/col/3sl/dz;->g:Ljava/lang/String;

    const-string v0, "pure screen: found pure check"

    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/ea;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_8
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "PureScreenCheckTool.checkBlackScreen"

    .line 2608
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :goto_0
    return-void
.end method

.method public final geo2Latlng(IILcom/autonavi/amap/mapcore/DPoint;)V
    .locals 3

    int-to-long v0, p1

    int-to-long p1, p2

    const/16 v2, 0x14

    .line 1504
    invoke-static {v0, v1, p1, p2, v2}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->pixelsToLatLong(JJI)Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 1505
    iget-wide v0, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    iput-wide v0, p3, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    .line 1506
    iget-wide v0, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iput-wide v0, p3, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    .line 1507
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    return-void
.end method

.method public final geo2Map(IILcom/autonavi/base/amap/mapcore/FPoint;)V
    .locals 4

    int-to-double v0, p1

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1498
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr v0, v2

    double-to-int p1, v0

    int-to-float p1, p1

    iput p1, p3, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    int-to-double p1, p2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1499
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v0

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    sub-double/2addr p1, v0

    double-to-int p1, p1

    int-to-float p1, p1

    iput p1, p3, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    return-void
.end method

.method public final getAMapExtraInterfaceManager()Lcom/autonavi/extra/b;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    return-object v0
.end method

.method public final getAMapProjection()Lcom/amap/api/maps/Projection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4905
    new-instance v0, Lcom/amap/api/maps/Projection;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->y:Lcom/autonavi/base/amap/api/mapcore/IProjectionDelegate;

    invoke-direct {v0, v1}, Lcom/amap/api/maps/Projection;-><init>(Lcom/autonavi/amap/mapcore/interfaces/IProjection;)V

    return-object v0
.end method

.method public final getAMapUiSettings()Lcom/amap/api/maps/UiSettings;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->x:Lcom/amap/api/maps/UiSettings;

    if-nez v0, :cond_0

    .line 4898
    new-instance v0, Lcom/amap/api/maps/UiSettings;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    invoke-direct {v0, v1}, Lcom/amap/api/maps/UiSettings;-><init>(Lcom/autonavi/amap/mapcore/interfaces/IUiSettings;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->x:Lcom/amap/api/maps/UiSettings;

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->x:Lcom/amap/api/maps/UiSettings;

    return-object v0
.end method

.method public final getCamerInfo()Lcom/amap/api/maps/model/AMapCameraInfo;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getCameraAngle()F
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 5674
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->getCameraDegree(I)F

    move-result v0

    return v0
.end method

.method public final getCameraDegree(I)F
    .locals 0

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_0

    .line 2860
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSC()F

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->I:Z

    .line 3679
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->getCameraPositionPrj(Z)Lcom/amap/api/maps/model/CameraPosition;

    move-result-object v0

    return-object v0
.end method

.method public final getCameraPositionPrj(Z)Lcom/amap/api/maps/model/CameraPosition;
    .locals 9

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m;->H:Z

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v1, :cond_2

    if-eqz p1, :cond_1

    .line 1981
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1982
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorY()I

    move-result v2

    invoke-virtual {p0, v1, v2, p1}, Lcom/amap/api/col/3sl/m;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 1983
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v6, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    const/4 v8, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/amap/api/maps/model/LatLng;-><init>(DDZ)V

    .line 1986
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    goto :goto_0

    .line 1988
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->g()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    .line 1990
    :goto_0
    invoke-static {}, Lcom/amap/api/maps/model/CameraPosition;->builder()Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->target(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1991
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSR()F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->bearing(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1992
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSC()F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->tilt(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1993
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->zoom(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->build()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object p1

    return-object p1

    .line 1995
    :cond_2
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1996
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v1

    double-to-int v1, v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v2

    double-to-int v2, v2

    invoke-virtual {p0, v1, v2, p1}, Lcom/amap/api/col/3sl/m;->geo2Latlng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 1997
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v4, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 2000
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    .line 2001
    invoke-static {}, Lcom/amap/api/maps/model/CameraPosition;->builder()Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->target(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2002
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSR()F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->bearing(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2003
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSC()F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->tilt(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2004
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->zoom(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->build()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 2007
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-object v0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    return-object v0
.end method

.method public final getCurrentWorldVectorMapStyle()Ljava/lang/String;
    .locals 3

    const-string v0, ""

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    if-eqz v1, :cond_0

    .line 5143
    invoke-virtual {v1}, Lcom/autonavi/extra/b;->j()Ljava/lang/Object;

    move-result-object v1

    .line 5144
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 5145
    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 5149
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-object v0
.end method

.method public final getCustomStyleManager()Lcom/amap/api/col/3sl/l;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aH:Lcom/amap/api/col/3sl/l;

    return-object v0
.end method

.method public final getEngineIDWithGestureInfo(Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;)I
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 3633
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getEngineIDWithGestureInfo(Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;)I

    move-result p1

    return p1

    :cond_0
    iget p1, p0, Lcom/amap/api/col/3sl/m;->F:I

    return p1
.end method

.method public final getFinalMatrix()[F
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 6655
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMvpMatrix()[F

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->m:[F

    return-object v0
.end method

.method public final getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    return-object v0
.end method

.method public final getGLMapView()Landroid/view/View;
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    .line 2046
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    .line 2047
    check-cast v0, Landroid/view/View;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getGeoCenter(ILcom/autonavi/amap/mapcore/IPoint;)V
    .locals 2

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_0

    .line 2847
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v0

    double-to-int p1, v0

    iput p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2848
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v0

    double-to-int p1, v0

    iput p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    :cond_0
    return-void
.end method

.method public final getGlOverlayLayer()Lcom/amap/api/maps/interfaces/IGlOverlayLayer;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    return-object v0
.end method

.method public final getGlOverlayMgrPtr()J
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 6251
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getGlOverlayMgrPtr(I)J

    move-result-wide v0

    goto :goto_0

    :cond_0
    const-wide/16 v0, 0x0

    :goto_0
    return-wide v0
.end method

.method public final getInfoWindowAnimationManager()Lcom/amap/api/maps/InfoWindowAnimationManager;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getInfoWindowDelegate()Lcom/amap/api/col/3sl/aw;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->w:Lcom/amap/api/col/3sl/aw;

    return-object v0
.end method

.method public final getLatLng2Map(DDLcom/autonavi/base/amap/mapcore/FPoint;)V
    .locals 7

    .line 1584
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v6

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, v6

    .line 1585
    invoke-virtual/range {v0 .. v5}, Lcom/amap/api/col/3sl/m;->latlon2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 1586
    iget p1, v6, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget p2, v6, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    invoke-virtual {p0, p1, p2, p5}, Lcom/amap/api/col/3sl/m;->geo2Map(IILcom/autonavi/base/amap/mapcore/FPoint;)V

    .line 1587
    invoke-virtual {v6}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    return-void
.end method

.method public final getLatLng2Pixel(DDLcom/autonavi/amap/mapcore/IPoint;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1637
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_2

    const/16 v0, 0x14

    .line 1644
    :try_start_0
    invoke-static {p1, p2, p3, p4, v0}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->latLongToPixels(DDI)Landroid/graphics/Point;

    move-result-object p1

    .line 1645
    invoke-static {}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain()Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object p2

    .line 1646
    iget p3, p1, Landroid/graphics/Point;->x:I

    iget p4, p1, Landroid/graphics/Point;->y:I

    invoke-direct {p0, p3, p4, p2}, Lcom/amap/api/col/3sl/m;->a(IILcom/autonavi/base/amap/mapcore/FPoint;)V

    .line 1649
    iget p3, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    const p4, -0x39e3c000    # -10000.0f

    cmpl-float p3, p3, p4

    if-nez p3, :cond_1

    iget p3, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    cmpl-float p3, p3, p4

    if-nez p3, :cond_1

    iget-object p3, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget p4, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 1650
    invoke-virtual {p3, p4}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNewMapState(I)Lcom/autonavi/amap/api/mapcore/IGLMapState;

    move-result-object p3

    check-cast p3, Lcom/autonavi/base/ae/gmap/GLMapState;

    const/4 p4, 0x0

    .line 1651
    invoke-virtual {p3, p4}, Lcom/autonavi/base/ae/gmap/GLMapState;->setCameraDegree(F)V

    .line 1652
    invoke-virtual {p3}, Lcom/autonavi/base/ae/gmap/GLMapState;->recalculate()V

    .line 1653
    iget p4, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p3, p4, p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapState;->p20ToScreenPoint(IILcom/autonavi/base/amap/mapcore/FPoint;)V

    .line 1654
    invoke-virtual {p3}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V

    .line 1656
    :cond_1
    iget p1, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    float-to-int p1, p1

    iput p1, p5, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 1657
    iget p1, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    float-to-int p1, p1

    iput p1, p5, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 1660
    invoke-virtual {p2}, Lcom/autonavi/base/amap/mapcore/FPoint;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 1662
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    return-void
.end method

.method public final getLatLngRect([Lcom/autonavi/amap/mapcore/DPoint;)V
    .locals 7

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6818
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getGeoRectangle()Lcom/autonavi/base/amap/mapcore/Rectangle;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 6820
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/Rectangle;->getClipRect()[Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    .line 6823
    aget-object v2, v0, v1

    iget v2, v2, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-long v2, v2

    aget-object v4, v0, v1

    iget v4, v4, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-long v4, v4

    aget-object v6, p1, v1

    invoke-static {v2, v3, v4, v5, v6}, Lcom/autonavi/base/ae/gmap/GLMapState;->geo2LonLat(JJLcom/autonavi/amap/mapcore/DPoint;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 6827
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final getLogoMarginRate(I)F
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 2119
    invoke-interface {v0, p1}, Lcom/amap/api/col/3sl/ej;->a(I)F

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final getLogoPosition()I
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    .line 2087
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ah;->getLogoPosition()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "AMapDelegateImp"

    const-string v2, "getLogoPosition"

    .line 2089
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2090
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public final getMainHandler()Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    return-object v0
.end method

.method public final getMapAngle(I)F
    .locals 0

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_0

    .line 2839
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSR()F

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final getMapBounds(Lcom/amap/api/maps/model/LatLng;FFF)Lcom/amap/api/maps/model/LatLngBounds;
    .locals 23

    move-object/from16 v6, p0

    move-object/from16 v0, p1

    .line 1759
    invoke-virtual/range {p0 .. p0}, Lcom/amap/api/col/3sl/m;->getMapWidth()I

    move-result v7

    .line 1760
    invoke-virtual/range {p0 .. p0}, Lcom/amap/api/col/3sl/m;->getMapHeight()I

    move-result v8

    if-lez v7, :cond_2

    if-lez v8, :cond_2

    iget-object v1, v6, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1761
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object v1, v6, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    move/from16 v2, p2

    .line 1765
    invoke-static {v1, v2}, Lcom/amap/api/col/3sl/dy;->a(Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;F)F

    move-result v9

    .line 1767
    new-instance v10, Lcom/autonavi/base/ae/gmap/GLMapState;

    iget v1, v6, Lcom/amap/api/col/3sl/m;->F:I

    iget-object v2, v6, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeInstance()J

    move-result-wide v2

    invoke-direct {v10, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapState;-><init>(IJ)V

    if-eqz v0, :cond_1

    .line 1769
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v11

    .line 1770
    iget-wide v1, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v3, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    move-object/from16 v0, p0

    move-object v5, v11

    invoke-virtual/range {v0 .. v5}, Lcom/amap/api/col/3sl/m;->latlon2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    move/from16 v0, p4

    .line 1771
    invoke-virtual {v10, v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->setCameraDegree(F)V

    move/from16 v0, p3

    .line 1772
    invoke-virtual {v10, v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapAngle(F)V

    .line 1773
    iget v0, v11, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-double v0, v0

    iget v2, v11, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-double v2, v2

    invoke-virtual {v10, v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapGeoCenter(DD)V

    .line 1774
    invoke-virtual {v10, v9}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapZoomer(F)V

    .line 1775
    invoke-virtual {v10}, Lcom/autonavi/base/ae/gmap/GLMapState;->recalculate()V

    .line 1778
    invoke-virtual {v11}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    .line 1780
    :cond_1
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    const/4 v1, 0x0

    .line 1781
    invoke-direct {v6, v10, v1, v1, v0}, Lcom/amap/api/col/3sl/m;->a(Lcom/autonavi/base/ae/gmap/GLMapState;IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 1782
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v12, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v14, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    const/16 v16, 0x0

    move-object v11, v1

    invoke-direct/range {v11 .. v16}, Lcom/amap/api/maps/model/LatLng;-><init>(DDZ)V

    .line 1783
    invoke-direct {v6, v10, v7, v8, v0}, Lcom/amap/api/col/3sl/m;->a(Lcom/autonavi/base/ae/gmap/GLMapState;IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 1784
    new-instance v2, Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v7, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    const/16 v22, 0x0

    move-object/from16 v17, v2

    move-wide/from16 v18, v3

    move-wide/from16 v20, v7

    invoke-direct/range {v17 .. v22}, Lcom/amap/api/maps/model/LatLng;-><init>(DDZ)V

    .line 1786
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    .line 1787
    invoke-virtual {v10}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V

    .line 1788
    invoke-static {}, Lcom/amap/api/maps/model/LatLngBounds;->builder()Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v0

    .line 1789
    invoke-virtual {v0}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    return-object v0

    :cond_2
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    return-object v0
.end method

.method public final getMapContentApprovalNumber()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_1

    .line 5036
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 5038
    invoke-static {v0}, Lcom/amap/api/col/3sl/dv;->d(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    const-string v1, "mc"

    const-string v2, ""

    const-string v3, "approval_number"

    .line 5040
    invoke-static {v0, v3, v1, v2}, Lcom/amap/api/col/3sl/do;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5041
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const-string v0, "GS (2023)551\u53f7 | GS (2023)2175\u53f7"

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getMapHeight()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/m;->h:I

    return v0
.end method

.method public final getMapPrintScreen(Lcom/amap/api/maps/AMap$onMapPrintScreenListener;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 5172
    const-class v1, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    const/16 p1, 0x14

    iput p1, p0, Lcom/amap/api/col/3sl/m;->U:I

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->V:Z

    .line 5175
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5177
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final getMapProjection()Lcom/autonavi/base/ae/gmap/GLMapState;
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 1419
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getMapState(I)Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getMapScreenMarkers()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/Marker;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4672
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapHeight()I

    move-result v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/dy;->a(II)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4673
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4676
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4677
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 4680
    invoke-interface {v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getMapScreenMarkers()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final getMapScreenShot(Lcom/amap/api/maps/AMap$OnMapScreenShotListener;Z)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 5184
    const-class v1, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    const/16 p1, 0x14

    iput p1, p0, Lcom/amap/api/col/3sl/m;->U:I

    iput-boolean p2, p0, Lcom/amap/api/col/3sl/m;->V:Z

    .line 5187
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5189
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final getMapTextZIndex()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget v0, p0, Lcom/amap/api/col/3sl/m;->af:I

    return v0
.end method

.method public final getMapType()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget v0, p0, Lcom/amap/api/col/3sl/m;->Y:I

    return v0
.end method

.method public final getMapWidth()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/m;->g:I

    return v0
.end method

.method public final getMapZoomScale()F
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/m;->ar:F

    return v0
.end method

.method public final getMaskLayerType()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/m;->ah:I

    return v0
.end method

.method public final getMaxZoomLevel()F
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 3686
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMaxZoomLevel()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 3689
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_0
    const/high16 v0, 0x41a00000    # 20.0f

    return v0
.end method

.method public final getMinZoomLevel()F
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 3699
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMinZoomLevel()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 3702
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_0
    const/high16 v0, 0x40400000    # 3.0f

    return v0
.end method

.method public final getMyLocation()Landroid/location/Location;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->L:Lcom/amap/api/maps/LocationSource;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->t:Lcom/amap/api/col/3sl/q;

    .line 4854
    iget-object v0, v0, Lcom/amap/api/col/3sl/q;->a:Landroid/location/Location;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getMyLocationStyle()Lcom/amap/api/maps/model/MyLocationStyle;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    if-eqz v0, :cond_0

    .line 6447
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cm;->a()Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getNativeEngineID()I
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    return v0
.end method

.method public final getNativeMapController()J
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 7051
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeMapController(I)J

    move-result-wide v0

    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final getOnCameraChangeListener()Lcom/amap/api/maps/AMap$OnCameraChangeListener;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 1533
    const-class v2, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_1

    .line 1534
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1537
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    :cond_1
    :goto_0
    return-object v0
.end method

.method public final getPixel2Geo(IILcom/autonavi/amap/mapcore/IPoint;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1669
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 1673
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getMapState(I)Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1675
    invoke-virtual {v0, p1, p2, p3}, Lcom/autonavi/base/ae/gmap/GLMapState;->screenToP20Point(IILandroid/graphics/Point;)V

    :cond_1
    return-void
.end method

.method public final getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1592
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 1597
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getMapState(I)Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1599
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v1

    .line 1600
    invoke-virtual {v0, p1, p2, v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->screenToP20Point(IILandroid/graphics/Point;)V

    .line 1602
    iget p1, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-long p1, p1

    iget v0, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-long v2, v0

    const/16 v0, 0x14

    invoke-static {p1, p2, v2, v3, v0}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->pixelsToLatLong(JJI)Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 1603
    iget-wide v2, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    iput-wide v2, p3, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    .line 1604
    iget-wide v2, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iput-wide v2, p3, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    .line 1606
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    .line 1608
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    :cond_1
    return-void
.end method

.method public final getPreciseLevel(I)F
    .locals 0

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_0

    .line 1153
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final getProjection()Lcom/autonavi/base/amap/api/mapcore/IProjectionDelegate;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->y:Lcom/autonavi/base/amap/api/mapcore/IProjectionDelegate;

    return-object v0
.end method

.method public final getProjectionMatrix()[F
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 6686
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getProjectionMatrix()[F

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->o:[F

    return-object v0
.end method

.method public final getRect()Landroid/graphics/Rect;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->X:Landroid/graphics/Rect;

    return-object v0
.end method

.method public final getRenderMode()I
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    .line 3026
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->getRenderMode()I

    move-result v0

    return v0
.end method

.method public final getSX()I
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 7043
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v0

    double-to-int v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public final getSY()I
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 7034
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v0

    double-to-int v0, v0

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    :goto_0
    return v0
.end method

.method public final getSatelliteImageApprovalNumber()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 5053
    invoke-static {v0}, Lcom/amap/api/col/3sl/dv;->e(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    const-string v1, "si"

    const-string v2, ""

    const-string v3, "approval_number"

    .line 5054
    invoke-static {v0, v3, v1, v2}, Lcom/amap/api/col/3sl/do;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5055
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const-string v0, "GS (2023)4047\u53f7"

    return-object v0
.end method

.method public final getScalePerPixel()F
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5196
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object v0

    iget-object v0, v0, Lcom/amap/api/maps/model/CameraPosition;->target:Lcom/amap/api/maps/model/LatLng;

    .line 5197
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getZoomLevel()F

    move-result v1

    .line 5198
    iget-wide v2, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double v2, v2, v4

    const-wide v6, 0x4066800000000000L    # 180.0

    div-double/2addr v2, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    const-wide/high16 v6, 0x4000000000000000L    # 2.0

    mul-double v2, v2, v6

    mul-double v2, v2, v4

    const-wide v4, 0x415854a640000000L    # 6378137.0

    mul-double v2, v2, v4

    float-to-double v0, v1

    .line 5199
    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide/high16 v4, 0x4070000000000000L    # 256.0

    mul-double v0, v0, v4

    div-double/2addr v2, v0

    double-to-float v0, v2

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapZoomScale()F

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    mul-float v0, v0, v1

    return v0

    :catchall_0
    move-exception v0

    const-string v1, "AMapDelegateImp"

    const-string v2, "getScalePerPixel"

    .line 5201
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 5202
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 5203
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public final getSkyHeight()F
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 5679
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSkyHeight()F

    move-result v0

    return v0
.end method

.method public final getTerrainApprovalNumber()Ljava/lang/String;
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 5064
    invoke-static {v0}, Lcom/amap/api/col/3sl/dv;->f(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    const-string v1, "te"

    const-string v2, ""

    const-string v3, "approval_number"

    .line 5065
    invoke-static {v0, v3, v1, v2}, Lcom/amap/api/col/3sl/do;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5066
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const-string v0, "GS(2021)6352\u53f7"

    return-object v0
.end method

.method public final getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    return-object v0
.end method

.method public final getUnitLengthByZoom(I)F
    .locals 4

    .line 7007
    new-instance v0, Lcom/autonavi/base/ae/gmap/GLMapState;

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeInstance()J

    move-result-wide v2

    invoke-direct {v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapState;-><init>(IJ)V

    int-to-float p1, p1

    .line 7008
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapZoomer(F)V

    .line 7009
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->recalculate()V

    const/4 p1, 0x1

    .line 7010
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapState;->getGLUnitWithWin(I)F

    move-result p1

    .line 7011
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V

    return p1
.end method

.method public final getView()Landroid/view/View;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 5695
    invoke-interface {v0}, Lcom/amap/api/col/3sl/ej;->j()Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getViewMatrix()[F
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 6678
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getViewMatrix()[F

    move-result-object v0

    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->n:[F

    return-object v0
.end method

.method public final getWaterMarkerPositon()Landroid/graphics/Point;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 2039
    invoke-interface {v0}, Lcom/amap/api/col/3sl/ej;->a()Landroid/graphics/Point;

    move-result-object v0

    return-object v0

    .line 2041
    :cond_0
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    return-object v0
.end method

.method public final getWorldVectorMapLanguage()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aZ:Ljava/lang/String;

    return-object v0
.end method

.method public final getWorldVectorMapStyle()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->ba:Ljava/lang/String;

    return-object v0
.end method

.method public final getZoomLevel()F
    .locals 1

    .line 1512
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->c()F

    move-result v0

    return v0
.end method

.method public final getZoomToSpanLevel(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)F
    .locals 8

    .line 5403
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5404
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    .line 5405
    new-instance v1, Lcom/amap/api/maps/model/LatLngBounds$Builder;

    invoke-direct {v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;-><init>()V

    invoke-virtual {v1, p1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object p1

    invoke-virtual {p1, p2}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 5407
    invoke-virtual {p1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v5

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapWidth()I

    move-result v6

    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getMapHeight()I

    move-result v7

    .line 5406
    invoke-static/range {v0 .. v7}, Lcom/amap/api/col/3sl/dy;->a(Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;IIIILcom/amap/api/maps/model/LatLngBounds;II)Landroid/util/Pair;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 5409
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1

    .line 5411
    :cond_0
    new-instance p1, Lcom/autonavi/base/ae/gmap/GLMapState;

    iget p2, p0, Lcom/amap/api/col/3sl/m;->F:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeInstance()J

    move-result-wide v0

    invoke-direct {p1, p2, v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapState;-><init>(IJ)V

    .line 5412
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapZoomer()F

    move-result p2

    .line 5413
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V

    return p2

    .line 5417
    :cond_1
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 5420
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return p1
.end method

.method public final hideBuildings(Ljava/util/List;)I
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/amap/api/maps/model/LatLng;",
            ">;)I"
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 7264
    :cond_0
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v2, Lcom/amap/api/col/3sl/m$39;

    invoke-direct {v2, p0, p1}, Lcom/amap/api/col/3sl/m$39;-><init>(Lcom/amap/api/col/3sl/m;Ljava/util/List;)V

    invoke-direct {v0, v2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 7271
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    .line 7274
    :try_start_0
    invoke-virtual {v0}, Ljava/util/concurrent/FutureTask;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1
    :try_end_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    return p1

    :catch_0
    move-exception p1

    .line 7278
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 7276
    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    :goto_0
    return v1
.end method

.method public final hideInfoWindow()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->w:Lcom/amap/api/col/3sl/aw;

    if-eqz v0, :cond_0

    .line 1578
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/aw;->c()V

    :cond_0
    return-void
.end method

.method public final isIndoorEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 4486
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isIndoorEnable()Z

    move-result v0

    return v0
.end method

.method public final isLockMapAngle(I)Z
    .locals 0

    .line 1260
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->g(I)Z

    move-result p1

    return p1
.end method

.method public final isLockMapCameraDegree(I)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public final isMaploaded()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->J:Z

    return v0
.end method

.method public final isMyLocationEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->E:Z

    return v0
.end method

.method public final isTouchPoiEnable()Z
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 7025
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isTouchPoiEnable()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public final isTrafficEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 4439
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isTrafficEnabled()Z

    move-result v0

    return v0
.end method

.method public final isUseAnchor()Z
    .locals 1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->I:Z

    return v0
.end method

.method public final latlon2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V
    .locals 1

    const/16 v0, 0x14

    .line 1491
    invoke-static {p1, p2, p3, p4, v0}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->latLongToPixels(DDI)Landroid/graphics/Point;

    move-result-object p1

    .line 1492
    iget p2, p1, Landroid/graphics/Point;->x:I

    iput p2, p5, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 1493
    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, p5, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    return-void
.end method

.method public final loadWorldVectorMap(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 7313
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAbroadEnable(Z)V

    :cond_0
    return-void
.end method

.method public final map2Geo(FFLcom/autonavi/amap/mapcore/IPoint;)V
    .locals 4

    float-to-double v0, p1

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1958
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v2

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr v0, v2

    double-to-int p1, v0

    iput p1, p3, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    float-to-double p1, p2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1959
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v0

    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    add-double/2addr p1, v0

    double-to-int p1, p1

    iput p1, p3, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    return-void
.end method

.method public final moveCamera(Lcom/amap/api/maps/CameraUpdate;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 3714
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/maps/CameraUpdate;->getCameraUpdateFactoryDelegate()Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->moveCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 3716
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final moveCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 3724
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/m;->H:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3736
    invoke-virtual {v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getStateMessageCount()I

    move-result v1

    if-lez v1, :cond_3

    .line 3738
    invoke-static {}, Lcom/amap/api/col/3sl/am;->c()Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object v1

    .line 3739
    sget-object v2, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage$Type;->changeGeoCenterZoomTiltBearing:Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage$Type;

    iput-object v2, v1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->nowType:Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage$Type;

    .line 3740
    new-instance v2, Lcom/autonavi/amap/mapcore/DPoint;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v3

    iget-object v5, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3741
    invoke-virtual {v5}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v5

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/autonavi/amap/mapcore/DPoint;-><init>(DD)V

    iput-object v2, v1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->geoPoint:Lcom/autonavi/amap/mapcore/DPoint;

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3742
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v2

    iput v2, v1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->zoom:F

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3743
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSR()F

    move-result v2

    iput v2, v1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->bearing:F

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3744
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSC()F

    move-result v2

    iput v2, v1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->tilt:F

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3746
    invoke-virtual {v2, p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->addMessage(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;Z)V

    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3755
    invoke-virtual {v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getStateMessageCount()I

    move-result v2

    if-lez v2, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3757
    invoke-virtual {v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getStateMessage()Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 3759
    invoke-virtual {v2, v1}, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->mergeCameraUpdateDelegate(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_2
    move-object p1, v1

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 3768
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 3771
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v2, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 3772
    invoke-virtual {v1, v2, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->clearAnimations(IZ)V

    const/4 v1, 0x1

    .line 3773
    iput-boolean v1, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->isChangeFinished:Z

    .line 3774
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->a(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3775
    invoke-virtual {v1, p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->addMessage(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;Z)V

    :cond_4
    :goto_2
    return-void
.end method

.method public final onAMapAppResourceRequest(Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-nez v0, :cond_0

    return-void

    .line 6354
    :cond_0
    const-class v1, Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    .line 6356
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;

    if-eqz v1, :cond_1

    .line 6361
    invoke-interface {v1, p1}, Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;->onRequest(Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final onActivityPause()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->H:Z

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 726
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/m;->c(I)V

    return-void
.end method

.method public final onActivityResume()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->H:Z

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 732
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/m;->d(I)V

    return-void
.end method

.method public final onChangeFinish()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    .line 5581
    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xb

    .line 5582
    iput v1, v0, Landroid/os/Message;->what:I

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    .line 5583
    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public final onDoubleTap(ILandroid/view/MotionEvent;)Z
    .locals 1

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 2257
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    .line 2258
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    .line 2259
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3sl/m;->a(II)Z

    return v0
.end method

.method public final onFling()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 5656
    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->setFlingState(Z)V

    :cond_0
    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->T:Z

    return-void
.end method

.method public final onIndoorBuildingActivity(I[B)V
    .locals 7

    const-string p1, "utf-8"

    if-eqz p2, :cond_3

    .line 5717
    :try_start_0
    array-length v0, p2

    if-lez v0, :cond_3

    .line 5718
    new-instance v0, Lcom/amap/api/col/3sl/av;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/av;-><init>()V

    const/4 v1, 0x0

    .line 5721
    aget-byte v2, p2, v1

    .line 5722
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x1

    invoke-direct {v3, p2, v4, v2, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v3, v0, Lcom/amap/api/col/3sl/av;->a:Ljava/lang/String;

    add-int/lit8 v3, v2, 0x1

    add-int/lit8 v2, v2, 0x2

    .line 5724
    aget-byte v3, p2, v3

    .line 5725
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p2, v2, v3, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v4, v0, Lcom/amap/api/col/3sl/av;->b:Ljava/lang/String;

    add-int/2addr v2, v3

    add-int/lit8 v3, v2, 0x1

    .line 5727
    aget-byte v2, p2, v2

    .line 5728
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p2, v3, v2, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v4, v0, Lcom/amap/api/col/3sl/av;->activeFloorName:Ljava/lang/String;

    add-int/2addr v3, v2

    .line 5730
    invoke-static {p2, v3}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v2

    iput v2, v0, Lcom/amap/api/col/3sl/av;->activeFloorIndex:I

    add-int/lit8 v2, v3, 0x4

    add-int/lit8 v3, v3, 0x5

    .line 5732
    aget-byte v2, p2, v2

    .line 5733
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p2, v3, v2, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v4, v0, Lcom/amap/api/col/3sl/av;->poiid:Ljava/lang/String;

    add-int/2addr v3, v2

    add-int/lit8 v2, v3, 0x1

    .line 5737
    aget-byte v3, p2, v3

    .line 5738
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p2, v2, v3, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v4, v0, Lcom/amap/api/col/3sl/av;->h:Ljava/lang/String;

    add-int/2addr v2, v3

    .line 5741
    invoke-static {p2, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v3

    iput v3, v0, Lcom/amap/api/col/3sl/av;->c:I

    add-int/lit8 v2, v2, 0x4

    .line 5743
    iget v3, v0, Lcom/amap/api/col/3sl/av;->c:I

    new-array v3, v3, [I

    iput-object v3, v0, Lcom/amap/api/col/3sl/av;->floor_indexs:[I

    .line 5744
    iget v3, v0, Lcom/amap/api/col/3sl/av;->c:I

    new-array v3, v3, [Ljava/lang/String;

    iput-object v3, v0, Lcom/amap/api/col/3sl/av;->floor_names:[Ljava/lang/String;

    .line 5745
    iget v3, v0, Lcom/amap/api/col/3sl/av;->c:I

    new-array v3, v3, [Ljava/lang/String;

    iput-object v3, v0, Lcom/amap/api/col/3sl/av;->d:[Ljava/lang/String;

    const/4 v3, 0x0

    .line 5746
    :goto_0
    iget v4, v0, Lcom/amap/api/col/3sl/av;->c:I

    if-ge v3, v4, :cond_2

    .line 5747
    iget-object v4, v0, Lcom/amap/api/col/3sl/av;->floor_indexs:[I

    invoke-static {p2, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v5

    aput v5, v4, v3

    add-int/lit8 v4, v2, 0x4

    add-int/lit8 v2, v2, 0x5

    .line 5749
    aget-byte v4, p2, v4

    if-lez v4, :cond_0

    .line 5751
    iget-object v5, v0, Lcom/amap/api/col/3sl/av;->floor_names:[Ljava/lang/String;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, p2, v2, v4, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v6, v5, v3

    add-int/2addr v2, v4

    :cond_0
    add-int/lit8 v4, v2, 0x1

    .line 5755
    aget-byte v2, p2, v2

    if-lez v2, :cond_1

    .line 5757
    iget-object v5, v0, Lcom/amap/api/col/3sl/av;->d:[Ljava/lang/String;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, p2, v4, v2, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v6, v5, v3

    add-int/2addr v4, v2

    :cond_1
    move v2, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 5763
    :cond_2
    invoke-static {p2, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result p1

    iput p1, v0, Lcom/amap/api/col/3sl/av;->e:I

    add-int/lit8 v2, v2, 0x4

    .line 5765
    iget p1, v0, Lcom/amap/api/col/3sl/av;->e:I

    if-lez p1, :cond_4

    .line 5766
    iget p1, v0, Lcom/amap/api/col/3sl/av;->e:I

    new-array p1, p1, [I

    iput-object p1, v0, Lcom/amap/api/col/3sl/av;->f:[I

    .line 5767
    :goto_1
    iget p1, v0, Lcom/amap/api/col/3sl/av;->e:I

    if-ge v1, p1, :cond_4

    .line 5768
    iget-object p1, v0, Lcom/amap/api/col/3sl/av;->f:[I

    invoke-static {p2, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v3

    aput v3, p1, v1

    add-int/lit8 v2, v2, 0x4

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :cond_4
    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->bg:Lcom/amap/api/col/3sl/av;

    .line 5775
    new-instance p1, Lcom/amap/api/col/3sl/m$34;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3sl/m$34;-><init>(Lcom/amap/api/col/3sl/m;)V

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->post(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5784
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 5785
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final onLongPress(ILandroid/view/MotionEvent;)V
    .locals 8

    const/4 v0, 0x0

    :try_start_0
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->Q:Z

    .line 2155
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->b(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v1, 0x1

    .line 2157
    invoke-interface {p1, p2, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getHitBaseOverlay(Landroid/view/MotionEvent;I)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    .line 2158
    instance-of v2, p1, Lcom/amap/api/maps/model/Marker;

    if-eqz v2, :cond_0

    .line 2159
    check-cast p1, Lcom/amap/api/maps/model/Marker;

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v2, 0x3

    .line 2162
    invoke-interface {p1, p2, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getHitBaseOverlay(Landroid/view/MotionEvent;I)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    .line 2163
    instance-of v2, p1, Lcom/amap/api/maps/model/GLTFOverlay;

    if-eqz v2, :cond_1

    .line 2164
    check-cast p1, Lcom/amap/api/maps/model/GLTFOverlay;

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    if-eqz p1, :cond_4

    .line 2168
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->isDraggable()Z

    move-result p1

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    .line 2169
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 2171
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object p2

    .line 2172
    iget-wide v3, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v5, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    move-object v2, p0

    move-object v7, p2

    invoke-virtual/range {v2 .. v7}, Lcom/amap/api/col/3sl/m;->getLatLng2Pixel(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 2173
    iget p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    add-int/lit8 p1, p1, -0x3c

    iput p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 2174
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 2175
    iget v2, p2, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget v3, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    invoke-virtual {p0, v2, v3, p1}, Lcom/amap/api/col/3sl/m;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2176
    new-instance v2, Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v5, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    .line 2177
    invoke-virtual {v3, v2}, Lcom/amap/api/maps/model/Marker;->setPosition(Lcom/amap/api/maps/model/LatLng;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    .line 2178
    invoke-virtual {v3}, Lcom/amap/api/maps/model/Marker;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->set2Top(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 2180
    const-class v3, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 2181
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_3

    .line 2182
    monitor-enter v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2183
    :goto_0
    :try_start_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 2184
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    iget-object v4, p0, Lcom/amap/api/col/3sl/m;->O:Lcom/amap/api/maps/model/Marker;

    invoke-interface {v3, v4}, Lcom/amap/api/maps/AMap$OnMarkerDragListener;->onMarkerDragStart(Lcom/amap/api/maps/model/Marker;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2186
    :cond_2
    monitor-exit v2

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    :try_start_4
    const-string v2, "AMapDelegateImp"

    const-string v3, "onMarkerDragStart"

    .line 2189
    invoke-static {v0, v2, v3}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2190
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_3
    :goto_1
    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->M:Z

    .line 2195
    invoke-virtual {p2}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    .line 2196
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    goto/16 :goto_3

    :cond_4
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    if-eqz p1, :cond_5

    .line 2200
    invoke-virtual {p1}, Lcom/amap/api/maps/model/GLTFOverlay;->isDraggable()Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    .line 2201
    invoke-virtual {p1}, Lcom/amap/api/maps/model/GLTFOverlay;->getLatlng()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 2203
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object p2

    .line 2204
    iget-wide v3, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v5, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    move-object v2, p0

    move-object v7, p2

    invoke-virtual/range {v2 .. v7}, Lcom/amap/api/col/3sl/m;->getLatLng2Pixel(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 2205
    iget p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    add-int/lit8 p1, p1, -0x3c

    iput p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 2206
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 2207
    iget v0, p2, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget v2, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    invoke-virtual {p0, v0, v2, p1}, Lcom/amap/api/col/3sl/m;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2208
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v4, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {v0, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    .line 2209
    invoke-virtual {v2, v0}, Lcom/amap/api/maps/model/GLTFOverlay;->setLatLng(Lcom/amap/api/maps/model/LatLng;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    .line 2210
    invoke-virtual {v2}, Lcom/amap/api/maps/model/GLTFOverlay;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->set2Top(Ljava/lang/String;)V

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->N:Z

    .line 2215
    invoke-virtual {p2}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    .line 2216
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    goto :goto_3

    :cond_5
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 2221
    const-class v2, Lcom/amap/api/maps/AMap$OnMapLongClickListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 2222
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_7

    .line 2223
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v2

    .line 2224
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p0, v3, p2, v2}, Lcom/amap/api/col/3sl/m;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2225
    monitor-enter p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 2226
    :goto_2
    :try_start_5
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-ge v0, p2, :cond_6

    .line 2227
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/amap/api/maps/AMap$OnMapLongClickListener;

    new-instance v3, Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v2, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v6, v2, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-interface {p2, v3}, Lcom/amap/api/maps/AMap$OnMapLongClickListener;->onMapLongClick(Lcom/amap/api/maps/model/LatLng;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 2229
    :cond_6
    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :try_start_6
    iput-boolean v1, p0, Lcom/amap/api/col/3sl/m;->R:Z

    .line 2231
    invoke-virtual {v2}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :catchall_2
    move-exception p2

    .line 2229
    :try_start_7
    monitor-exit p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    throw p2

    :cond_7
    :goto_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/16 p2, 0x1e

    .line 2236
    invoke-virtual {p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapRender;->resetTickCount(I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    return-void

    :catchall_3
    move-exception p1

    const-string p2, "AMapDelegateImp"

    const-string v0, "onLongPress"

    .line 2238
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2239
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final onMapBlankClick(DD)V
    .locals 0

    .line 6235
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/amap/api/col/3sl/m;->a(DD)V

    return-void
.end method

.method public final onMapPOIClick(Lcom/autonavi/base/ae/gmap/MapPoi;)V
    .locals 6

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_1

    .line 6218
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isTouchPoiEnable()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 6222
    const-class v1, Lcom/amap/api/maps/AMap$OnPOIClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 6223
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    if-eqz p1, :cond_1

    .line 6224
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x14

    .line 6225
    iput v1, v0, Landroid/os/Message;->what:I

    .line 6226
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/MapPoi;->getLatitude()D

    move-result-wide v2

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/MapPoi;->getLongitude()D

    move-result-wide v4

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 6227
    new-instance v2, Lcom/amap/api/maps/model/Poi;

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/MapPoi;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/MapPoi;->getPoiid()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v3, v1, p1}, Lcom/amap/api/maps/model/Poi;-><init>(Ljava/lang/String;Lcom/amap/api/maps/model/LatLng;Ljava/lang/String;)V

    .line 6228
    iput-object v2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    .line 6229
    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public final onPause()V
    .locals 2

    .line 1827
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->f()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1829
    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->setFlingState(Z)V

    :cond_0
    return-void
.end method

.method public final onResume()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/high16 v1, 0x41700000    # 15.0f

    .line 1804
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    const/4 v1, 0x0

    .line 1806
    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setRenderMode(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 1811
    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->setFlingState(Z)V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    if-eqz v0, :cond_1

    .line 1816
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cm;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    .line 1820
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final onSingleTapConfirmed(ILandroid/view/MotionEvent;)Z
    .locals 2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 v0, 0x1

    .line 2281
    :try_start_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->b(I)V

    .line 2284
    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/m;->h(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v0

    .line 2289
    :cond_1
    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/m;->e(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    .line 2293
    :cond_2
    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/m;->g(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_3

    return v0

    .line 2298
    :cond_3
    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/m;->d(Landroid/view/MotionEvent;)Z

    .line 2303
    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/m;->f(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_4

    return v0

    .line 2308
    :cond_4
    invoke-direct {p0, p2}, Lcom/amap/api/col/3sl/m;->c(Landroid/view/MotionEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception p1

    const-string p2, "AMapDelegateImp"

    const-string v1, "onSingleTapUp"

    .line 2310
    invoke-static {p1, p2, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2311
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->H:Z

    const/4 v1, 0x0

    if-nez v0, :cond_8

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->at:Z

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->be:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/4 v2, 0x3

    .line 1866
    iput v2, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureState:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->be:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/16 v2, 0x8

    .line 1867
    iput v2, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureType:I

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->be:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/4 v2, 0x2

    new-array v3, v2, [F

    .line 1868
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    aput v4, v3, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    const/4 v5, 0x1

    aput v4, v3, v5

    iput-object v3, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mLocation:[F

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->be:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    .line 1869
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->getEngineIDWithGestureInfo(Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;)I

    .line 1871
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->l()V

    .line 1873
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_2

    if-eq v0, v5, :cond_1

    goto :goto_0

    .line 1880
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->e()V

    goto :goto_0

    .line 1875
    :cond_2
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->m()V

    .line 1876
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->d()V

    .line 1890
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const-string v3, "AMapDelegateImp"

    if-ne v0, v2, :cond_3

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->M:Z

    if-eqz v0, :cond_3

    .line 1892
    :try_start_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->a(Landroid/view/MotionEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    const-string v0, "onDragMarker"

    .line 1894
    invoke-static {p1, v3, v0}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1895
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return v5

    .line 1900
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v2, :cond_4

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->N:Z

    if-eqz v0, :cond_4

    .line 1902
    :try_start_1
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->b(Landroid/view/MotionEvent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    const-string v0, "onDragGLTF"

    .line 1904
    invoke-static {p1, v3, v0}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1905
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    return v5

    :cond_4
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ap:Z

    if-eqz v0, :cond_6

    :try_start_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 1916
    const-class v2, Lcom/amap/api/maps/AMap$SignleClickInterceptorListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1917
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_5

    .line 1918
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/amap/api/maps/AMap$SignleClickInterceptorListener;

    invoke-interface {v0, p1}, Lcom/amap/api/maps/AMap$SignleClickInterceptorListener;->isInterceptorSignleClick(Landroid/view/MotionEvent;)Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->ao:Lcom/amap/api/col/3sl/aa;

    .line 1919
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/aa;->a(Landroid/view/MotionEvent;)Z

    goto :goto_3

    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->ao:Lcom/amap/api/col/3sl/aa;

    .line 1922
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/aa;->a(Landroid/view/MotionEvent;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    .line 1925
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_6
    :goto_3
    :try_start_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 1930
    const-class v1, Lcom/amap/api/maps/AMap$OnMapTouchListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 1931
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_7

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    const/16 v1, 0xe

    .line 1932
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    .line 1933
    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 1934
    iput v1, v0, Landroid/os/Message;->what:I

    .line 1935
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1936
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    :cond_7
    return v5

    :cond_8
    :goto_4
    return v1
.end method

.method public final pixel2Map(IILandroid/graphics/PointF;)V
    .locals 3

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->H:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 1948
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v0

    .line 1949
    invoke-virtual {p0, p1, p2, v0}, Lcom/amap/api/col/3sl/m;->getPixel2Geo(IILcom/autonavi/amap/mapcore/IPoint;)V

    .line 1950
    iget p1, v0, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-float p1, p1

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v1

    double-to-float p2, v1

    sub-float/2addr p1, p2

    iput p1, p3, Landroid/graphics/PointF;->x:F

    .line 1951
    iget p1, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-float p1, p1

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v1

    double-to-float p2, v1

    sub-float/2addr p1, p2

    iput p1, p3, Landroid/graphics/PointF;->y:F

    .line 1952
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    :cond_0
    return-void
.end method

.method public final post(Ljava/lang/Runnable;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    if-eqz v0, :cond_0

    .line 2139
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public final queueEvent(Ljava/lang/Runnable;)V
    .locals 7

    const-string v0, "queueEvent"

    const-string v1, "AMapdelegateImp"

    const-wide/16 v2, -0x1

    .line 740
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Thread;->getId()J

    move-result-wide v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v4

    .line 742
    :try_start_1
    invoke-static {v4}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 743
    invoke-static {v4, v1, v0}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    move-wide v4, v2

    :goto_0
    cmp-long v6, v4, v2

    if-eqz v6, :cond_0

    iget-wide v2, p0, Lcom/amap/api/col/3sl/m;->am:J

    cmp-long v6, v4, v2

    if-nez v6, :cond_0

    .line 748
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    .line 751
    invoke-interface {v2, p1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_1
    return-void

    :catchall_1
    move-exception p1

    .line 755
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 756
    invoke-static {p1, v1, v0}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final redrawInfoWindow()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1695
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    const/16 v1, 0x12

    .line 1700
    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_1
    return-void
.end method

.method public final refreshLogo()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 7001
    invoke-interface {v0}, Lcom/amap/api/col/3sl/ej;->c()V

    :cond_0
    return-void
.end method

.method public final reloadMap()V
    .locals 0

    return-void
.end method

.method public final reloadMapCustomStyle()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aH:Lcom/amap/api/col/3sl/l;

    if-eqz v0, :cond_0

    .line 6456
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/l;->b()V

    :cond_0
    return-void
.end method

.method public final removeAMapAppResourceListener(Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7254
    const-class v1, Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeEngineGLOverlay(Lcom/autonavi/base/ae/gmap/gloverlay/BaseMapOverlay;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 6638
    new-instance v0, Lcom/amap/api/col/3sl/m$38;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3sl/m$38;-><init>(Lcom/amap/api/col/3sl/m;Lcom/autonavi/base/ae/gmap/gloverlay/BaseMapOverlay;)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public final removeGLModel(Ljava/lang/String;)Z
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 1470
    invoke-interface {v0, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "removeGLModel"

    .line 1473
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1474
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public final removeGLOverlay(Ljava/lang/String;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1462
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 1463
    invoke-interface {v0, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public final removeOnCameraChangeListener(Lcom/amap/api/maps/AMap$OnCameraChangeListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7155
    const-class v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnIndoorBuildingActiveListener(Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7231
    const-class v1, Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnInfoWindowClickListener(Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7223
    const-class v1, Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnMapClickListener(Lcom/amap/api/maps/AMap$OnMapClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7162
    const-class v1, Lcom/amap/api/maps/AMap$OnMapClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnMapLoadedListener(Lcom/amap/api/maps/AMap$OnMapLoadedListener;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7182
    const-class v1, Lcom/amap/api/maps/AMap$OnMapLoadedListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnMapLongClickListener(Lcom/amap/api/maps/AMap$OnMapLongClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7216
    const-class v1, Lcom/amap/api/maps/AMap$OnMapLongClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnMapTouchListener(Lcom/amap/api/maps/AMap$OnMapTouchListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7189
    const-class v1, Lcom/amap/api/maps/AMap$OnMapTouchListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnMarkerClickListener(Lcom/amap/api/maps/AMap$OnMarkerClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7196
    const-class v1, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnMarkerDragListener(Lcom/amap/api/maps/AMap$OnMarkerDragListener;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7175
    const-class v1, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnMyLocationChangeListener(Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7239
    const-class v1, Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnPOIClickListener(Lcom/amap/api/maps/AMap$OnPOIClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7210
    const-class v1, Lcom/amap/api/maps/AMap$OnPOIClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnPolylineClickListener(Lcom/amap/api/maps/AMap$OnPolylineClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7203
    const-class v1, Lcom/amap/api/maps/AMap$OnPolylineClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeSignleClickInterceptorListener(Lcom/amap/api/maps/AMap$SignleClickInterceptorListener;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 7306
    const-class v1, Lcom/amap/api/maps/AMap$SignleClickInterceptorListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removecache()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 5223
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->removecache(Lcom/amap/api/maps/AMap$OnCacheRemoveListener;)V

    return-void
.end method

.method public final removecache(Lcom/amap/api/maps/AMap$OnCacheRemoveListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 5230
    :try_start_0
    new-instance v0, Lcom/amap/api/col/3sl/m$d;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {v0, p0, v1, p1}, Lcom/amap/api/col/3sl/m$d;-><init>(Lcom/amap/api/col/3sl/m;Landroid/content/Context;Lcom/amap/api/maps/AMap$OnCacheRemoveListener;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    .line 5232
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    .line 5233
    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "removecache"

    .line 5235
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 5236
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 5237
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public final renderSurface(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 0

    .line 6803
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->drawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    return-void
.end method

.method public final requestRender()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    .line 3002
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->isRenderPause()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    .line 3003
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->requestRender()V

    :cond_0
    return-void
.end method

.method public final resetMinMaxZoomPreference()V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 5496
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->resetMinMaxZoomPreference()V

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    .line 5500
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ah;->isZoomControlsEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isNeedUpdateZoomControllerState()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 5501
    const-class v1, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 5502
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 5503
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    .line 5504
    :goto_0
    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 5505
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v3

    invoke-interface {v2, v3}, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;->invalidateZoomController(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5507
    :cond_0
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

    :cond_1
    return-void

    :catchall_1
    move-exception v0

    .line 5511
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final resetRenderTime()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    .line 2966
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->resetTickCount(I)V

    :cond_0
    return-void
.end method

.method public final resetRenderTimeLongLong()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    const/16 v1, 0x1e

    .line 2956
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->resetTickCount(I)V

    :cond_0
    return-void
.end method

.method public final set3DBuildingEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    :try_start_0
    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4554
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/m;->c(I)V

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4555
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/m;->a(IZ)V

    iget p1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4556
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->d(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4558
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setAMapGestureListener(Lcom/amap/api/maps/model/AMapGestureListener;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->ao:Lcom/amap/api/col/3sl/aa;

    if-eqz v0, :cond_0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->v:Lcom/amap/api/maps/model/AMapGestureListener;

    .line 5396
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/aa;->a(Lcom/amap/api/maps/model/AMapGestureListener;)V

    :cond_0
    return-void
.end method

.method public final setCenterToPixel(II)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->I:Z

    iput p1, p0, Lcom/amap/api/col/3sl/m;->aC:I

    iput p2, p0, Lcom/amap/api/col/3sl/m;->aD:I

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 5306
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result p1

    iget p2, p0, Lcom/amap/api/col/3sl/m;->aC:I

    if-ne p1, p2, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorY()I

    move-result p1

    iget p2, p0, Lcom/amap/api/col/3sl/m;->aD:I

    if-eq p1, p2, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget p2, p0, Lcom/amap/api/col/3sl/m;->aC:I

    .line 5307
    invoke-virtual {p1, p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorX(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget p2, p0, Lcom/amap/api/col/3sl/m;->aD:I

    .line 5308
    invoke-virtual {p1, p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorY(I)V

    .line 5312
    new-instance p1, Lcom/amap/api/col/3sl/m$31;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3sl/m$31;-><init>(Lcom/amap/api/col/3sl/m;)V

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method

.method public final setConstructingRoadEnable(Z)V
    .locals 1

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    if-eqz v0, :cond_0

    .line 4768
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4769
    new-instance v0, Lcom/amap/api/col/3sl/m$28;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3sl/m$28;-><init>(Lcom/amap/api/col/3sl/m;Z)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aR:Lcom/amap/api/col/3sl/m$a;

    .line 4781
    iput-boolean p1, v0, Lcom/amap/api/col/3sl/m$a;->c:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aR:Lcom/amap/api/col/3sl/m$a;

    const/4 v0, 0x1

    .line 4782
    iput-boolean v0, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aR:Lcom/amap/api/col/3sl/m$a;

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4783
    iput v0, p1, Lcom/amap/api/col/3sl/m$a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4786
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setCustomMapStyle(Lcom/amap/api/maps/model/CustomMapStyleOptions;)V
    .locals 2

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 6407
    :try_start_0
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/m;->a(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 6410
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 6411
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 6412
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTexturePath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 6413
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v0

    if-nez v0, :cond_1

    .line 6414
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResDataPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 6415
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object v0

    if-eqz v0, :cond_2

    .line 6418
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->o()V

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aH:Lcom/amap/api/col/3sl/l;

    .line 6421
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/l;->c()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aH:Lcom/amap/api/col/3sl/l;

    .line 6422
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/l;->a(Lcom/amap/api/maps/model/CustomMapStyleOptions;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_3

    .line 6425
    invoke-virtual {p1}, Lcom/autonavi/extra/b;->i()V

    .line 6430
    :cond_3
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 6432
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setCustomMapStyle(Z[B)V
    .locals 1

    const/4 v0, 0x0

    .line 6532
    invoke-direct {p0, p1, p2, v0}, Lcom/amap/api/col/3sl/m;->a(Z[BZ)V

    return-void
.end method

.method public final setCustomMapStyleID(Ljava/lang/String;)V
    .locals 1

    .line 6388
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStyleID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6389
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomStyleID(Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->A:Z

    :cond_0
    return-void
.end method

.method public final setCustomMapStylePath(Ljava/lang/String;)V
    .locals 1

    .line 6380
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStylePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6381
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomStylePath(Ljava/lang/String;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->A:Z

    :cond_0
    return-void
.end method

.method public final setCustomRenderer(Lcom/amap/api/maps/CustomRenderer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->ag:Lcom/amap/api/maps/CustomRenderer;

    return-void
.end method

.method public final setCustomTextureResourcePath(Ljava/lang/String;)V
    .locals 1

    .line 6396
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6397
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomTextureResourcePath(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final setGestureStatus(II)V
    .locals 0

    iget p1, p0, Lcom/amap/api/col/3sl/m;->aB:I

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    if-ne p2, p1, :cond_0

    return-void

    :cond_0
    iput p2, p0, Lcom/amap/api/col/3sl/m;->aB:I

    return-void
.end method

.method public final setHideLogoEnble(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 6979
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setHideLogoEnble(Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6980
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    xor-int/lit8 p1, p1, 0x1

    .line 6981
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/ah;->setLogoEnable(Z)V

    :cond_0
    return-void
.end method

.method public final setIndoorBuildingInfo(Lcom/amap/api/maps/model/IndoorBuildingInfo;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5362
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_2

    .line 5366
    iget-object v0, p1, Lcom/amap/api/maps/model/IndoorBuildingInfo;->activeFloorName:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/amap/api/maps/model/IndoorBuildingInfo;->poiid:Ljava/lang/String;

    if-nez v0, :cond_1

    goto :goto_0

    .line 5371
    :cond_1
    check-cast p1, Lcom/amap/api/col/3sl/av;

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->c:Lcom/amap/api/col/3sl/av;

    .line 5377
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 5378
    new-instance p1, Lcom/amap/api/col/3sl/m$33;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3sl/m$33;-><init>(Lcom/amap/api/col/3sl/m;)V

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final setIndoorEnabled(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4492
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 4493
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setIndoorEnable(Z)V

    .line 4494
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_4

    iget v2, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4497
    invoke-virtual {v0, v2, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setIndoorEnable(IZ)V

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget v2, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4502
    invoke-virtual {v0, v2, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setIndoorEnable(IZ)V

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 4505
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isSetLimitZoomLevel()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMaxZoomLevel()F

    move-result v2

    goto :goto_0

    :cond_2
    const/high16 v2, 0x41a00000    # 20.0f

    :goto_0
    iput v2, v0, Lcom/autonavi/base/amap/mapcore/MapConfig;->maxZoomLevel:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    .line 4507
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ah;->isZoomControlsEnabled()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 4508
    const-class v2, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 4509
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_4

    .line 4510
    monitor-enter v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 4511
    :goto_1
    :try_start_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 4512
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v3

    invoke-interface {v2, v3}, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;->invalidateZoomController(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 4514
    :cond_3
    monitor-exit v0

    goto :goto_2

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    :cond_4
    :goto_2
    :try_start_4
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 4523
    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/dv;->c(Landroid/content/Context;Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    .line 4524
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ah;->isIndoorSwitchEnabled()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->j:Landroid/os/Handler;

    .line 4525
    new-instance v1, Lcom/amap/api/col/3sl/m$23;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3sl/m$23;-><init>(Lcom/amap/api/col/3sl/m;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aV:Lcom/amap/api/col/3sl/m$a;

    .line 4542
    iput-boolean p1, v0, Lcom/amap/api/col/3sl/m$a;->c:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aV:Lcom/amap/api/col/3sl/m$a;

    .line 4543
    iput-boolean v1, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aV:Lcom/amap/api/col/3sl/m$a;

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4544
    iput v0, p1, Lcom/amap/api/col/3sl/m$a;->f:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_6
    return-void

    :catchall_2
    move-exception p1

    .line 4547
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setInfoWindowAdapter(Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5020
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->w:Lcom/amap/api/col/3sl/aw;

    if-eqz v0, :cond_1

    .line 5025
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;)V

    :cond_1
    return-void
.end method

.method public final setInfoWindowAdapter(Lcom/amap/api/maps/AMap$InfoWindowAdapter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5009
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->w:Lcom/amap/api/col/3sl/aw;

    if-eqz v0, :cond_1

    .line 5014
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/maps/AMap$InfoWindowAdapter;)V

    :cond_1
    return-void
.end method

.method public final setLoadOfflineData(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4606
    new-instance v0, Lcom/amap/api/col/3sl/m$24;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3sl/m$24;-><init>(Lcom/amap/api/col/3sl/m;Z)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final setLocationSource(Lcom/amap/api/maps/LocationSource;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4862
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->L:Lcom/amap/api/maps/LocationSource;

    if-eqz v0, :cond_1

    .line 4867
    instance-of v1, v0, Lcom/amap/api/col/3sl/ax;

    if-eqz v1, :cond_1

    .line 4868
    invoke-interface {v0}, Lcom/amap/api/maps/LocationSource;->deactivate()V

    :cond_1
    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->L:Lcom/amap/api/maps/LocationSource;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 4872
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Lcom/amap/api/col/3sl/ej;->h(Ljava/lang/Boolean;)V

    return-void

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 4874
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Lcom/amap/api/col/3sl/ej;->h(Ljava/lang/Boolean;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "setLocationSource"

    .line 4877
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 4878
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 4879
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setLogoBottomMargin(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 2105
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3sl/ej;->c(Ljava/lang/Integer;)V

    :cond_0
    return-void
.end method

.method public final setLogoLeftMargin(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 2112
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3sl/ej;->d(Ljava/lang/Integer;)V

    :cond_0
    return-void
.end method

.method public final setLogoMarginRate(IF)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 2127
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/amap/api/col/3sl/ej;->a(Ljava/lang/Integer;Ljava/lang/Float;)V

    :cond_0
    return-void
.end method

.method public final setLogoPosition(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 2098
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3sl/ej;->b(Ljava/lang/Integer;)V

    :cond_0
    return-void
.end method

.method public final setMapCustomEnable(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 6518
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->o()V

    :cond_0
    const/4 v0, 0x0

    .line 6521
    invoke-virtual {p0, p1, v0}, Lcom/amap/api/col/3sl/m;->setMapCustomEnable(ZZ)V

    return-void
.end method

.method public final setMapCustomEnable(ZZ)V
    .locals 4

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 6469
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_5

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    move v1, p2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6481
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStylePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6482
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStyleID()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_2

    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6492
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStyleID()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->ak:Lcom/amap/api/col/3sl/ct;

    if-eqz v2, :cond_2

    iget-object v3, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6495
    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStyleID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/amap/api/col/3sl/ct;->a(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/m;->ak:Lcom/amap/api/col/3sl/ct;

    .line 6496
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/ct;->b()V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_2
    :goto_1
    if-nez p2, :cond_3

    iget-boolean p2, p0, Lcom/amap/api/col/3sl/m;->A:Z

    if-nez p2, :cond_3

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6500
    invoke-virtual {p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result p2

    xor-int/2addr p2, p1

    if-eqz p2, :cond_4

    :cond_3
    const/4 p2, 0x0

    .line 6501
    invoke-direct {p0, p1, p2, v1}, Lcom/amap/api/col/3sl/m;->a(Z[BZ)V

    :cond_4
    iput-boolean v0, p0, Lcom/amap/api/col/3sl/m;->A:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 6505
    :goto_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 6506
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void

    :cond_5
    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->aM:Lcom/amap/api/col/3sl/m$a;

    const/4 v0, 0x1

    .line 6509
    iput-boolean v0, p2, Lcom/amap/api/col/3sl/m$a;->b:Z

    iget-object p2, p0, Lcom/amap/api/col/3sl/m;->aM:Lcom/amap/api/col/3sl/m$a;

    .line 6510
    iput-boolean p1, p2, Lcom/amap/api/col/3sl/m$a;->c:Z

    return-void
.end method

.method public final setMapEnable(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 1103
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapEnable(Z)V

    :cond_0
    return-void
.end method

.method public final setMapLanguage(Ljava/lang/String;)V
    .locals 2

    .line 5074
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-nez v0, :cond_0

    goto :goto_2

    .line 5078
    :cond_0
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 5082
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    const-string v0, "en"

    .line 5087
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x1

    xor-int/2addr p1, v1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    const-string v0, "zh_cn"

    .line 5089
    invoke-virtual {p1, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapLanguage(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/amap/api/col/3sl/m;->af:I

    goto :goto_1

    :cond_3
    iget p1, p0, Lcom/amap/api/col/3sl/m;->Y:I

    if-eq p1, v1, :cond_4

    .line 5094
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/amap/api/col/3sl/m;->setMapType(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 5096
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 5097
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 5100
    invoke-virtual {p1, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapLanguage(Ljava/lang/String;)V

    const/16 p1, -0x2710

    iput p1, p0, Lcom/amap/api/col/3sl/m;->af:I

    .line 5105
    :goto_1
    :try_start_1
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->b(Lcom/amap/api/maps/model/CameraPosition;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    :catchall_1
    move-exception p1

    .line 5107
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 5108
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_5
    :goto_2
    return-void
.end method

.method public final setMapStatusLimits(Lcom/amap/api/maps/model/LatLngBounds;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 5518
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setLimitLatLngBounds(Lcom/amap/api/maps/model/LatLngBounds;)V

    .line 5519
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5521
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 5522
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setMapTextEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    if-eqz v0, :cond_0

    .line 4687
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4688
    new-instance v0, Lcom/amap/api/col/3sl/m$25;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3sl/m$25;-><init>(Lcom/amap/api/col/3sl/m;Z)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aO:Lcom/amap/api/col/3sl/m$a;

    .line 4699
    iput-boolean p1, v0, Lcom/amap/api/col/3sl/m$a;->c:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aO:Lcom/amap/api/col/3sl/m$a;

    const/4 v0, 0x1

    .line 4700
    iput-boolean v0, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aO:Lcom/amap/api/col/3sl/m$a;

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4701
    iput v0, p1, Lcom/amap/api/col/3sl/m$a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4704
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setMapTextZIndex(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iput p1, p0, Lcom/amap/api/col/3sl/m;->af:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->i:Z

    return-void
.end method

.method public final setMapType(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget v0, p0, Lcom/amap/api/col/3sl/m;->Y:I

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 4374
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    iput p1, p0, Lcom/amap/api/col/3sl/m;->Y:I

    .line 4379
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/m;->h(I)V

    return-void
.end method

.method public final setMapWidgetListener(Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 318
    const-class v1, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public final setMaskLayerParams(IIIIIJ)V
    .locals 0

    return-void
.end method

.method public final setMaxZoomLevel(F)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 5486
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMaxZoomLevel(F)V

    return-void
.end method

.method public final setMinZoomLevel(F)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 5491
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMinZoomLevel(F)V

    return-void
.end method

.method public final setMyLocationEnabled(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4569
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->L:Lcom/amap/api/maps/LocationSource;

    if-eqz v1, :cond_3

    if-eqz p1, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->t:Lcom/amap/api/col/3sl/q;

    .line 4576
    invoke-interface {v1, v0}, Lcom/amap/api/maps/LocationSource;->activate(Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 4577
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3sl/ej;->h(Ljava/lang/Boolean;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    if-nez v0, :cond_4

    .line 4579
    new-instance v0, Lcom/amap/api/col/3sl/cm;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3sl/cm;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    if-eqz v0, :cond_2

    .line 4583
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cm;->c()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->L:Lcom/amap/api/maps/LocationSource;

    .line 4586
    invoke-interface {v0}, Lcom/amap/api/maps/LocationSource;->deactivate()V

    goto :goto_0

    .line 4589
    :cond_3
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3sl/ej;->h(Ljava/lang/Boolean;)V

    :cond_4
    :goto_0
    if-nez p1, :cond_5

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->z:Lcom/amap/api/col/3sl/ah;

    .line 4593
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/ah;->setMyLocationButtonEnabled(Z)V

    :cond_5
    iput-boolean p1, p0, Lcom/amap/api/col/3sl/m;->E:Z

    .line 4596
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "setMyLocationEnabled"

    .line 4598
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 4599
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 4600
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setMyLocationRotateAngle(F)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    if-eqz v0, :cond_0

    .line 4887
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/cm;->a(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 4890
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setMyLocationStyle(Lcom/amap/api/maps/model/MyLocationStyle;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4619
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    if-nez v0, :cond_1

    .line 4626
    new-instance v0, Lcom/amap/api/col/3sl/cm;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3sl/cm;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    if-eqz v0, :cond_4

    .line 4631
    invoke-virtual {p1}, Lcom/amap/api/maps/model/MyLocationStyle;->getInterval()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    cmp-long v4, v0, v2

    if-gez v4, :cond_2

    .line 4633
    invoke-virtual {p1, v2, v3}, Lcom/amap/api/maps/model/MyLocationStyle;->interval(J)Lcom/amap/api/maps/model/MyLocationStyle;

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->L:Lcom/amap/api/maps/LocationSource;

    if-eqz v0, :cond_3

    .line 4637
    instance-of v1, v0, Lcom/amap/api/col/3sl/ax;

    if-eqz v1, :cond_3

    .line 4638
    check-cast v0, Lcom/amap/api/col/3sl/ax;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/MyLocationStyle;->getInterval()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3sl/ax;->a(J)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->L:Lcom/amap/api/maps/LocationSource;

    .line 4640
    check-cast v0, Lcom/amap/api/col/3sl/ax;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/MyLocationStyle;->getMyLocationType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/ax;->a(I)V

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    .line 4644
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/cm;->a(Lcom/amap/api/maps/model/MyLocationStyle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    return-void

    :catchall_0
    move-exception p1

    .line 4648
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setMyLocationType(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    if-eqz v0, :cond_0

    .line 4657
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cm;->a()Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    .line 4658
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/cm;->a()Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MyLocationStyle;->myLocationType(I)Lcom/amap/api/maps/model/MyLocationStyle;

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    .line 4659
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/cm;->a()Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->setMyLocationStyle(Lcom/amap/api/maps/model/MyLocationStyle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 4665
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setNaviLabelEnable(ZII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    if-eqz v0, :cond_0

    .line 4741
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4742
    new-instance v0, Lcom/amap/api/col/3sl/m$27;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/amap/api/col/3sl/m$27;-><init>(Lcom/amap/api/col/3sl/m;ZII)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aQ:Lcom/amap/api/col/3sl/m$a;

    .line 4753
    iput-boolean p1, v0, Lcom/amap/api/col/3sl/m$a;->c:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aQ:Lcom/amap/api/col/3sl/m$a;

    .line 4754
    iput p2, p1, Lcom/amap/api/col/3sl/m$a;->g:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aQ:Lcom/amap/api/col/3sl/m$a;

    .line 4755
    iput p3, p1, Lcom/amap/api/col/3sl/m$a;->h:I

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aQ:Lcom/amap/api/col/3sl/m$a;

    const/4 p2, 0x1

    .line 4756
    iput-boolean p2, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aQ:Lcom/amap/api/col/3sl/m$a;

    iget p2, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4757
    iput p2, p1, Lcom/amap/api/col/3sl/m$a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4760
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setOnCameraChangeListener(Lcom/amap/api/maps/AMap$OnCameraChangeListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 4976
    const-class v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setOnIndoorBuildingActiveListener(Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 4993
    const-class v1, Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setOnInfoWindowClickListener(Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 4984
    const-class v1, Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setOnMapClickListener(Lcom/amap/api/maps/AMap$OnMapClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 4912
    const-class v1, Lcom/amap/api/maps/AMap$OnMapClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setOnMapLongClickListener(Lcom/amap/api/maps/AMap$OnMapLongClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 4936
    const-class v1, Lcom/amap/api/maps/AMap$OnMapLongClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setOnMapTouchListener(Lcom/amap/api/maps/AMap$OnMapTouchListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 4920
    const-class v1, Lcom/amap/api/maps/AMap$OnMapTouchListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setOnMaploadedListener(Lcom/amap/api/maps/AMap$OnMapLoadedListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 4968
    const-class v1, Lcom/amap/api/maps/AMap$OnMapLoadedListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setOnMarkerClickListener(Lcom/amap/api/maps/AMap$OnMarkerClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 4944
    const-class v1, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setOnMarkerDragListener(Lcom/amap/api/maps/AMap$OnMarkerDragListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 4960
    const-class v1, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setOnMultiPointClickListener(Lcom/amap/api/maps/AMap$OnMultiPointClickListener;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->aG:Lcom/amap/api/maps/AMap$OnMultiPointClickListener;

    return-void
.end method

.method public final setOnMyLocationChangeListener(Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;)V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 5001
    const-class v1, Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setOnPOIClickListener(Lcom/amap/api/maps/AMap$OnPOIClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 4928
    const-class v1, Lcom/amap/api/maps/AMap$OnPOIClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setOnPolylineClickListener(Lcom/amap/api/maps/AMap$OnPolylineClickListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    if-eqz v0, :cond_0

    .line 4952
    const-class v1, Lcom/amap/api/maps/AMap$OnPolylineClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3sl/r;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setRenderFps(I)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    :try_start_0
    iput p1, p0, Lcom/amap/api/col/3sl/m;->ai:I

    goto :goto_0

    :cond_0
    const/16 v0, 0x28

    .line 5351
    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v0, 0xa

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/m;->ai:I

    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    .line 5353
    invoke-static {p1}, Lcom/amap/api/col/3sl/dv;->g(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5355
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    .line 5356
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setRenderMode(I)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    if-eqz v0, :cond_0

    .line 6921
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setRenderMode(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public final setRoadArrowEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    if-eqz v0, :cond_0

    .line 4716
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4717
    new-instance v0, Lcom/amap/api/col/3sl/m$26;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3sl/m$26;-><init>(Lcom/amap/api/col/3sl/m;Z)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aP:Lcom/amap/api/col/3sl/m$a;

    .line 4728
    iput-boolean p1, v0, Lcom/amap/api/col/3sl/m$a;->c:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aP:Lcom/amap/api/col/3sl/m$a;

    const/4 v0, 0x1

    .line 4729
    iput-boolean v0, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aP:Lcom/amap/api/col/3sl/m$a;

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4730
    iput v0, p1, Lcom/amap/api/col/3sl/m$a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4733
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setRunLowFrame(Z)V
    .locals 1

    if-nez p1, :cond_0

    :try_start_0
    iget p1, p0, Lcom/amap/api/col/3sl/m;->ai:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 5214
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->m()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 5217
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public final setTerrainAuth(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 6367
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-nez v0, :cond_1

    return-void

    .line 6375
    :cond_1
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setTerrainAuth(Z)V

    return-void
.end method

.method public final setTouchPoiEnable(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 7018
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setTouchPoiEnable(Z)V

    :cond_0
    return-void
.end method

.method public final setTrafficEnabled(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4448
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 4450
    new-instance v0, Lcom/amap/api/col/3sl/m$22;

    invoke-direct {v0, p0, p1, p1}, Lcom/amap/api/col/3sl/m$22;-><init>(Lcom/amap/api/col/3sl/m;ZZ)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aJ:Lcom/amap/api/col/3sl/m$a;

    .line 4474
    iput-boolean p1, v0, Lcom/amap/api/col/3sl/m$a;->c:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aJ:Lcom/amap/api/col/3sl/m$a;

    const/4 v0, 0x1

    .line 4475
    iput-boolean v0, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aJ:Lcom/amap/api/col/3sl/m$a;

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4476
    iput v0, p1, Lcom/amap/api/col/3sl/m$a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4479
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setTrafficStyleWithTexture([BLcom/amap/api/maps/model/MyTrafficStyle;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4792
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 4799
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4800
    new-instance v0, Lcom/amap/api/col/3sl/m$29;

    invoke-direct {v0, p0, p1, p2}, Lcom/amap/api/col/3sl/m$29;-><init>(Lcom/amap/api/col/3sl/m;[BLcom/amap/api/maps/model/MyTrafficStyle;)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aT:Lcom/amap/api/col/3sl/m$a;

    .line 4811
    iput-object p1, v0, Lcom/amap/api/col/3sl/m$a;->i:[B

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aT:Lcom/amap/api/col/3sl/m$a;

    .line 4812
    iput-object p2, p1, Lcom/amap/api/col/3sl/m$a;->j:Lcom/amap/api/maps/model/MyTrafficStyle;

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aT:Lcom/amap/api/col/3sl/m$a;

    const/4 p2, 0x1

    .line 4813
    iput-boolean p2, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aT:Lcom/amap/api/col/3sl/m$a;

    iget p2, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4814
    iput p2, p1, Lcom/amap/api/col/3sl/m$a;->f:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 4817
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setTrafficStyleWithTextureData([B)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4823
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->ax:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 4829
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    .line 4830
    new-instance v0, Lcom/amap/api/col/3sl/m$30;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3sl/m$30;-><init>(Lcom/amap/api/col/3sl/m;[B)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->aS:Lcom/amap/api/col/3sl/m$a;

    .line 4841
    iput-object p1, v0, Lcom/amap/api/col/3sl/m$a;->i:[B

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aS:Lcom/amap/api/col/3sl/m$a;

    const/4 v0, 0x1

    .line 4842
    iput-boolean v0, p1, Lcom/amap/api/col/3sl/m$a;->b:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aS:Lcom/amap/api/col/3sl/m$a;

    iget v0, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 4843
    iput v0, p1, Lcom/amap/api/col/3sl/m$a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4846
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setVisibilityEx(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    if-eqz v0, :cond_0

    .line 716
    :try_start_0
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 718
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    return-void
.end method

.method public final setWorldVectorMapStyle(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 5116
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3sl/m;->a(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 5120
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->ba:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->ba:Ljava/lang/String;

    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_2

    .line 5126
    invoke-virtual {p1}, Lcom/autonavi/extra/b;->i()V

    .line 5130
    :cond_2
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    :cond_3
    :goto_0
    return-void
.end method

.method public final setZOrderOnTop(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    return-void
.end method

.method public final setZoomPosition(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1747
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 1748
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3sl/ej;->a(Ljava/lang/Integer;)V

    :cond_0
    return-void
.end method

.method public final setZoomScaleParam(F)V
    .locals 0

    iput p1, p0, Lcom/amap/api/col/3sl/m;->ar:F

    return-void
.end method

.method public final showCompassEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1733
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 1734
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3sl/ej;->d(Ljava/lang/Boolean;)V

    :cond_0
    return-void
.end method

.method public final showHideBuildings(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-nez v0, :cond_0

    return-void

    .line 7288
    :cond_0
    new-instance v0, Lcom/amap/api/col/3sl/m$40;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3sl/m$40;-><init>(Lcom/amap/api/col/3sl/m;I)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/m;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final showIndoorSwitchControlsEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1718
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 1719
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3sl/ej;->a(Ljava/lang/Boolean;)V

    :cond_0
    return-void
.end method

.method public final showInfoWindow(Lcom/amap/api/maps/model/BaseOverlay;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->w:Lcom/amap/api/col/3sl/aw;

    if-eqz v0, :cond_1

    .line 1568
    :try_start_0
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/maps/model/BaseOverlay;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1570
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_1
    return-void
.end method

.method public final showInfoWindow(Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->w:Lcom/amap/api/col/3sl/aw;

    if-eqz v0, :cond_1

    .line 1552
    :try_start_0
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1554
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_1
    return-void
.end method

.method public final showLogoEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 6670
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    .line 6671
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3sl/ej;->f(Ljava/lang/Boolean;)V

    :cond_0
    return-void
.end method

.method public final showMyLocationButtonEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1725
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 1726
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3sl/ej;->c(Ljava/lang/Boolean;)V

    :cond_0
    return-void
.end method

.method public final showMyLocationOverlay(Landroid/location/Location;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->E:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->L:Lcom/amap/api/maps/LocationSource;

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    if-nez v0, :cond_2

    .line 1438
    new-instance v0, Lcom/amap/api/col/3sl/cm;

    iget-object v1, p0, Lcom/amap/api/col/3sl/m;->e:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3sl/cm;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    .line 1440
    :cond_2
    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_3

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    cmpl-double v4, v0, v2

    if-eqz v4, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    .line 1441
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/cm;->a(Landroid/location/Location;)V

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->u:Lcom/amap/api/col/3sl/r;

    .line 1444
    const-class v1, Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/r;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1445
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_5

    .line 1446
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    .line 1447
    :goto_0
    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 1448
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    invoke-interface {v2, p1}, Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;->onMyLocationChange(Landroid/location/Location;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1450
    :cond_4
    monitor-exit v0

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1

    .line 1452
    :cond_5
    :goto_1
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    return-void

    :cond_6
    :goto_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;

    if-eqz p1, :cond_7

    .line 1432
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/cm;->c()V

    :cond_7
    const/4 p1, 0x0

    iput-object p1, p0, Lcom/amap/api/col/3sl/m;->K:Lcom/amap/api/col/3sl/cm;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_1
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "showMyLocationOverlay"

    .line 1454
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1455
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final showScaleEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1740
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 1741
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3sl/ej;->e(Ljava/lang/Boolean;)V

    :cond_0
    return-void
.end method

.method public final showZoomControlsEnabled(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 1711
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->C:Lcom/amap/api/col/3sl/ej;

    if-eqz v0, :cond_0

    .line 1712
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3sl/ej;->b(Ljava/lang/Boolean;)V

    :cond_0
    return-void
.end method

.method public final stopAnimation()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 3872
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->interruptAnimation()V

    .line 3874
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3876
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final toMapLenWithWin(I)F
    .locals 2

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/m;->H:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    iget v1, p0, Lcom/amap/api/col/3sl/m;->F:I

    .line 1965
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getMapState(I)Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapState;->getGLUnitWithWin(I)F

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final zoomOut(I)V
    .locals 2

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/m;->aw:Z

    if-nez p1, :cond_0

    return-void

    .line 1223
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3sl/m;->c()F

    move-result p1

    float-to-int p1, p1

    int-to-float p1, p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/m;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1224
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMinZoomLevel()F

    move-result v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    .line 1227
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3sl/am;->b()Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    .line 1229
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/m;->animateCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "onDoubleTap"

    .line 1231
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1232
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 1235
    :goto_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/m;->resetRenderTime()V

    :cond_1
    return-void
.end method

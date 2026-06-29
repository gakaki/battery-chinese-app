.class public final Lcom/amap/api/col/3l/l;
.super Ljava/lang/Object;
.source "AMapDelegateImp.java"

# interfaces
.implements Lcom/amap/api/col/3l/cu$a;
.implements Lcom/amap/api/col/3l/k$a;
.implements Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;
.implements Lcom/autonavi/base/amap/mapcore/interfaces/IAMapListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/l$b;,
        Lcom/amap/api/col/3l/l$c;,
        Lcom/amap/api/col/3l/l$d;,
        Lcom/amap/api/col/3l/l$a;
    }
.end annotation


# instance fields
.field private A:Z

.field private final B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

.field private C:Lcom/amap/api/col/3l/ei;

.field private final D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

.field private E:Z

.field private F:I

.field private G:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private H:Z

.field private I:Z

.field private J:Z

.field private K:Lcom/amap/api/col/3l/cl;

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

.field private aE:Lcom/amap/api/col/3l/l$b;

.field private aF:Lcom/amap/api/col/3l/cq;

.field private aG:Lcom/amap/api/maps/AMap$OnMultiPointClickListener;

.field private aH:Lcom/amap/api/col/3l/k;

.field private aI:J

.field private aJ:Lcom/amap/api/col/3l/l$a;

.field private aK:Lcom/amap/api/col/3l/l$a;

.field private aL:Lcom/amap/api/col/3l/l$a;

.field private aM:Lcom/amap/api/col/3l/l$a;

.field private aN:Lcom/amap/api/col/3l/l$a;

.field private aO:Lcom/amap/api/col/3l/l$a;

.field private aP:Lcom/amap/api/col/3l/l$a;

.field private aQ:Lcom/amap/api/col/3l/l$a;

.field private aR:Lcom/amap/api/col/3l/l$a;

.field private aS:Lcom/amap/api/col/3l/l$a;

.field private aT:Lcom/amap/api/col/3l/l$a;

.field private aU:Lcom/amap/api/col/3l/l$a;

.field private aV:Lcom/amap/api/col/3l/l$a;

.field private aW:Ljava/lang/Runnable;

.field private aX:Lcom/amap/api/col/3l/l$a;

.field private aY:Lcom/autonavi/extra/b;

.field private aZ:Ljava/lang/String;

.field private aa:Ljava/lang/Thread;

.field private ab:Ljava/lang/Thread;

.field private ac:Lcom/amap/api/col/3l/v;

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
            "Lcom/amap/api/col/3l/ac;",
            ">;"
        }
    .end annotation
.end field

.field private ak:Lcom/amap/api/col/3l/cs;

.field private al:Lcom/amap/api/col/3l/cu;

.field private am:J

.field private an:Lcom/autonavi/base/ae/gmap/GLMapRender;

.field private ao:Lcom/amap/api/col/3l/z;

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

.field private bg:Lcom/amap/api/col/3l/au;

.field private bh:[Lcom/autonavi/amap/mapcore/IPoint;

.field protected c:Lcom/amap/api/col/3l/au;

.field d:Lcom/amap/api/col/3l/do;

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

.field private t:Lcom/amap/api/col/3l/p;

.field private u:Lcom/amap/api/col/3l/q;

.field private v:Lcom/amap/api/maps/model/AMapGestureListener;

.field private w:Lcom/amap/api/col/3l/av;

.field private x:Lcom/amap/api/maps/UiSettings;

.field private y:Lcom/autonavi/base/amap/api/mapcore/IProjectionDelegate;

.field private final z:Lcom/amap/api/col/3l/ag;


# direct methods
.method public constructor <init>(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 932
    invoke-direct {p0, p1, p2, v0}, Lcom/amap/api/col/3l/l;-><init>(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;Landroid/content/Context;Z)V

    return-void
.end method

.method public constructor <init>(Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;Landroid/content/Context;Z)V
    .locals 6

    .line 935
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 215
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->t:Lcom/amap/api/col/3l/p;

    .line 217
    new-instance v1, Lcom/amap/api/col/3l/q;

    invoke-direct {v1}, Lcom/amap/api/col/3l/q;-><init>()V

    iput-object v1, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const/4 v1, 0x0

    .line 224
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->a:Z

    .line 225
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->A:Z

    .line 238
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->E:Z

    .line 240
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 245
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->H:Z

    .line 246
    new-instance v2, Lcom/autonavi/base/amap/mapcore/MapConfig;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;-><init>(Z)V

    iput-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 247
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->I:Z

    .line 248
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->J:Z

    .line 254
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->M:Z

    .line 255
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->N:Z

    .line 256
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    .line 257
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    .line 258
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->Q:Z

    .line 259
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->R:Z

    .line 260
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->S:Z

    .line 261
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->T:Z

    .line 264
    iput v1, p0, Lcom/amap/api/col/3l/l;->U:I

    .line 265
    iput-boolean v3, p0, Lcom/amap/api/col/3l/l;->V:Z

    .line 270
    iput-boolean v3, p0, Lcom/amap/api/col/3l/l;->W:Z

    .line 271
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/amap/api/col/3l/l;->X:Landroid/graphics/Rect;

    .line 272
    iput v3, p0, Lcom/amap/api/col/3l/l;->Y:I

    .line 273
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->Z:Lcom/amap/api/maps/model/MyTrafficStyle;

    .line 278
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->ad:Z

    .line 279
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->ae:Z

    .line 280
    iput v1, p0, Lcom/amap/api/col/3l/l;->af:I

    const/4 v2, -0x1

    .line 286
    iput v2, p0, Lcom/amap/api/col/3l/l;->ah:I

    .line 291
    iput v2, p0, Lcom/amap/api/col/3l/l;->ai:I

    .line 293
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aj:Ljava/util/List;

    .line 308
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->d:Lcom/amap/api/col/3l/do;

    const-wide/16 v4, -0x1

    .line 311
    iput-wide v4, p0, Lcom/amap/api/col/3l/l;->am:J

    .line 330
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->ap:Z

    const/4 v4, 0x0

    .line 333
    iput v4, p0, Lcom/amap/api/col/3l/l;->aq:F

    const/high16 v4, 0x3f800000    # 1.0f

    .line 334
    iput v4, p0, Lcom/amap/api/col/3l/l;->ar:F

    .line 335
    iput v4, p0, Lcom/amap/api/col/3l/l;->as:F

    .line 337
    iput-boolean v3, p0, Lcom/amap/api/col/3l/l;->at:Z

    .line 342
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->au:Z

    .line 343
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->av:Z

    .line 345
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->aw:Z

    .line 346
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->ax:Z

    .line 348
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->ay:Z

    .line 349
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->az:Z

    .line 350
    new-instance v4, Ljava/util/concurrent/locks/ReentrantLock;

    invoke-direct {v4}, Ljava/util/concurrent/locks/ReentrantLock;-><init>()V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aA:Ljava/util/concurrent/locks/Lock;

    .line 354
    iput v1, p0, Lcom/amap/api/col/3l/l;->aB:I

    .line 378
    iput-boolean v3, p0, Lcom/amap/api/col/3l/l;->i:Z

    .line 380
    new-instance v4, Lcom/amap/api/col/3l/l$1;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, p0, v5}, Lcom/amap/api/col/3l/l$1;-><init>(Lcom/amap/api/col/3l/l;Landroid/os/Looper;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    .line 770
    new-instance v4, Lcom/amap/api/col/3l/l$11;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$11;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aJ:Lcom/amap/api/col/3l/l$a;

    .line 782
    new-instance v4, Lcom/amap/api/col/3l/l$21;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$21;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aK:Lcom/amap/api/col/3l/l$a;

    .line 794
    new-instance v4, Lcom/amap/api/col/3l/l$32;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$32;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aL:Lcom/amap/api/col/3l/l$a;

    .line 802
    new-instance v4, Lcom/amap/api/col/3l/l$40;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$40;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aM:Lcom/amap/api/col/3l/l$a;

    .line 810
    new-instance v4, Lcom/amap/api/col/3l/l$41;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$41;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aN:Lcom/amap/api/col/3l/l$a;

    .line 818
    new-instance v4, Lcom/amap/api/col/3l/l$42;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$42;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aO:Lcom/amap/api/col/3l/l$a;

    .line 830
    new-instance v4, Lcom/amap/api/col/3l/l$43;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$43;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aP:Lcom/amap/api/col/3l/l$a;

    .line 842
    new-instance v4, Lcom/amap/api/col/3l/l$44;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$44;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aQ:Lcom/amap/api/col/3l/l$a;

    .line 854
    new-instance v4, Lcom/amap/api/col/3l/l$2;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$2;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aR:Lcom/amap/api/col/3l/l$a;

    .line 866
    new-instance v4, Lcom/amap/api/col/3l/l$3;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$3;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aS:Lcom/amap/api/col/3l/l$a;

    .line 878
    new-instance v4, Lcom/amap/api/col/3l/l$4;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$4;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aT:Lcom/amap/api/col/3l/l$a;

    .line 890
    new-instance v4, Lcom/amap/api/col/3l/l$5;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$5;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aU:Lcom/amap/api/col/3l/l$a;

    .line 898
    new-instance v4, Lcom/amap/api/col/3l/l$6;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$6;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aV:Lcom/amap/api/col/3l/l$a;

    .line 910
    new-instance v4, Lcom/amap/api/col/3l/l$7;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$7;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aW:Ljava/lang/Runnable;

    .line 923
    new-instance v4, Lcom/amap/api/col/3l/l$8;

    invoke-direct {v4, p0}, Lcom/amap/api/col/3l/l$8;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aX:Lcom/amap/api/col/3l/l$a;

    const-string v4, ""

    .line 1072
    iput-object v4, p0, Lcom/amap/api/col/3l/l;->aZ:Ljava/lang/String;

    .line 1074
    iput-object v4, p0, Lcom/amap/api/col/3l/l;->ba:Ljava/lang/String;

    .line 1078
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->bb:Z

    .line 1079
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->bc:Z

    .line 1080
    iput v1, p0, Lcom/amap/api/col/3l/l;->bd:I

    .line 1400
    new-instance v4, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    invoke-direct {v4}, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;-><init>()V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->be:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    .line 2229
    new-instance v4, Landroid/graphics/Point;

    invoke-direct {v4}, Landroid/graphics/Point;-><init>()V

    iput-object v4, p0, Lcom/amap/api/col/3l/l;->k:Landroid/graphics/Point;

    const-wide/16 v4, 0x0

    .line 2745
    iput-wide v4, p0, Lcom/amap/api/col/3l/l;->bf:J

    .line 3269
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->l:Ljava/lang/String;

    .line 5693
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->bg:Lcom/amap/api/col/3l/au;

    const/16 v4, 0x10

    new-array v5, v4, [F

    .line 6626
    iput-object v5, p0, Lcom/amap/api/col/3l/l;->m:[F

    new-array v5, v4, [F

    .line 6627
    iput-object v5, p0, Lcom/amap/api/col/3l/l;->n:[F

    new-array v4, v4, [F

    .line 6628
    iput-object v4, p0, Lcom/amap/api/col/3l/l;->o:[F

    .line 6670
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->bh:[Lcom/autonavi/amap/mapcore/IPoint;

    const/16 v0, 0xc

    new-array v0, v0, [F

    .line 6671
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->p:[F

    const-string v0, "precision highp float;\nattribute vec3 aVertex;//\u9876\u70b9\u6570\u7ec4,\u4e09\u7ef4\u5750\u6807\nuniform mat4 aMVPMatrix;//mvp\u77e9\u9635\nvoid main(){\n  gl_Position = aMVPMatrix * vec4(aVertex, 1.0);\n}"

    .line 6673
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->q:Ljava/lang/String;

    const-string v0, "//\u6709\u989c\u8272 \u6ca1\u6709\u7eb9\u7406\nprecision highp float;\nvoid main(){\n  gl_FragColor = vec4(1.0,0,0,1.0);\n}"

    .line 6679
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->r:Ljava/lang/String;

    .line 6684
    iput v2, p0, Lcom/amap/api/col/3l/l;->s:I

    .line 936
    iput-object p2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    .line 938
    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/fs;

    move-result-object v0

    .line 940
    iget-object v2, v0, Lcom/amap/api/col/3l/fs;->a:Lcom/amap/api/col/3l/fr$c;

    sget-object v4, Lcom/amap/api/col/3l/fr$c;->a:Lcom/amap/api/col/3l/fr$c;

    if-ne v2, v4, :cond_0

    .line 942
    invoke-static {p2}, Lcom/amap/api/col/3l/dz;->a(Landroid/content/Context;)V

    .line 943
    sget-object v2, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    const-string v4, "init map delegate"

    invoke-static {v2, v4}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 947
    :cond_0
    new-instance v2, Lcom/autonavi/extra/b;

    invoke-direct {v2}, Lcom/autonavi/extra/b;-><init>()V

    iput-object v2, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    .line 949
    invoke-virtual {v2}, Lcom/autonavi/extra/b;->a()V

    .line 952
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    invoke-virtual {v2}, Lcom/autonavi/extra/b;->b()V

    .line 966
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/3l/gy;->a(Landroid/content/Context;)V

    .line 969
    invoke-static {}, Lcom/amap/api/col/3l/dl;->a()Lcom/amap/api/col/3l/dl;

    move-result-object v2

    iget-object v4, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-virtual {v2, v4}, Lcom/amap/api/col/3l/dl;->a(Landroid/content/Context;)V

    .line 970
    invoke-static {p2}, Lcom/amap/api/col/3l/fj;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/amap/api/col/3l/w;->b:Ljava/lang/String;

    .line 971
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {v2}, Lcom/amap/api/col/3l/dc;->a(Landroid/content/Context;)V

    .line 973
    new-instance v2, Lcom/amap/api/col/3l/z;

    invoke-direct {v2, p0}, Lcom/amap/api/col/3l/z;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v2, p0, Lcom/amap/api/col/3l/l;->ao:Lcom/amap/api/col/3l/z;

    .line 975
    new-instance v2, Lcom/autonavi/base/ae/gmap/GLMapRender;

    invoke-direct {v2, p0}, Lcom/autonavi/base/ae/gmap/GLMapRender;-><init>(Lcom/autonavi/amap/mapcore/interfaces/IAMap;)V

    iput-object v2, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    .line 976
    iput-object p1, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    .line 977
    invoke-interface {p1, v2}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    .line 978
    new-instance p1, Lcom/amap/api/col/3l/aa;

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {p1, p0, v2}, Lcom/amap/api/col/3l/aa;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 980
    new-instance p1, Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {p1, v2, p0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 981
    new-instance p1, Lcom/amap/api/col/3l/eh;

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    iget-object v4, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {p1, v2, p0, v4}, Lcom/amap/api/col/3l/eh;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Lcom/amap/api/maps/interfaces/IGlOverlayLayer;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    .line 983
    new-instance p1, Lcom/amap/api/col/3l/ag;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3l/ag;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    .line 984
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    new-instance v2, Lcom/amap/api/col/3l/l$c;

    invoke-direct {v2, p0, v1}, Lcom/amap/api/col/3l/l$c;-><init>(Lcom/amap/api/col/3l/l;B)V

    invoke-interface {p1, v2}, Lcom/amap/api/col/3l/ei;->a(Lcom/amap/api/col/3l/ef$a;)V

    .line 985
    new-instance p1, Lcom/amap/api/col/3l/l$b;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3l/l$b;-><init>(Lcom/amap/api/col/3l/l;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->aE:Lcom/amap/api/col/3l/l$b;

    .line 987
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    invoke-interface {p1, v1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setRenderMode(I)V

    .line 988
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/high16 v2, 0x41700000    # 15.0f

    invoke-virtual {p1, v2}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    .line 990
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {p1, p0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setMapListener(Lcom/autonavi/base/amap/mapcore/interfaces/IAMapListener;)V

    .line 992
    new-instance p1, Lcom/amap/api/col/3l/ad;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3l/ad;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->y:Lcom/autonavi/base/amap/api/mapcore/IProjectionDelegate;

    .line 994
    new-instance p1, Lcom/amap/api/col/3l/p;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3l/p;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->t:Lcom/amap/api/col/3l/p;

    .line 996
    new-instance p1, Lcom/amap/api/col/3l/av;

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {p1, v2}, Lcom/amap/api/col/3l/av;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->w:Lcom/amap/api/col/3l/av;

    .line 999
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    invoke-virtual {p1, v2}, Lcom/amap/api/col/3l/av;->a(Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;)V

    .line 1003
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->w:Lcom/amap/api/col/3l/av;

    new-instance v2, Lcom/amap/api/col/3l/cn;

    iget-object v4, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v4, p2}, Lcom/amap/api/col/3l/cn;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Landroid/content/Context;)V

    invoke-virtual {p1, v2}, Lcom/amap/api/col/3l/av;->b(Lcom/autonavi/base/amap/api/mapcore/infowindow/IInfoWindowAction;)V

    .line 1008
    new-instance p1, Lcom/amap/api/col/3l/t;

    iget-object p2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {p1, p2, p0}, Lcom/amap/api/col/3l/t;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->aa:Ljava/lang/Thread;

    .line 1010
    new-instance p1, Lcom/amap/api/col/3l/aw;

    iget-object p2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/amap/api/col/3l/aw;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    .line 1013
    new-instance p1, Lcom/amap/api/col/3l/cs;

    iget-object p2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {p1, p2, p0}, Lcom/amap/api/col/3l/cs;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->ak:Lcom/amap/api/col/3l/cs;

    .line 1015
    new-instance p1, Lcom/amap/api/col/3l/cu;

    iget-object p2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {p1, p2}, Lcom/amap/api/col/3l/cu;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->al:Lcom/amap/api/col/3l/cu;

    .line 1016
    invoke-virtual {p1, p0}, Lcom/amap/api/col/3l/cu;->a(Lcom/amap/api/col/3l/cu$a;)V

    .line 1018
    invoke-direct {p0, p3}, Lcom/amap/api/col/3l/l;->a(Z)V

    .line 1020
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_1

    .line 1021
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isAbroadEnable()Z

    move-result p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 1023
    :goto_0
    new-instance p2, Lcom/amap/api/col/3l/k;

    iget-object p3, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {p2, p0, p3, p1}, Lcom/amap/api/col/3l/k;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;Z)V

    iput-object p2, p0, Lcom/amap/api/col/3l/l;->aH:Lcom/amap/api/col/3l/k;

    .line 1024
    invoke-virtual {p2, p0}, Lcom/amap/api/col/3l/k;->a(Lcom/amap/api/col/3l/k$a;)V

    .line 1026
    iget-object p1, v0, Lcom/amap/api/col/3l/fs;->a:Lcom/amap/api/col/3l/fr$c;

    sget-object p2, Lcom/amap/api/col/3l/fr$c;->a:Lcom/amap/api/col/3l/fr$c;

    if-eq p1, p2, :cond_2

    .line 1027
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapEnable(Z)V

    .line 1030
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {p1, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getEngineIDWithType(I)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3l/l;->F:I

    return-void
.end method

.method private a(ILandroid/graphics/Rect;II)I
    .locals 10

    .line 3555
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    if-ltz p1, :cond_2

    .line 3557
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getEngineIDWithType(I)I

    move-result p1

    .line 3558
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->isEngineCreated(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 3561
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v2, 0x4

    if-lt v0, v2, :cond_0

    .line 3562
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->densityDpi:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 3564
    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 3565
    invoke-static {}, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->getInstance()Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/autonavi/base/ae/gmap/bean/NativeTextGenerate;->setDensity(F)V

    .line 3567
    new-instance v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;

    invoke-direct {v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;-><init>()V

    .line 3568
    iput p1, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->engineId:I

    .line 3569
    iget v4, p2, Landroid/graphics/Rect;->left:I

    iput v4, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->x:I

    .line 3570
    iget v4, p2, Landroid/graphics/Rect;->top:I

    iput v4, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->y:I

    .line 3571
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v4

    iput v4, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->width:I

    .line 3572
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    iput p2, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->height:I

    .line 3573
    iput p3, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->screenWidth:I

    .line 3574
    iput p4, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->screenHeight:I

    .line 3576
    iput v2, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->screenScale:F

    .line 3577
    iget p2, p0, Lcom/amap/api/col/3l/l;->as:F

    mul-float p2, p2, v2

    iput p2, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->textScale:F

    .line 3578
    iget p2, p0, Lcom/amap/api/col/3l/l;->ar:F

    iput p2, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->mapZoomScale:F

    const/4 p2, 0x3

    .line 3581
    iput p2, v3, Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;->taskThreadCount:I

    .line 3583
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {p2, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->createAMapEngineWithFrame(Lcom/autonavi/base/ae/gmap/GLMapEngine$MapViewInitParam;)V

    .line 3587
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {p2, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getMapState(I)Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object p2

    .line 3588
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapZoomer(F)V

    .line 3589
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSC()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/autonavi/base/ae/gmap/GLMapState;->setCameraDegree(F)V

    .line 3590
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSR()F

    move-result v2

    invoke-virtual {p2, v2}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapAngle(F)V

    .line 3591
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v2

    iget-object v4, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v4

    invoke-virtual {p2, v2, v3, v4, v5}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapGeoCenter(DD)V

    .line 3592
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v2, p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setMapState(ILcom/autonavi/base/ae/gmap/GLMapState;)V

    .line 3594
    invoke-virtual {p2, p3, p4, v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->calMapZoomScalefactor(III)F

    move-result p2

    iput p2, p0, Lcom/amap/api/col/3l/l;->ar:F

    .line 3597
    new-instance p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;

    invoke-direct {p2, p1, p0}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;-><init>(ILcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    .line 3598
    iget-object p3, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {p3, p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setOvelayBundle(ILcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;)V

    goto :goto_1

    .line 3601
    :cond_1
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

    invoke-direct/range {v2 .. v9}, Lcom/amap/api/col/3l/l;->a(IIIIIII)V

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    .line 3604
    :goto_1
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return p1
.end method

.method static synthetic a(Lcom/amap/api/col/3l/l;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method private a(DD)V
    .locals 8

    .line 2324
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    new-instance v7, Lcom/amap/api/col/3l/l$10;

    move-object v1, v7

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/amap/api/col/3l/l$10;-><init>(Lcom/amap/api/col/3l/l;DD)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private a(I)V
    .locals 2

    .line 2599
    iget v0, p0, Lcom/amap/api/col/3l/l;->ai:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 2600
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    .line 2601
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    goto :goto_1

    .line 2602
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->isInMapAction(I)Z

    move-result v0

    if-nez v0, :cond_4

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->au:Z

    if-eqz v0, :cond_1

    goto :goto_0

    .line 2604
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->isInMapAnimation(I)Z

    move-result p1

    const/16 v0, 0xf

    const/high16 v1, 0x41f00000    # 30.0f

    if-eqz p1, :cond_2

    .line 2605
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    invoke-virtual {p1, v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    .line 2607
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->resetTickCount(I)V

    goto :goto_1

    .line 2610
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->isGLTFAnimated()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 2611
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    invoke-virtual {p1, v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    .line 2613
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->resetTickCount(I)V

    goto :goto_1

    .line 2617
    :cond_3
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    goto :goto_1

    .line 2603
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/high16 v0, 0x42200000    # 40.0f

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    .line 2621
    :goto_1
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isWorldMapEnable()Z

    move-result p1

    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isLoadWorldGridMap()Z

    move-result v0

    if-eq p1, v0, :cond_5

    .line 2622
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->b()V

    .line 2623
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isLoadWorldGridMap()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setWorldMapEnable(Z)V

    :cond_5
    return-void
.end method

.method private a(IIIIIII)V
    .locals 8

    .line 3633
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move v6, p6

    move v7, p7

    .line 3634
    invoke-virtual/range {v0 .. v7}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setServiceViewRect(IIIIIII)V

    :cond_0
    return-void
.end method

.method private declared-synchronized a(IIIZ[Lcom/autonavi/base/ae/gmap/style/StyleItem;)V
    .locals 8

    monitor-enter p0

    .line 3067
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ax:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->a:Z

    if-eqz v0, :cond_0

    .line 3069
    invoke-direct {p0, p3}, Lcom/amap/api/col/3l/l;->e(I)V

    .line 3072
    new-instance v0, Lcom/amap/api/col/3l/l$14;

    move-object v1, v0

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/amap/api/col/3l/l$14;-><init>(Lcom/amap/api/col/3l/l;IIIZ[Lcom/autonavi/base/ae/gmap/style/StyleItem;)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-void

    .line 3086
    :cond_0
    :try_start_1
    iget-object p4, p0, Lcom/amap/api/col/3l/l;->aL:Lcom/amap/api/col/3l/l$a;

    iput p1, p4, Lcom/amap/api/col/3l/l$a;->f:I

    .line 3087
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aL:Lcom/amap/api/col/3l/l$a;

    iput p2, p1, Lcom/amap/api/col/3l/l$a;->d:I

    .line 3088
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aL:Lcom/amap/api/col/3l/l$a;

    iput p3, p1, Lcom/amap/api/col/3l/l$a;->e:I

    .line 3089
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aL:Lcom/amap/api/col/3l/l$a;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/amap/api/col/3l/l$a;->b:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 3091
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private a(IILcom/autonavi/base/amap/mapcore/FPoint;)V
    .locals 2

    .line 1674
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1678
    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_1

    .line 1679
    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getMapState(I)Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1681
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

    .line 1333
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->M:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    if-eqz v0, :cond_1

    .line 1334
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 1335
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/high16 v1, 0x42700000    # 60.0f

    sub-float/2addr p1, v1

    float-to-int p1, p1

    .line 1336
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1338
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v1

    .line 1339
    invoke-virtual {p0, v0, p1, v1}, Lcom/amap/api/col/3l/l;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 1340
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v4, v1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 1341
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    .line 1342
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/Marker;->setPosition(Lcom/amap/api/maps/model/LatLng;)V

    .line 1344
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v0, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1345
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    .line 1346
    monitor-enter p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v0, 0x0

    .line 1347
    :goto_0
    :try_start_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 1348
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    invoke-interface {v1, v2}, Lcom/amap/api/maps/AMap$OnMarkerDragListener;->onMarkerDrag(Lcom/amap/api/maps/model/Marker;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1350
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

.method static synthetic a(Lcom/amap/api/col/3l/l;Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 0

    .line 211
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/maps/model/CameraPosition;)V

    return-void
.end method

.method private a(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    .locals 1

    .line 3769
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->I:Z

    iput-boolean v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->isUseAnchor:Z

    .line 3770
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->I:Z

    if-eqz v0, :cond_0

    .line 3771
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result v0

    iput v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->anchorX:I

    .line 3772
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorY()I

    move-result v0

    iput v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->anchorY:I

    .line 3774
    :cond_0
    iget v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->width:I

    if-nez v0, :cond_1

    .line 3775
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapWidth()I

    move-result v0

    iput v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->width:I

    .line 3777
    :cond_1
    iget v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->height:I

    if-nez v0, :cond_2

    .line 3778
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapHeight()I

    move-result v0

    iput v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->height:I

    .line 3780
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iput-object v0, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->mapConfig:Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;

    return-void
.end method

.method private a(Lcom/autonavi/base/ae/gmap/GLMapState;IILcom/autonavi/amap/mapcore/DPoint;)V
    .locals 2

    .line 1615
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 1616
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 1617
    invoke-virtual {p1, p2, p3, v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->screenToP20Point(IILandroid/graphics/Point;)V

    .line 1618
    iget p1, v0, Landroid/graphics/Point;->x:I

    int-to-long p1, p1

    iget p3, v0, Landroid/graphics/Point;->y:I

    int-to-long v0, p3

    const/16 p3, 0x14

    invoke-static {p1, p2, v0, v1, p3}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->pixelsToLatLong(JJI)Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 1619
    iget-wide p2, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    iput-wide p2, p4, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    .line 1620
    iget-wide p2, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iput-wide p2, p4, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    .line 1623
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    :cond_0
    return-void
.end method

.method private a(Z)V
    .locals 4

    .line 1039
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    if-eqz v0, :cond_4

    .line 1042
    invoke-virtual {v0}, Lcom/autonavi/extra/b;->j()Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1043
    instance-of v1, v0, Ljava/lang/Boolean;

    if-eqz v1, :cond_2

    .line 1044
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    if-eqz p1, :cond_0

    .line 1046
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

    .line 1050
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 1052
    invoke-static {v2}, Lcom/amap/api/maps/MapsInitializer;->setSupportRecycleView(Z)V

    .line 1057
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    invoke-virtual {p1}, Lcom/autonavi/extra/b;->j()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1058
    instance-of v0, p1, Ljava/lang/Boolean;

    if-eqz v0, :cond_3

    .line 1059
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    move-object v1, p1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/ei;->a(Z)V

    .line 1063
    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    invoke-virtual {v0}, Lcom/autonavi/extra/b;->j()Ljava/lang/Object;

    move-result-object v0

    if-eqz p1, :cond_4

    .line 1064
    instance-of p1, p1, Ljava/lang/Integer;

    if-eqz p1, :cond_4

    .line 1065
    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3l/l;->af:I

    :cond_4
    return-void
.end method

.method private a(Z[BZ)V
    .locals 4

    .line 6520
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomStyleEnable(Z)V

    .line 6523
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isHideLogoEnable()Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 6524
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    if-nez p1, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    invoke-virtual {v0, v3}, Lcom/amap/api/col/3l/ag;->setLogoEnable(Z)V

    :cond_1
    if-eqz p1, :cond_a

    .line 6528
    iget p1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p0, p1, v2}, Lcom/amap/api/col/3l/l;->c(IZ)V

    .line 6529
    new-instance p1, Lcom/amap/api/col/3l/cz;

    invoke-direct {p1}, Lcom/amap/api/col/3l/cz;-><init>()V

    .line 6532
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->Z:Lcom/amap/api/maps/model/MyTrafficStyle;

    if-eqz v0, :cond_2

    .line 6533
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->Z:Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MyTrafficStyle;->getTrafficRoadBackgroundColor()I

    move-result v0

    const/4 v3, -0x1

    if-eq v0, v3, :cond_2

    .line 6534
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->Z:Lcom/amap/api/maps/model/MyTrafficStyle;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/MyTrafficStyle;->getTrafficRoadBackgroundColor()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/cz;->a(I)V

    .line 6540
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomTextureResourcePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const/4 v1, 0x1

    :cond_3
    const/4 v0, 0x0

    if-eqz p2, :cond_4

    .line 6548
    invoke-virtual {p1, p2, v1}, Lcom/amap/api/col/3l/cz;->a([BZ)Lcom/amap/api/col/3l/da;

    move-result-object p2

    if-eqz p2, :cond_5

    .line 6550
    invoke-virtual {p2}, Lcom/amap/api/col/3l/da;->c()[Lcom/autonavi/base/ae/gmap/style/StyleItem;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 6553
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3, v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setUseProFunction(Z)V

    goto :goto_1

    :cond_4
    move-object p2, v0

    :cond_5
    :goto_1
    if-nez v0, :cond_6

    .line 6559
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStylePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v1}, Lcom/amap/api/col/3l/cz;->a(Ljava/lang/String;Z)Lcom/amap/api/col/3l/da;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 6561
    invoke-virtual {p2}, Lcom/amap/api/col/3l/da;->c()[Lcom/autonavi/base/ae/gmap/style/StyleItem;

    move-result-object v0

    .line 6565
    :cond_6
    invoke-virtual {p1}, Lcom/amap/api/col/3l/cz;->a()I

    move-result v1

    if-eqz v1, :cond_7

    .line 6566
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/cz;->a()I

    move-result p1

    invoke-virtual {v1, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomBackgroundColor(I)V

    :cond_7
    if-eqz p2, :cond_8

    .line 6570
    invoke-virtual {p2}, Lcom/amap/api/col/3l/da;->d()Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 6572
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->al:Lcom/amap/api/col/3l/cu;

    if-eqz p1, :cond_9

    .line 6573
    invoke-virtual {p2}, Lcom/amap/api/col/3l/da;->d()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 6574
    iget-object p3, p0, Lcom/amap/api/col/3l/l;->al:Lcom/amap/api/col/3l/cu;

    invoke-virtual {p3, p1}, Lcom/amap/api/col/3l/cu;->a(Ljava/lang/String;)V

    .line 6575
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->al:Lcom/amap/api/col/3l/cu;

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/cu;->a(Lcom/amap/api/col/3l/da;)V

    .line 6576
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->al:Lcom/amap/api/col/3l/cu;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/cu;->b()V

    return-void

    .line 6580
    :cond_8
    invoke-direct {p0, v0, p3}, Lcom/amap/api/col/3l/l;->a([Lcom/autonavi/base/ae/gmap/style/StyleItem;Z)V

    :cond_9
    return-void

    .line 6583
    :cond_a
    iget p1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p0, p1, v1}, Lcom/amap/api/col/3l/l;->c(IZ)V

    .line 6584
    iget p1, p0, Lcom/amap/api/col/3l/l;->F:I

    iget-object p2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapStyleMode()I

    move-result p2

    iget-object p3, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapStyleTime()I

    move-result p3

    invoke-virtual {p0, p1, p2, p3}, Lcom/amap/api/col/3l/l;->a(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 6587
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method private a([Lcom/autonavi/base/ae/gmap/style/StyleItem;Z)V
    .locals 8

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p2, :cond_1

    if-eqz p1, :cond_0

    .line 6604
    array-length p2, p1

    if-lez p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p2, 0x1

    :goto_1
    if-eqz p2, :cond_2

    .line 6606
    iget v3, p0, Lcom/amap/api/col/3l/l;->F:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    move-object v2, p0

    move-object v7, p1

    invoke-direct/range {v2 .. v7}, Lcom/amap/api/col/3l/l;->a(IIIZ[Lcom/autonavi/base/ae/gmap/style/StyleItem;)V

    .line 6607
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {p1, v1}, Lcom/amap/api/col/3l/du;->a(Landroid/content/Context;Z)V

    return-void

    .line 6609
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/du;->a(Landroid/content/Context;Z)V

    return-void
.end method

.method private a(II)Z
    .locals 3

    .line 1168
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 1172
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->c()F

    move-result v0

    float-to-int v0, v0

    int-to-float v0, v0

    .line 1173
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMaxZoomLevel()F

    move-result v2

    cmpg-float v0, v0, v2

    if-gez v0, :cond_2

    .line 1181
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->I:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_1

    .line 1185
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ag;->isZoomInByScreenCenter()Z

    move-result v0

    if-nez v0, :cond_1

    .line 1186
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->k:Landroid/graphics/Point;

    iput p1, v0, Landroid/graphics/Point;->x:I

    .line 1187
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->k:Landroid/graphics/Point;

    iput p2, p1, Landroid/graphics/Point;->y:I

    .line 1188
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->k:Landroid/graphics/Point;

    invoke-static {v1, p1}, Lcom/amap/api/col/3l/al;->a(FLandroid/graphics/Point;)Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 1191
    invoke-static {v1, p1}, Lcom/amap/api/col/3l/al;->a(FLandroid/graphics/Point;)Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    .line 1196
    :goto_0
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->animateCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    const-string p2, "AMapDelegateImp"

    const-string v0, "onDoubleTap"

    .line 1198
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1199
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 1202
    :goto_1
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method private static a(Lcom/amap/api/maps/model/LatLngBounds;)Z
    .locals 1

    if-eqz p0, :cond_0

    .line 5517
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

    .line 7290
    iget-boolean p1, p0, Lcom/amap/api/col/3l/l;->bc:Z

    if-eqz p1, :cond_0

    const-string p1, "setCustomMapStyle \u548c setWorldVectorMapStyle \u4e0d\u80fd\u540c\u65f6\u4f7f\u7528\uff0csetCustomMapStyle\u5c06\u4e0d\u4f1a\u751f\u6548"

    .line 7291
    invoke-static {p1}, Lcom/amap/api/col/3l/dd;->a(Ljava/lang/String;)V

    return v0

    .line 7294
    :cond_0
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->bb:Z

    :cond_1
    if-eqz p2, :cond_3

    .line 7298
    iget-boolean p1, p0, Lcom/amap/api/col/3l/l;->bb:Z

    if-eqz p1, :cond_2

    const-string p1, "setCustomMapStyle \u548c setWorldVectorMapStyle \u4e0d\u80fd\u540c\u65f6\u4f7f\u7528\uff0csetWorldVectorMapStyle\u5c06\u4e0d\u4f1a\u751f\u6548"

    .line 7299
    invoke-static {p1}, Lcom/amap/api/col/3l/dd;->a(Ljava/lang/String;)V

    return v0

    .line 7302
    :cond_2
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->bc:Z

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method static synthetic b(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/q;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    return-object p0
.end method

.method private b(I)V
    .locals 1

    .line 2805
    new-instance v0, Lcom/amap/api/col/3l/l$13;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3l/l$13;-><init>(Lcom/amap/api/col/3l/l;I)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method private b(Landroid/view/MotionEvent;)V
    .locals 6

    .line 1366
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->N:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1370
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    .line 1371
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    const/high16 v1, 0x42700000    # 60.0f

    sub-float/2addr p1, v1

    float-to-int p1, p1

    .line 1372
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/GLTFOverlay;->getLatlng()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1374
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v1

    .line 1375
    invoke-virtual {p0, v0, p1, v1}, Lcom/amap/api/col/3l/l;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 1376
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v4, v1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 1377
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    .line 1378
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/GLTFOverlay;->setLatLng(Lcom/amap/api/maps/model/LatLng;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private b(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 2

    .line 667
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "en"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 668
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->c(Lcom/amap/api/maps/model/CameraPosition;)Z

    move-result p1

    .line 669
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->W:Z

    if-eq p1, v0, :cond_0

    .line 670
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->W:Z

    .line 671
    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3l/l;->b(IZ)V

    :cond_0
    return-void

    .line 674
    :cond_1
    iget-boolean p1, p0, Lcom/amap/api/col/3l/l;->W:Z

    if-nez p1, :cond_2

    const/4 p1, 0x1

    .line 675
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->W:Z

    .line 676
    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3l/l;->b(IZ)V

    :cond_2
    return-void
.end method

.method private b(Z)V
    .locals 0

    .line 1397
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->at:Z

    return-void
.end method

.method private c()F
    .locals 1

    .line 1157
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 1158
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic c(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ei;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    return-object p0
.end method

.method private c(I)V
    .locals 1

    .line 2890
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->au:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 2891
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->au:Z

    .line 2894
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_1

    .line 2895
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->renderPause()V

    .line 2898
    :cond_1
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->f(I)V

    return-void
.end method

.method private c(Landroid/view/MotionEvent;)V
    .locals 1

    .line 2310
    new-instance v0, Lcom/amap/api/col/3l/l$9;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3l/l$9;-><init>(Lcom/amap/api/col/3l/l;Landroid/view/MotionEvent;)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method private c(Lcom/amap/api/maps/model/CameraPosition;)Z
    .locals 3

    .line 683
    iget v0, p1, Lcom/amap/api/maps/model/CameraPosition;->zoom:F

    const/4 v1, 0x0

    const/high16 v2, 0x40c00000    # 6.0f

    cmpg-float v0, v0, v2

    if-gez v0, :cond_0

    return v1

    .line 688
    :cond_0
    iget-boolean p1, p1, Lcom/amap/api/maps/model/CameraPosition;->isAbroad:Z

    const/4 v0, 0x1

    if-nez p1, :cond_1

    .line 690
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_2

    .line 692
    :try_start_0
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getGeoRectangle()Lcom/autonavi/base/amap/mapcore/Rectangle;

    move-result-object p1

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/Rectangle;->getClipRect()[Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object p1

    invoke-static {p1}, Lcom/amap/api/col/3l/dq;->a([Lcom/autonavi/amap/mapcore/IPoint;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    xor-int/lit8 v1, p1, 0x1

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 694
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 695
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :cond_2
    :goto_0
    return v1
.end method

.method private d()V
    .locals 1

    .line 1260
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-nez v0, :cond_0

    return-void

    .line 1264
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->ao:Lcom/amap/api/col/3l/z;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/z;->a()V

    const/4 v0, 0x1

    .line 1265
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->ap:Z

    .line 1266
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->au:Z

    .line 1270
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->stopAnimation()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method private d(I)V
    .locals 0

    .line 2906
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->f(I)V

    .line 2908
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz p1, :cond_0

    .line 2909
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->renderResume()V

    :cond_0
    return-void
.end method

.method private d(Landroid/view/MotionEvent;)Z
    .locals 7

    const/4 v0, 0x0

    .line 2339
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v2, Lcom/amap/api/maps/AMap$OnPolylineClickListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 2340
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_1

    .line 2342
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v2

    .line 2343
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v3, p1, v2}, Lcom/amap/api/col/3l/l;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2344
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v2, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v5, v2, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v3, v4, v5, v6}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 2345
    invoke-virtual {v2}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    .line 2348
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v3, 0x2

    invoke-interface {v2, p1, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getHitOverlay(Lcom/amap/api/maps/model/LatLng;I)Lcom/amap/api/maps/model/Polyline;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2350
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2351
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

    .line 2352
    invoke-interface {v3, p1}, Lcom/amap/api/maps/AMap$OnPolylineClickListener;->onPolylineClick(Lcom/amap/api/maps/model/Polyline;)V

    goto :goto_0

    .line 2354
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

.method static synthetic d(Lcom/amap/api/col/3l/l;)Z
    .locals 0

    .line 211
    iget-boolean p0, p0, Lcom/amap/api/col/3l/l;->V:Z

    return p0
.end method

.method private e()V
    .locals 6

    const/4 v0, 0x1

    .line 1281
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->ap:Z

    const/4 v0, 0x0

    .line 1282
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->au:Z

    .line 1283
    iget-boolean v1, p0, Lcom/amap/api/col/3l/l;->R:Z

    if-eqz v1, :cond_0

    .line 1284
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->R:Z

    .line 1286
    :cond_0
    iget-boolean v1, p0, Lcom/amap/api/col/3l/l;->Q:Z

    if-eqz v1, :cond_1

    .line 1287
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->Q:Z

    .line 1289
    :cond_1
    iget-boolean v1, p0, Lcom/amap/api/col/3l/l;->S:Z

    if-eqz v1, :cond_2

    .line 1290
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->S:Z

    :cond_2
    const/4 v1, 0x0

    .line 1293
    :try_start_0
    iget-boolean v2, p0, Lcom/amap/api/col/3l/l;->M:Z

    if-eqz v2, :cond_5

    .line 1294
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v3, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 1296
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_4

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    if-eqz v3, :cond_4

    .line 1299
    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v3, 0x0

    .line 1300
    :goto_0
    :try_start_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    .line 1302
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    iget-object v5, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    invoke-interface {v4, v5}, Lcom/amap/api/maps/AMap$OnMarkerDragListener;->onMarkerDragEnd(Lcom/amap/api/maps/model/Marker;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1305
    :cond_3
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1306
    :try_start_2
    iput-object v1, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_0
    move-exception v3

    .line 1305
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v3

    .line 1308
    :cond_4
    :goto_1
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->M:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    const-string v3, "AMapDelegateImp"

    const-string v4, "OnMarkerDragListener.onMarkerDragEnd"

    .line 1311
    invoke-static {v2, v3, v4}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1312
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    .line 1315
    :cond_5
    :goto_2
    iget-boolean v2, p0, Lcom/amap/api/col/3l/l;->N:Z

    if-eqz v2, :cond_7

    .line 1316
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    if-eqz v2, :cond_6

    .line 1317
    iput-object v1, p0, Lcom/amap/api/col/3l/l;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    .line 1320
    :cond_6
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->N:Z

    :cond_7
    return-void
.end method

.method private e(I)V
    .locals 1

    .line 3098
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    .line 3102
    invoke-interface {v0}, Lcom/amap/api/col/3l/ei;->b()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 3103
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Lcom/amap/api/col/3l/ei;->g(Ljava/lang/Boolean;)V

    .line 3104
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    invoke-interface {p1}, Lcom/amap/api/col/3l/ei;->c()V

    return-void

    .line 3108
    :cond_0
    invoke-interface {v0}, Lcom/amap/api/col/3l/ei;->b()Z

    move-result p1

    if-nez p1, :cond_1

    .line 3109
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Lcom/amap/api/col/3l/ei;->g(Ljava/lang/Boolean;)V

    .line 3110
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    invoke-interface {p1}, Lcom/amap/api/col/3l/ei;->c()V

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

    .line 2368
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    .line 2369
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v1, p1, v0}, Lcom/amap/api/col/3l/l;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2370
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v3, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 2371
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    .line 2376
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v1, 0x1

    invoke-interface {v0, p1, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getHitBaseOverlay(Lcom/amap/api/maps/model/LatLng;I)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    .line 2377
    instance-of v0, p1, Lcom/amap/api/maps/model/Marker;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/amap/api/maps/model/Marker;

    .line 2378
    invoke-virtual {v0}, Lcom/amap/api/maps/model/Marker;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v3, "MARKER"

    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_7

    .line 2387
    :try_start_0
    check-cast p1, Lcom/amap/api/maps/model/Marker;

    .line 2388
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->set2Top(Ljava/lang/String;)V

    .line 2390
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v3, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 2391
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_5

    .line 2392
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2393
    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ne v3, v1, :cond_2

    .line 2395
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    invoke-interface {v3, p1}, Lcom/amap/api/maps/AMap$OnMarkerClickListener;->onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 2397
    monitor-exit v0

    return v1

    :cond_1
    move v1, v3

    goto :goto_2

    .line 2401
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    .line 2402
    invoke-interface {v5, p1}, Lcom/amap/api/maps/AMap$OnMarkerClickListener;->onMarkerClick(Lcom/amap/api/maps/model/Marker;)Z

    move-result v5

    or-int/2addr v4, v5

    goto :goto_1

    :cond_3
    if-eqz v4, :cond_4

    .line 2405
    monitor-exit v0

    return v1

    :cond_4
    move v1, v4

    .line 2409
    :goto_2
    monitor-exit v0

    goto :goto_3

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw p1

    .line 2415
    :cond_5
    :goto_3
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->showInfoWindow(Ljava/lang/String;)V

    .line 2416
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->isViewMode()Z

    move-result v0

    if-nez v0, :cond_6

    .line 2417
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 2419
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v0

    .line 2420
    iget-wide v4, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v6, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    move-object v3, p0

    move-object v8, v0

    invoke-virtual/range {v3 .. v8}, Lcom/amap/api/col/3l/l;->latlon2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 2421
    invoke-static {v0}, Lcom/amap/api/col/3l/al;->a(Landroid/graphics/Point;)Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->moveCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_6
    return v1

    :catchall_1
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "onMarkerTap"

    .line 2426
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2427
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_7
    return v2
.end method

.method static synthetic e(Lcom/amap/api/col/3l/l;)Z
    .locals 0

    .line 211
    iget-boolean p0, p0, Lcom/amap/api/col/3l/l;->av:Z

    return p0
.end method

.method private f()V
    .locals 5

    .line 1830
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 1831
    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNewMapState(I)Lcom/autonavi/amap/api/mapcore/IGLMapState;

    move-result-object v0

    check-cast v0, Lcom/autonavi/base/ae/gmap/GLMapState;

    if-eqz v0, :cond_0

    .line 1833
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v1

    .line 1834
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->recalculate()V

    .line 1835
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapGeoCenter(Lcom/autonavi/amap/mapcore/IPoint;)V

    .line 1836
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget v3, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-double v3, v3

    invoke-virtual {v2, v3, v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSX(D)V

    .line 1837
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget v3, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-double v3, v3

    invoke-virtual {v2, v3, v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSY(D)V

    .line 1838
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapZoomer()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSZ(F)V

    .line 1839
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getCameraDegree()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSC(F)V

    .line 1840
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapAngle()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSR(F)V

    .line 1841
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V

    .line 1843
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    :cond_0
    return-void
.end method

.method private f(I)V
    .locals 1

    .line 3121
    new-instance v0, Lcom/amap/api/col/3l/l$15;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3l/l$15;-><init>(Lcom/amap/api/col/3l/l;I)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method private f(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 2440
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    .line 2441
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v1, p1, v0}, Lcom/amap/api/col/3l/l;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2442
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v1, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v3, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v1, v2, v3, v4}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 2443
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    .line 2445
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v1, 0x3

    invoke-interface {v0, p1, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getHitBaseOverlay(Lcom/amap/api/maps/model/LatLng;I)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    .line 2447
    instance-of v0, p1, Lcom/amap/api/maps/model/GLTFOverlay;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2451
    :cond_0
    check-cast p1, Lcom/amap/api/maps/model/GLTFOverlay;

    .line 2453
    invoke-virtual {p1}, Lcom/amap/api/maps/model/GLTFOverlay;->isClickable()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    .line 2458
    :cond_1
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/GLTFOverlay;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->set2Top(Ljava/lang/String;)V

    .line 2460
    invoke-virtual {p1}, Lcom/amap/api/maps/model/GLTFOverlay;->tapClick()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x1

    return p1

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v2, "onGLTFTap"

    .line 2463
    invoke-static {p1, v0, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2464
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return v1
.end method

.method static synthetic f(Lcom/amap/api/col/3l/l;)Z
    .locals 1

    const/4 v0, 0x0

    .line 211
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->av:Z

    return v0
.end method

.method static synthetic g(Lcom/amap/api/col/3l/l;)Lcom/amap/api/maps/interfaces/IGlOverlayLayer;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    return-object p0
.end method

.method private g()Lcom/amap/api/maps/model/LatLng;
    .locals 8

    .line 2005
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 2006
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v0

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v2

    const/16 v4, 0x14

    invoke-static {v0, v1, v2, v3, v4}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->pixelsToLatLong(DDI)Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    .line 2007
    new-instance v7, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v4, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    const/4 v6, 0x0

    move-object v1, v7

    invoke-direct/range {v1 .. v6}, Lcom/amap/api/maps/model/LatLng;-><init>(DDZ)V

    .line 2009
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    return-object v7

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private g(I)Z
    .locals 2

    .line 3645
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    const/4 v1, 0x7

    .line 3646
    invoke-virtual {v0, p1, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getSrvViewStateBoolValue(II)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private g(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 2476
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aG:Lcom/amap/api/maps/AMap$OnMultiPointClickListener;

    if-eqz v0, :cond_1

    .line 2477
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    .line 2478
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v2, :cond_1

    .line 2479
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-virtual {p0, v2, p1, v0}, Lcom/amap/api/col/3l/l;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2480
    new-instance p1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v4, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 2481
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getMultiPointItem(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/MultiPointItem;

    move-result-object p1

    if-nez p1, :cond_0

    return v1

    .line 2485
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->aG:Lcom/amap/api/maps/AMap$OnMultiPointClickListener;

    invoke-interface {v1, p1}, Lcom/amap/api/maps/AMap$OnMultiPointClickListener;->onPointClick(Lcom/amap/api/maps/model/MultiPointItem;)Z

    move-result p1

    .line 2486
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    return p1

    :cond_1
    return v1
.end method

.method private declared-synchronized h()V
    .locals 4

    monitor-enter p0

    .line 2060
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aj:Ljava/util/List;

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2061
    :try_start_1
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->aj:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 2063
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->aj:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/col/3l/ac;

    invoke-virtual {v3}, Lcom/amap/api/col/3l/ac;->a()Lcom/amap/api/maps/model/BitmapDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Lcom/amap/api/maps/model/BitmapDescriptor;->recycle()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2065
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->aj:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2066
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

    throw v0
.end method

.method private h(I)V
    .locals 5

    .line 4369
    iput p1, p0, Lcom/amap/api/col/3l/l;->Y:I

    const/4 v0, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne p1, v2, :cond_0

    :goto_0
    const/4 p1, 0x0

    :goto_1
    const/4 v0, 0x0

    goto :goto_3

    :cond_0
    if-ne p1, v1, :cond_1

    const/4 p1, 0x0

    const/4 v0, 0x1

    goto :goto_3

    :cond_1
    if-ne p1, v0, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x4

    if-ne p1, v4, :cond_3

    const/4 p1, 0x0

    :goto_2
    const/4 v0, 0x2

    goto :goto_3

    :cond_3
    const/4 v4, 0x6

    if-ne p1, v4, :cond_4

    const/4 p1, 0x1

    goto :goto_2

    :cond_4
    const/4 v1, 0x5

    if-ne p1, v1, :cond_5

    const/4 p1, 0x0

    goto :goto_3

    .line 4391
    :cond_5
    :try_start_0
    iput v2, p0, Lcom/amap/api/col/3l/l;->Y:I

    goto :goto_0

    .line 4396
    :goto_3
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapStyleMode(I)V

    .line 4397
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapStyleTime(I)V

    .line 4398
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 4399
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->aH:Lcom/amap/api/col/3l/k;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->aH:Lcom/amap/api/col/3l/k;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/k;->d()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 4400
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aH:Lcom/amap/api/col/3l/k;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/k;->e()V

    goto :goto_4

    .line 4402
    :cond_6
    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p0, v1, v0, p1}, Lcom/amap/api/col/3l/l;->a(III)V

    .line 4403
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomStyleEnable(Z)V

    .line 4405
    :goto_4
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    invoke-virtual {p1, v2}, Lcom/amap/api/col/3l/ag;->setLogoEnable(Z)V

    goto :goto_5

    .line 4407
    :cond_7
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapLanguage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "en"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "zh_cn"

    .line 4408
    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/l;->setMapLanguage(Ljava/lang/String;)V

    .line 4410
    :cond_8
    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p0, v1, v0, p1}, Lcom/amap/api/col/3l/l;->a(III)V

    .line 4412
    :goto_5
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "setMaptype"

    .line 4414
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 4415
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 4416
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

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

    .line 2504
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v2, Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v1

    .line 2506
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->w:Lcom/amap/api/col/3l/av;

    invoke-virtual {v2, p1}, Lcom/amap/api/col/3l/av;->a(Landroid/view/MotionEvent;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 2507
    instance-of v2, p1, Lcom/amap/api/maps/model/Marker;

    if-eqz v2, :cond_1

    .line 2508
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x0

    .line 2509
    :goto_0
    :try_start_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    .line 2510
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;

    move-object v4, p1

    check-cast v4, Lcom/amap/api/maps/model/Marker;

    invoke-interface {v3, v4}, Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;->onInfoWindowClick(Lcom/amap/api/maps/model/Marker;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2512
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

.method static synthetic h(Lcom/amap/api/col/3l/l;)Z
    .locals 0

    .line 211
    iget-boolean p0, p0, Lcom/amap/api/col/3l/l;->T:Z

    return p0
.end method

.method private i()V
    .locals 8

    .line 2628
    iget v0, p0, Lcom/amap/api/col/3l/l;->U:I

    if-lez v0, :cond_2

    .line 2629
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->canStopMapRender(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 2630
    iget v1, p0, Lcom/amap/api/col/3l/l;->U:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lcom/amap/api/col/3l/l;->U:I

    if-gtz v1, :cond_0

    goto :goto_0

    .line 2638
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->renderAMap()V

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v1, 0x0

    .line 2631
    iput v1, p0, Lcom/amap/api/col/3l/l;->U:I

    .line 2633
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v3, p0, Lcom/amap/api/col/3l/l;->F:I

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapWidth()I

    move-result v6

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapHeight()I

    move-result v7

    invoke-virtual/range {v2 .. v7}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getScreenShot(IIIII)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 2634
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    const/16 v3, 0xf

    invoke-virtual {v2, v3, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 2635
    iput v0, v1, Landroid/os/Message;->arg1:I

    .line 2636
    invoke-virtual {v1}, Landroid/os/Message;->sendToTarget()V

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic i(Lcom/amap/api/col/3l/l;)Z
    .locals 1

    const/4 v0, 0x0

    .line 211
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->T:Z

    return v0
.end method

.method static synthetic j(Lcom/amap/api/col/3l/l;)I
    .locals 0

    .line 211
    iget p0, p0, Lcom/amap/api/col/3l/l;->F:I

    return p0
.end method

.method private j()V
    .locals 9

    .line 2644
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 2648
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getMapState(I)Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 2652
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getViewMatrix()[F

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->getViewMatrix([F)V

    .line 2653
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getProjectionMatrix()[F

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->getProjectionMatrix([F)V

    .line 2654
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->updateFinalMatrix()V

    .line 2657
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapGeoCenter()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v1

    .line 2658
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget-wide v3, v1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-virtual {v2, v3, v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSX(D)V

    .line 2659
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget-wide v3, v1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    invoke-virtual {v2, v3, v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSY(D)V

    .line 2660
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapZoomer()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSZ(F)V

    .line 2661
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getCameraDegree()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSC(F)V

    .line 2662
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapAngle()F

    move-result v3

    invoke-virtual {v2, v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSR(F)V

    .line 2665
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->getSkyHeight()F

    move-result v0

    invoke-virtual {v2, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setSkyHeight(F)V

    .line 2667
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isMapStateChange()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 2669
    iget-wide v2, v1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    iget-wide v0, v1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    const/16 v4, 0x14

    invoke-static {v2, v3, v0, v1, v4}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->pixelsToLatLong(DDI)Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    .line 2670
    new-instance v1, Lcom/amap/api/maps/model/CameraPosition;

    new-instance v8, Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v5, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    const/4 v7, 0x0

    move-object v2, v8

    invoke-direct/range {v2 .. v7}, Lcom/amap/api/maps/model/LatLng;-><init>(DDZ)V

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2671
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v2

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSC()F

    move-result v3

    iget-object v4, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2672
    invoke-virtual {v4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSR()F

    move-result v4

    invoke-direct {v1, v8, v2, v3, v4}, Lcom/amap/api/maps/model/CameraPosition;-><init>(Lcom/amap/api/maps/model/LatLng;FFF)V

    .line 2675
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    .line 2677
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v2, 0xa

    .line 2678
    iput v2, v0, Landroid/os/Message;->what:I

    .line 2679
    iput-object v1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 2680
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    const/4 v0, 0x1

    .line 2682
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->av:Z

    .line 2683
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->redrawInfoWindow()V

    .line 2689
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/ag;->isZoomControlsEnabled()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isNeedUpdateZoomControllerState()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2690
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v3, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 2691
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_2

    .line 2692
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/4 v3, 0x0

    .line 2693
    :goto_0
    :try_start_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 2694
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    iget-object v5, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v5}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v5

    invoke-interface {v4, v5}, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;->invalidateZoomController(F)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2696
    :cond_1
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    throw v0

    .line 2700
    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getChangeGridRatio()D

    move-result-wide v3

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    cmpl-double v1, v3, v5

    if-eqz v1, :cond_3

    .line 2701
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->b()V

    .line 2707
    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/ag;->isCompassEnabled()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isTiltChanged()Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 2708
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isBearingChanged()Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_2

    :cond_4
    const/4 v0, 0x0

    :cond_5
    :goto_2
    if-eqz v0, :cond_7

    .line 2711
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v1, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 2712
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_7

    .line 2713
    monitor-enter v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const/4 v1, 0x0

    .line 2714
    :goto_3
    :try_start_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_6

    .line 2715
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-interface {v3}, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;->invalidateCompassView()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 2717
    :cond_6
    monitor-exit v0

    goto :goto_4

    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    throw v1

    .line 2721
    :cond_7
    :goto_4
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ag;->isScaleControlsEnabled()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 2722
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v1, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 2723
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_9

    .line 2724
    monitor-enter v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 2725
    :goto_5
    :try_start_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_8

    .line 2726
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-interface {v1}, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;->invalidateScaleView()V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 2728
    :cond_8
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

    :cond_9
    return-void

    :catchall_3
    move-exception v0

    .line 2732
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    .line 2736
    :cond_a
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->au:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getAnimateionsCount()I

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getStateMessageCount()I

    move-result v0

    if-nez v0, :cond_b

    .line 2737
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->onChangeFinish()V

    :cond_b
    return-void
.end method

.method static synthetic k(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/av;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/amap/api/col/3l/l;->w:Lcom/amap/api/col/3l/av;

    return-object p0
.end method

.method private k()V
    .locals 7

    .line 2750
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->J:Z

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 2751
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 2752
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->J:Z

    .line 2754
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->b()V

    .line 2758
    :cond_0
    iget-wide v2, p0, Lcom/amap/api/col/3l/l;->bf:J

    const-wide/16 v4, 0x2

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    const-wide/16 v0, 0x1

    add-long/2addr v2, v0

    .line 2759
    iput-wide v2, p0, Lcom/amap/api/col/3l/l;->bf:J

    return-void

    .line 2762
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    invoke-interface {v0}, Lcom/amap/api/col/3l/ei;->d()Lcom/amap/api/col/3l/ed;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 2763
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ed;->getVisibility()I

    move-result v2

    const/16 v3, 0x8

    if-eq v2, v3, :cond_2

    .line 2766
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 2767
    iget-object v4, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    iget-wide v5, p0, Lcom/amap/api/col/3l/l;->aI:J

    sub-long/2addr v2, v5

    invoke-static {v4, v2, v3}, Lcom/amap/api/col/3l/du;->a(Landroid/content/Context;J)V

    .line 2769
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    new-instance v3, Lcom/amap/api/col/3l/l$12;

    invoke-direct {v3, p0, v0}, Lcom/amap/api/col/3l/l$12;-><init>(Lcom/amap/api/col/3l/l;Lcom/amap/api/col/3l/ed;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2790
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v2, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {v0, v2, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setStyleChangeGradualEnable(IZ)V

    :cond_2
    return-void
.end method

.method static synthetic l(Lcom/amap/api/col/3l/l;)I
    .locals 0

    .line 211
    iget p0, p0, Lcom/amap/api/col/3l/l;->aC:I

    return p0
.end method

.method private l()V
    .locals 2

    .line 2958
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    .line 2959
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->resetTickCount(I)V

    :cond_0
    return-void
.end method

.method static synthetic m(Lcom/amap/api/col/3l/l;)I
    .locals 0

    .line 211
    iget p0, p0, Lcom/amap/api/col/3l/l;->aD:I

    return p0
.end method

.method private m()V
    .locals 1

    .line 2979
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->isRenderPause()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2980
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->requestRender()V

    :cond_0
    return-void
.end method

.method private n()V
    .locals 2

    .line 3015
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ad:Z

    if-nez v0, :cond_0

    .line 3017
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aa:Ljava/lang/Thread;

    const-string v1, "AuthThread"

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 3018
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aa:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x1

    .line 3019
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->ad:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3021
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 3022
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method static synthetic n(Lcom/amap/api/col/3l/l;)Z
    .locals 0

    .line 211
    iget-boolean p0, p0, Lcom/amap/api/col/3l/l;->H:Z

    return p0
.end method

.method private o()V
    .locals 2

    .line 3032
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ae:Z

    if-nez v0, :cond_1

    .line 3034
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->ab:Ljava/lang/Thread;

    if-nez v0, :cond_0

    .line 3035
    new-instance v0, Lcom/amap/api/col/3l/r;

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {v0, v1, p0}, Lcom/amap/api/col/3l/r;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/l;->ab:Ljava/lang/Thread;

    .line 3037
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->ab:Ljava/lang/Thread;

    const-string v1, "AuthProThread"

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setName(Ljava/lang/String;)V

    .line 3038
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->ab:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x1

    .line 3039
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->ae:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3041
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 3042
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_1
    return-void
.end method

.method static synthetic o(Lcom/amap/api/col/3l/l;)Z
    .locals 0

    .line 211
    iget-boolean p0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    return p0
.end method

.method static synthetic p(Lcom/amap/api/col/3l/l;)Lcom/autonavi/base/ae/gmap/GLMapRender;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    return-object p0
.end method

.method private p()V
    .locals 8

    .line 5529
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getLimitLatLngBounds()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    .line 5530
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v1, :cond_0

    invoke-static {v0}, Lcom/amap/api/col/3l/l;->a(Lcom/amap/api/maps/model/LatLngBounds;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 5531
    new-instance v1, Lcom/autonavi/base/ae/gmap/GLMapState;

    iget v2, p0, Lcom/amap/api/col/3l/l;->F:I

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeInstance()J

    move-result-wide v3

    invoke-direct {v1, v2, v3, v4}, Lcom/autonavi/base/ae/gmap/GLMapState;-><init>(IJ)V

    .line 5533
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v2

    .line 5534
    iget-object v3, v0, Lcom/amap/api/maps/model/LatLngBounds;->northeast:Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v3, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-object v5, v0, Lcom/amap/api/maps/model/LatLngBounds;->northeast:Lcom/amap/api/maps/model/LatLng;

    iget-wide v5, v5, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v3, v4, v5, v6, v2}, Lcom/autonavi/base/ae/gmap/GLMapState;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 5536
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v3

    .line 5537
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

    .line 5541
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setLimitIPoints([Lcom/autonavi/amap/mapcore/IPoint;)V

    .line 5543
    invoke-virtual {v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 5549
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 5551
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setLimitIPoints([Lcom/autonavi/amap/mapcore/IPoint;)V

    return-void
.end method

.method static synthetic q(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/l$b;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/amap/api/col/3l/l;->aE:Lcom/amap/api/col/3l/l$b;

    return-object p0
.end method

.method private q()V
    .locals 1

    .line 5926
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 5927
    invoke-virtual {v0}, Lcom/amap/api/col/3l/q;->a()V

    :cond_0
    return-void
.end method

.method static synthetic r(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/au;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/amap/api/col/3l/l;->bg:Lcom/amap/api/col/3l/au;

    return-object p0
.end method

.method private r()V
    .locals 1

    .line 7308
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aF:Lcom/amap/api/col/3l/cq;

    if-eqz v0, :cond_0

    .line 7310
    invoke-virtual {v0}, Lcom/amap/api/col/3l/cq;->a()V

    const/4 v0, 0x0

    .line 7311
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->aF:Lcom/amap/api/col/3l/cq;

    :cond_0
    return-void
.end method

.method static synthetic s(Lcom/amap/api/col/3l/l;)Lcom/amap/api/col/3l/ag;
    .locals 0

    .line 211
    iget-object p0, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    return-object p0
.end method


# virtual methods
.method public final a(Landroid/util/Size;)Landroid/util/Size;
    .locals 11

    .line 6918
    new-instance v0, Landroid/util/Size;

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapHeight()I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/util/Size;-><init>(II)V

    .line 6920
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getNativeEngineID()I

    move-result v4

    .line 6921
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v7

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v8

    .line 6922
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v9

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v10

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v3, p0

    .line 6920
    invoke-direct/range {v3 .. v10}, Lcom/amap/api/col/3l/l;->a(IIIIIII)V

    .line 6924
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    .line 6925
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v2

    .line 6926
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 6927
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getGLMapView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 6928
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    invoke-interface {v2}, Lcom/amap/api/col/3l/ei;->f()Lcom/amap/api/col/3l/el;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/amap/api/col/3l/el;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 6929
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    invoke-virtual {p0, v1, p1}, Lcom/amap/api/col/3l/l;->changeSize(II)V

    const/4 p1, 0x0

    .line 6930
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->b(Z)V

    return-object v0
.end method

.method public final a()V
    .locals 1

    .line 6417
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    if-eqz v0, :cond_0

    .line 6418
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

    .line 3059
    :try_start_0
    invoke-direct/range {v0 .. v5}, Lcom/amap/api/col/3l/l;->a(IIIZ[Lcom/autonavi/base/ae/gmap/style/StyleItem;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3060
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final a(IZ)V
    .locals 1

    .line 3176
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ax:Z

    if-eqz v0, :cond_0

    .line 3177
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 3178
    new-instance v0, Lcom/amap/api/col/3l/l$16;

    invoke-direct {v0, p0, p1, p2}, Lcom/amap/api/col/3l/l$16;-><init>(Lcom/amap/api/col/3l/l;IZ)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    .line 3189
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aN:Lcom/amap/api/col/3l/l$a;

    iput-boolean p2, v0, Lcom/amap/api/col/3l/l$a;->c:Z

    .line 3190
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->aN:Lcom/amap/api/col/3l/l$a;

    const/4 v0, 0x1

    iput-boolean v0, p2, Lcom/amap/api/col/3l/l$a;->b:Z

    .line 3191
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->aN:Lcom/amap/api/col/3l/l$a;

    iput p1, p2, Lcom/amap/api/col/3l/l$a;->f:I

    return-void
.end method

.method protected final a(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 4

    .line 5572
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getChangedCounter()I

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 5581
    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->au:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getAnimateionsCount()I

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getStateMessageCount()I

    move-result v0

    if-nez v0, :cond_6

    .line 5586
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->v:Lcom/amap/api/maps/model/AMapGestureListener;

    if-eqz v0, :cond_1

    .line 5587
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->v:Lcom/amap/api/maps/model/AMapGestureListener;

    invoke-interface {v0}, Lcom/amap/api/maps/model/AMapGestureListener;->onMapStable()V

    .line 5590
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->isEnabled()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v0, :cond_2

    return-void

    .line 5595
    :cond_2
    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 5596
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v1, :cond_5

    if-nez p1, :cond_3

    .line 5599
    :try_start_2
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :try_start_3
    const-string v2, "AMapDelegateImp"

    const-string v3, "cameraChangeFinish"

    .line 5601
    invoke-static {v1, v2, v3}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 5602
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 5605
    :cond_3
    :goto_0
    monitor-enter v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 5606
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

    .line 5607
    invoke-interface {v2, p1}, Lcom/amap/api/maps/AMap$OnCameraChangeListener;->onCameraChangeFinish(Lcom/amap/api/maps/model/CameraPosition;)V

    goto :goto_1

    .line 5609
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

    .line 5617
    :catchall_2
    :cond_5
    :goto_2
    :try_start_6
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->resetChangedCounter()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :cond_6
    return-void

    :catchall_3
    move-exception p1

    .line 5625
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 5626
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_7
    :goto_3
    return-void
.end method

.method public final a(Ljava/lang/String;Lcom/amap/api/col/3l/da;)V
    .locals 0

    .line 6596
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->setCustomTextureResourcePath(Ljava/lang/String;)V

    .line 6597
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result p1

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 6598
    invoke-virtual {p2}, Lcom/amap/api/col/3l/da;->c()[Lcom/autonavi/base/ae/gmap/style/StyleItem;

    move-result-object p1

    const/4 p2, 0x0

    .line 6599
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/l;->a([Lcom/autonavi/base/ae/gmap/style/StyleItem;Z)V

    :cond_0
    return-void
.end method

.method public final accelerateNetworkInChinese(Z)V
    .locals 1

    .line 5141
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    if-eqz v0, :cond_0

    .line 5142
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

    .line 4268
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4269
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v1, "AMAP3DMODELTILE"

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4270
    new-instance v1, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v1, v2, p1, v0}, Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/amap3dmodeltile/AMap3DModelTileOverlayOptions;Ljava/lang/String;)V

    .line 4271
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v2, v0, v1, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p1

    .line 4274
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final addAMapAppResourceListener(Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;)V
    .locals 2

    .line 7224
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7225
    const-class v1, Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 4022
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4024
    invoke-virtual {p1}, Lcom/amap/api/maps/model/ArcOptions;->clone()Lcom/amap/api/maps/model/ArcOptions;

    move-result-object p1

    .line 4025
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "ARC"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4026
    new-instance v2, Lcom/amap/api/maps/model/Arc;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/Arc;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/ArcOptions;Ljava/lang/String;)V

    .line 4027
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v3, :cond_1

    .line 4028
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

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

    .line 4032
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addBuildingOverlay()Lcom/amap/api/maps/model/BuildingOverlay;
    .locals 5

    const/4 v0, 0x0

    .line 3891
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3l/du;->h(Landroid/content/Context;)V

    .line 3892
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "BUILDINGOVERLAY"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3893
    new-instance v2, Lcom/amap/api/maps/model/BuildingOverlay;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, v1}, Lcom/amap/api/maps/model/BuildingOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Ljava/lang/String;)V

    .line 3895
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    const-string v4, "buildingOverlayTotalOptions"

    .line 3897
    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    if-nez v3, :cond_0

    return-object v0

    .line 3901
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    const/4 v4, 0x1

    .line 3902
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 3903
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    .line 3904
    iget-object v4, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v4, :cond_1

    instance-of v4, v3, Lcom/amap/api/maps/model/BaseOptions;

    if-eqz v4, :cond_1

    .line 3905
    iget-object v4, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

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

    .line 3909
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 3910
    invoke-static {v1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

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

    .line 4000
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4002
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CircleOptions;->clone()Lcom/amap/api/maps/model/CircleOptions;

    move-result-object p1

    .line 4003
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "CIRCLE"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4004
    new-instance v2, Lcom/amap/api/maps/model/Circle;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/Circle;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/CircleOptions;Ljava/lang/String;)V

    .line 4005
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v3, :cond_1

    .line 4006
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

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

    .line 4010
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addContourLineOverlay(Lcom/amap/api/col/3l/eo;)Lcom/amap/api/col/3l/ep;
    .locals 3

    .line 4283
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v1, "CONTOURLINE"

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4284
    new-instance v1, Lcom/amap/api/col/3l/ep;

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v1, v2, p1, v0}, Lcom/amap/api/col/3l/ep;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/col/3l/eo;Ljava/lang/String;)V

    .line 4285
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v2, v0, v1, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception p1

    .line 4288
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final addCrossVector(Lcom/amap/api/maps/model/CrossOverlayOptions;)Lcom/amap/api/maps/model/CrossOverlay;
    .locals 3

    if-eqz p1, :cond_2

    .line 6245
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CrossOverlayOptions;->getRes()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 6249
    :cond_0
    new-instance v0, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;

    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v1, v2, p0}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;-><init>(ILandroid/content/Context;Lcom/autonavi/amap/mapcore/interfaces/IAMap;)V

    if-eqz p1, :cond_1

    .line 6251
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CrossOverlayOptions;->getAttribute()Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->setAttribute(Lcom/autonavi/ae/gmap/gloverlay/AVectorCrossAttr;)V

    .line 6253
    :cond_1
    new-instance v1, Lcom/amap/api/col/3l/l$36;

    invoke-direct {v1, p0, v0}, Lcom/amap/api/col/3l/l$36;-><init>(Lcom/amap/api/col/3l/l;Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;)V

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    .line 6264
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CrossOverlayOptions;->getRes()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/gloverlay/CrossVectorOverlay;->resumeMarker(Landroid/graphics/Bitmap;)V

    .line 6265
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

    .line 3917
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 3918
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v1, "GL3DMODEL"

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 3919
    new-instance v1, Lcom/amap/api/maps/model/GL3DModel;

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v1, v2, p1, v0}, Lcom/amap/api/maps/model/GL3DModel;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/GL3DModelOptions;Ljava/lang/String;)V

    .line 3920
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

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

    .line 4246
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3l/x;->a()Lcom/amap/api/col/3l/x;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/col/3l/x;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/amap/api/col/3l/x;->a()Lcom/amap/api/col/3l/x;

    move-result-object v1

    const-string v2, "feature_gltf"

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/x;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 4247
    new-instance p1, Lcom/amap/api/maps/AMapException;

    const-string v1, "GLTF\u529f\u80fd\u4e0d\u652f\u6301"

    invoke-direct {p1, v1}, Lcom/amap/api/maps/AMapException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-object v0

    .line 4250
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4251
    invoke-virtual {p1}, Lcom/amap/api/maps/model/GLTFOverlayOptions;->clone()Lcom/amap/api/maps/model/GLTFOverlayOptions;

    move-result-object p1

    .line 4252
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "GLTFOVERLAY"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4253
    new-instance v2, Lcom/amap/api/maps/model/GLTFOverlay;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/GLTFOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/GLTFOverlayOptions;Ljava/lang/String;)V

    .line 4254
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception p1

    .line 4257
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addGestureMapMessage(ILcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;)V
    .locals 7

    .line 2871
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 2873
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->I:Z

    iput-boolean v0, p2, Lcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;->isUseAnchor:Z

    .line 2874
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result v0

    iput v0, p2, Lcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;->anchorX:I

    .line 2875
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorY()I

    move-result v0

    iput v0, p2, Lcom/autonavi/base/amap/mapcore/message/AbstractGestureMapMessage;->anchorY:I

    .line 2876
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ag;->isGestureScaleByMapCenter()Z

    move-result v4

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result v5

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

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

    .line 4045
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4047
    invoke-virtual {p1}, Lcom/amap/api/maps/model/GroundOverlayOptions;->clone()Lcom/amap/api/maps/model/GroundOverlayOptions;

    move-result-object p1

    .line 4048
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "GROUNDOVERLAY"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4049
    new-instance v2, Lcom/amap/api/maps/model/GroundOverlay;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/GroundOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/GroundOverlayOptions;Ljava/lang/String;)V

    .line 4050
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v3, :cond_1

    .line 4051
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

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

    .line 4055
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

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

    .line 4226
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    if-nez p1, :cond_0

    return-object v0

    .line 4232
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "HEATMAPGRIDLAYER"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4233
    new-instance v2, Lcom/amap/api/maps/model/HeatMapGridLayer;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/HeatMapGridLayer;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/HeatMapGridLayerOptions;Ljava/lang/String;)V

    .line 4234
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/HeatMapGridLayer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 4237
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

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

    .line 4206
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    if-nez p1, :cond_0

    return-object v0

    .line 4212
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "HEATMAPLAYER"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4213
    new-instance v2, Lcom/amap/api/maps/model/HeatMapLayer;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/HeatMapLayer;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/HeatMapLayerOptions;Ljava/lang/String;)V

    .line 4214
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/HeatMapLayer;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 4217
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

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

    .line 4189
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3l/x;->a()Lcom/amap/api/col/3l/x;

    move-result-object v1

    invoke-virtual {v1}, Lcom/amap/api/col/3l/x;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/amap/api/col/3l/x;->a()Lcom/amap/api/col/3l/x;

    move-result-object v1

    const-string v2, "feature_mvt"

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/x;->a(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 4190
    new-instance p1, Lcom/amap/api/maps/AMapException;

    const-string v1, "MVT\u529f\u80fd\u4e0d\u652f\u6301"

    invoke-direct {p1, v1}, Lcom/amap/api/maps/AMapException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-object v0

    .line 4193
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "MVTTILEOVERLAY"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4194
    new-instance v2, Lcom/amap/api/maps/model/MVTTileOverlay;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/MVTTileOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/MVTTileOverlayOptions;Ljava/lang/String;)V

    .line 4195
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception p1

    .line 4198
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4088
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4089
    invoke-virtual {p1}, Lcom/amap/api/maps/model/MarkerOptions;->clone()Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v0

    .line 4090
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "MARKER"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4091
    new-instance v2, Lcom/amap/api/maps/model/Marker;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, v0, v1}, Lcom/amap/api/maps/model/Marker;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/MarkerOptions;Ljava/lang/String;)V

    .line 4092
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v3, v1, v2, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v2

    :catchall_0
    move-exception v0

    .line 4095
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 4096
    sget-object v1, Lcom/amap/api/col/3l/dy;->d:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "addMarker failed "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, p1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/maps/model/MarkerOptions;)V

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

    .line 4129
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4131
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4132
    invoke-static {}, Lcom/amap/api/maps/model/LatLngBounds;->builder()Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v1

    const/4 v2, 0x0

    .line 4133
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_1

    .line 4134
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/model/MarkerOptions;

    .line 4135
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 4136
    invoke-virtual {p0, v3}, Lcom/amap/api/col/3l/l;->addMarker(Lcom/amap/api/maps/model/MarkerOptions;)Lcom/amap/api/maps/model/Marker;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 4137
    invoke-virtual {v3}, Lcom/amap/api/maps/model/MarkerOptions;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 4138
    invoke-virtual {v3}, Lcom/amap/api/maps/model/MarkerOptions;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 4142
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_2

    .line 4143
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMainHandler()Landroid/os/Handler;

    move-result-object p2

    new-instance v2, Lcom/amap/api/col/3l/l$19;

    invoke-direct {v2, p0, v1}, Lcom/amap/api/col/3l/l$19;-><init>(Lcom/amap/api/col/3l/l;Lcom/amap/api/maps/model/LatLngBounds$Builder;)V

    const-wide/16 v3, 0x32

    invoke-virtual {p2, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-object v0

    :catchall_0
    move-exception p2

    .line 4158
    invoke-static {p2}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 4160
    sget-object v0, Lcom/amap/api/col/3l/dy;->d:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "addMarkers failed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2, p1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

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

    .line 4067
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4069
    invoke-virtual {p1}, Lcom/amap/api/maps/model/MultiPointOverlayOptions;->clone()Lcom/amap/api/maps/model/MultiPointOverlayOptions;

    move-result-object p1

    .line 4070
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "MULTIOVERLAY"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4071
    new-instance v2, Lcom/amap/api/maps/model/MultiPointOverlay;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/MultiPointOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/MultiPointOverlayOptions;Ljava/lang/String;)V

    .line 4072
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v3, :cond_1

    .line 4073
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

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
    .locals 1

    const/4 v0, 0x0

    return-object v0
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

    .line 3952
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 3954
    invoke-virtual {p1}, Lcom/amap/api/maps/model/NavigateArrowOptions;->clone()Lcom/amap/api/maps/model/NavigateArrowOptions;

    move-result-object p1

    .line 3955
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "NAVIGATEARROW"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3956
    new-instance v2, Lcom/amap/api/maps/model/NavigateArrow;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/NavigateArrow;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/NavigateArrowOptions;Ljava/lang/String;)V

    .line 3957
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v3, :cond_1

    .line 3958
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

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

    .line 3962
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public final addOnCameraChangeListener(Lcom/amap/api/maps/AMap$OnCameraChangeListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 7047
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7048
    const-class v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7117
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7118
    const-class v1, Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7109
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7110
    const-class v1, Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7054
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7055
    const-class v1, Lcom/amap/api/maps/AMap$OnMapClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnMapLoadedListener(Lcom/amap/api/maps/AMap$OnMapLoadedListener;)V
    .locals 2

    .line 7068
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7069
    const-class v1, Lcom/amap/api/maps/AMap$OnMapLoadedListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7102
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7103
    const-class v1, Lcom/amap/api/maps/AMap$OnMapLongClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7075
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7076
    const-class v1, Lcom/amap/api/maps/AMap$OnMapTouchListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7082
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7083
    const-class v1, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOnMarkerDragListener(Lcom/amap/api/maps/AMap$OnMarkerDragListener;)V
    .locals 2

    .line 7061
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7062
    const-class v1, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7125
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7126
    const-class v1, Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7096
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7097
    const-class v1, Lcom/amap/api/maps/AMap$OnPOIClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7089
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7090
    const-class v1, Lcom/amap/api/maps/AMap$OnPolylineClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final addOverlayTexture(ILcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;)V
    .locals 8

    .line 6287
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_2

    .line 6288
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getOverlayBundle(I)Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_2

    .line 6292
    iget-object v0, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_1

    goto :goto_0

    .line 6295
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0, p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->addOverlayTexture(ILcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;)V

    .line 6296
    iget v2, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mId:I

    iget v3, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mAnchor:I

    iget v4, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mXRatio:F

    iget v5, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mYRatio:F

    iget-object p1, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mBitmap:Landroid/graphics/Bitmap;

    .line 6300
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    iget-object p1, p2, Lcom/autonavi/base/ae/gmap/gloverlay/GLTextureProperty;->mBitmap:Landroid/graphics/Bitmap;

    .line 6301
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    .line 6296
    invoke-virtual/range {v1 .. v7}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;->addOverlayTextureItem(IIFFII)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    :cond_2
    :goto_0
    return-void

    :catchall_0
    move-exception p1

    .line 6305
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final addParticleOverlay(Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;)Lcom/amap/api/maps/model/particle/ParticleOverlay;
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 3932
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 3933
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {v1}, Lcom/amap/api/col/3l/du;->c(Landroid/content/Context;)V

    .line 3934
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "PARTICLEOVERLAY"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3935
    new-instance v2, Lcom/amap/api/maps/model/particle/ParticleOverlay;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/particle/ParticleOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/particle/ParticleOverlayOptions;Ljava/lang/String;)V

    .line 3936
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    check-cast p1, Lcom/amap/api/maps/model/particle/ParticleOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p1

    .line 3939
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 3940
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

    .line 3975
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 3977
    invoke-virtual {p1}, Lcom/amap/api/maps/model/PolygonOptions;->clone()Lcom/amap/api/maps/model/PolygonOptions;

    move-result-object v1

    .line 3978
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v3, "POLYGON"

    invoke-interface {v2, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 3979
    new-instance v3, Lcom/amap/api/maps/model/Polygon;

    iget-object v4, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v3, v4, v1, v2}, Lcom/amap/api/maps/model/Polygon;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/PolygonOptions;Ljava/lang/String;)V

    .line 3981
    iget-object v4, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v4, :cond_1

    .line 3982
    iget-object v4, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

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

    .line 3986
    invoke-static {v1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 3987
    sget-object v2, Lcom/amap/api/col/3l/dy;->d:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "addPolygon failed "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, p1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/maps/model/PolygonOptions;)V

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

    .line 3873
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 3875
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v2, "POLYLINE"

    invoke-interface {v1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 3876
    new-instance v2, Lcom/amap/api/maps/model/Polyline;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, p1, v1}, Lcom/amap/api/maps/model/Polyline;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/PolylineOptions;Ljava/lang/String;)V

    .line 3878
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v3, v1, v2, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object v1

    check-cast v1, Lcom/amap/api/maps/model/Polyline;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception v1

    .line 3881
    invoke-static {v1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 3882
    sget-object v2, Lcom/amap/api/col/3l/dy;->d:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "addPolyline failed "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, p1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;Lcom/amap/api/maps/model/PolylineOptions;)V

    return-object v0
.end method

.method public final addText(Lcom/amap/api/maps/model/TextOptions;)Lcom/amap/api/maps/model/Text;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4106
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4108
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v1, "TEXT"

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4109
    invoke-virtual {p1}, Lcom/amap/api/maps/model/TextOptions;->clone()Lcom/amap/api/maps/model/TextOptions;

    move-result-object p1

    .line 4111
    invoke-static {p1}, Lcom/amap/api/col/3l/co;->a(Lcom/amap/api/maps/model/TextOptions;)Lcom/amap/api/maps/model/MarkerOptions;

    move-result-object v1

    .line 4112
    new-instance v2, Lcom/amap/api/maps/model/Marker;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v2, v3, v1, v0}, Lcom/amap/api/maps/model/Marker;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/MarkerOptions;Ljava/lang/String;)V

    .line 4114
    invoke-virtual {p1}, Lcom/amap/api/maps/model/TextOptions;->getObject()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/amap/api/maps/model/Marker;->setObject(Ljava/lang/Object;)V

    .line 4115
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v3, v0, v2, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;

    .line 4116
    new-instance v0, Lcom/amap/api/maps/model/Text;

    invoke-direct {v0, v2, p1}, Lcom/amap/api/maps/model/Text;-><init>(Lcom/amap/api/maps/model/Marker;Lcom/amap/api/maps/model/TextOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v0

    :catchall_0
    move-exception p1

    .line 4120
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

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

    .line 4169
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/maps/model/TileOverlayOptions;->getTileProvider()Lcom/amap/api/maps/model/TileProvider;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4170
    instance-of v0, v0, Lcom/amap/api/maps/model/HeatmapTileProvider;

    if-eqz v0, :cond_0

    .line 4171
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/du;->a(Landroid/content/Context;)V

    .line 4174
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const-string v1, "TILEOVERLAY"

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->createId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4175
    new-instance v1, Lcom/amap/api/maps/model/TileOverlay;

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-direct {v1, v2, p1, v0}, Lcom/amap/api/maps/model/TileOverlay;-><init>(Lcom/amap/api/maps/interfaces/IGlOverlayLayer;Lcom/amap/api/maps/model/TileOverlayOptions;Ljava/lang/String;)V

    .line 4176
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v2, v0, v1, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->addOverlayObject(Ljava/lang/String;Lcom/amap/api/maps/model/BaseOverlay;Lcom/amap/api/maps/model/BaseOptions;)Lcom/amap/api/maps/model/BaseOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception p1

    .line 4180
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method public final afterAnimation()V
    .locals 0

    .line 6199
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->redrawInfoWindow()V

    return-void
.end method

.method public final afterDrawFrame(ILcom/autonavi/base/ae/gmap/GLMapState;)V
    .locals 2

    .line 6168
    invoke-virtual {p2}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapZoomer()F

    move-result p2

    .line 6171
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->isInMapAction(I)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->isInMapAnimation(I)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_3

    .line 6175
    iget p1, p0, Lcom/amap/api/col/3l/l;->ai:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_2

    .line 6177
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    goto :goto_1

    .line 6179
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    .line 6184
    :goto_1
    iget p1, p0, Lcom/amap/api/col/3l/l;->aq:F

    cmpl-float p1, p1, p2

    if-eqz p1, :cond_3

    .line 6185
    iput p2, p0, Lcom/amap/api/col/3l/l;->aq:F

    .line 6190
    :cond_3
    iget-boolean p1, p0, Lcom/amap/api/col/3l/l;->az:Z

    if-nez p1, :cond_4

    .line 6191
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->az:Z

    :cond_4
    return-void
.end method

.method public final afterDrawLabel(ILcom/autonavi/base/ae/gmap/GLMapState;)V
    .locals 2

    .line 6123
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->j()V

    .line 6124
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_0

    .line 6125
    invoke-virtual {p1}, Lcom/autonavi/extra/b;->e()V

    .line 6130
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_1

    .line 6131
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->pushRendererState()V

    .line 6136
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget p2, p0, Lcom/amap/api/col/3l/l;->af:I

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->i:Z

    const/4 v1, 0x1

    invoke-interface {p1, v1, p2, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->draw(IIZ)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 6137
    iget p1, p0, Lcom/amap/api/col/3l/l;->bd:I

    goto :goto_0

    :cond_2
    iget p1, p0, Lcom/amap/api/col/3l/l;->bd:I

    add-int/2addr p1, v1

    :goto_0
    iput p1, p0, Lcom/amap/api/col/3l/l;->bd:I

    .line 6139
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_3

    .line 6140
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->popRendererState()V

    :cond_3
    return-void
.end method

.method public final afterRendererOver(ILcom/autonavi/base/ae/gmap/GLMapState;)V
    .locals 2

    .line 6150
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_0

    .line 6151
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->pushRendererState()V

    .line 6154
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 p2, 0x2

    iget v0, p0, Lcom/amap/api/col/3l/l;->af:I

    iget-boolean v1, p0, Lcom/amap/api/col/3l/l;->i:Z

    invoke-interface {p1, p2, v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->draw(IIZ)Z

    .line 6156
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_1

    .line 6157
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->popRendererState()V

    .line 6159
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->ag:Lcom/amap/api/maps/CustomRenderer;

    if-eqz p1, :cond_2

    const/4 p2, 0x0

    .line 6160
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

    .line 3789
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/maps/CameraUpdate;->getCameraUpdateFactoryDelegate()Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->animateCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V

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

    .line 3794
    invoke-virtual {p0, p1, v0, v1, v2}, Lcom/amap/api/col/3l/l;->animateCameraWithDurationAndCallback(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;JLcom/amap/api/maps/AMap$CancelableCallback;)V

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

    .line 3802
    invoke-virtual {p0, p1, v0, v1, p2}, Lcom/amap/api/col/3l/l;->animateCameraWithDurationAndCallback(Lcom/amap/api/maps/CameraUpdate;JLcom/amap/api/maps/AMap$CancelableCallback;)V

    return-void
.end method

.method public final animateCameraWithDurationAndCallback(Lcom/amap/api/maps/CameraUpdate;JLcom/amap/api/maps/AMap$CancelableCallback;)V
    .locals 0

    if-nez p1, :cond_0

    return-void

    .line 3810
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/maps/CameraUpdate;->getCameraUpdateFactoryDelegate()Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/amap/api/col/3l/l;->animateCameraWithDurationAndCallback(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;JLcom/amap/api/maps/AMap$CancelableCallback;)V

    return-void
.end method

.method public final animateCameraWithDurationAndCallback(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;JLcom/amap/api/maps/AMap$CancelableCallback;)V
    .locals 1

    if-eqz p1, :cond_4

    .line 3816
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-nez v0, :cond_0

    goto :goto_1

    .line 3820
    :cond_0
    iput-object p4, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->mCallback:Lcom/amap/api/maps/AMap$CancelableCallback;

    .line 3821
    iput-wide p2, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->mDuration:J

    .line 3822
    iget-boolean p2, p0, Lcom/amap/api/col/3l/l;->H:Z

    if-nez p2, :cond_2

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapHeight()I

    move-result p2

    if-eqz p2, :cond_2

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapWidth()I

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    .line 3842
    :cond_1
    :try_start_0
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {p2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->interruptAnimation()V

    .line 3843
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 3844
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->a(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V

    .line 3845
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    const/4 p3, 0x1

    invoke-virtual {p2, p1, p3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->addMessage(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 3847
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 3848
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void

    .line 3828
    :cond_2
    :goto_0
    :try_start_1
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->moveCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V

    .line 3830
    iget-object p2, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->mCallback:Lcom/amap/api/maps/AMap$CancelableCallback;

    if-eqz p2, :cond_3

    .line 3831
    iget-object p1, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->mCallback:Lcom/amap/api/maps/AMap$CancelableCallback;

    invoke-interface {p1}, Lcom/amap/api/maps/AMap$CancelableCallback;->onFinish()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_3
    return-void

    :catchall_1
    move-exception p1

    .line 3835
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 3836
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    return-void
.end method

.method final b()V
    .locals 4

    .line 2797
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    const/16 v1, 0x11

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    .line 2798
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final b(IZ)V
    .locals 1

    .line 3202
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ax:Z

    if-eqz v0, :cond_0

    .line 3204
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 3205
    new-instance v0, Lcom/amap/api/col/3l/l$17;

    invoke-direct {v0, p0, p2, p1}, Lcom/amap/api/col/3l/l$17;-><init>(Lcom/amap/api/col/3l/l;ZI)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    .line 3225
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aU:Lcom/amap/api/col/3l/l$a;

    iput-boolean p2, v0, Lcom/amap/api/col/3l/l$a;->c:Z

    .line 3226
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->aU:Lcom/amap/api/col/3l/l$a;

    const/4 v0, 0x1

    iput-boolean v0, p2, Lcom/amap/api/col/3l/l$a;->b:Z

    .line 3227
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->aU:Lcom/amap/api/col/3l/l$a;

    iput p1, p2, Lcom/amap/api/col/3l/l$a;->f:I

    return-void
.end method

.method public final b(Landroid/util/Size;)V
    .locals 8

    .line 6936
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getNativeEngineID()I

    move-result v1

    .line 6937
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v4

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v5

    .line 6938
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v6

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result v7

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    .line 6936
    invoke-direct/range {v0 .. v7}, Lcom/amap/api/col/3l/l;->a(IIIIIII)V

    .line 6940
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 6943
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getGLMapView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 6944
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    invoke-interface {v1}, Lcom/amap/api/col/3l/ei;->f()Lcom/amap/api/col/3l/el;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/amap/api/col/3l/el;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 6945
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3l/l;->changeSize(II)V

    const/4 p1, 0x1

    .line 6946
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->b(Z)V

    return-void
.end method

.method public final beforeDrawLabel(ILcom/autonavi/base/ae/gmap/GLMapState;)V
    .locals 2

    .line 6105
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->j()V

    .line 6108
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_0

    .line 6109
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->pushRendererState()V

    .line 6113
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 p2, 0x0

    iget v0, p0, Lcom/amap/api/col/3l/l;->af:I

    iget-boolean v1, p0, Lcom/amap/api/col/3l/l;->i:Z

    invoke-interface {p1, p2, v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->draw(IIZ)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 6114
    iget p1, p0, Lcom/amap/api/col/3l/l;->bd:I

    goto :goto_0

    :cond_1
    iget p1, p0, Lcom/amap/api/col/3l/l;->bd:I

    add-int/lit8 p1, p1, 0x1

    :goto_0
    iput p1, p0, Lcom/amap/api/col/3l/l;->bd:I

    .line 6116
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_2

    .line 6117
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->popRendererState()V

    :cond_2
    return-void
.end method

.method public final c(IZ)V
    .locals 1

    .line 3239
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ax:Z

    if-eqz v0, :cond_0

    .line 3240
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 3241
    new-instance v0, Lcom/amap/api/col/3l/l$18;

    invoke-direct {v0, p0, p2, p1}, Lcom/amap/api/col/3l/l$18;-><init>(Lcom/amap/api/col/3l/l;ZI)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    .line 3257
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aX:Lcom/amap/api/col/3l/l$a;

    iput-boolean p2, v0, Lcom/amap/api/col/3l/l$a;->c:Z

    .line 3258
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->aX:Lcom/amap/api/col/3l/l$a;

    const/4 v0, 0x1

    iput-boolean v0, p2, Lcom/amap/api/col/3l/l$a;->b:Z

    .line 3259
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->aX:Lcom/amap/api/col/3l/l$a;

    iput p1, p2, Lcom/amap/api/col/3l/l$a;->f:I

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

    .line 5410
    iget-wide v0, p5, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v2, p6, Lcom/amap/api/maps/model/LatLng;->latitude:D

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    iget-wide v0, p5, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-wide v2, p6, Lcom/amap/api/maps/model/LatLng;->longitude:D

    cmpl-double v4, v0, v2

    if-nez v4, :cond_0

    .line 5414
    new-instance p1, Landroid/util/Pair;

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMaxZoomLevel()F

    move-result p2

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-direct {p1, p2, p5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    .line 5417
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    if-eqz p5, :cond_2

    if-eqz p6, :cond_2

    .line 5418
    iget-boolean v1, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_2

    .line 5419
    new-instance v1, Lcom/amap/api/maps/model/LatLngBounds$Builder;

    invoke-direct {v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;-><init>()V

    .line 5420
    invoke-virtual {v1, p5}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    .line 5421
    invoke-virtual {v1, p6}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    .line 5422
    new-instance p5, Lcom/autonavi/base/ae/gmap/GLMapState;

    iget p6, p0, Lcom/amap/api/col/3l/l;->F:I

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeInstance()J

    move-result-wide v2

    invoke-direct {p5, p6, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapState;-><init>(IJ)V

    .line 5424
    invoke-virtual {v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v5

    .line 5425
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapWidth()I

    move-result v6

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapHeight()I

    move-result v7

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 5423
    invoke-static/range {v0 .. v7}, Lcom/amap/api/col/3l/dx;->a(Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;IIIILcom/amap/api/maps/model/LatLngBounds;II)Landroid/util/Pair;

    move-result-object p1

    .line 5426
    invoke-virtual {p5}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V

    if-eqz p1, :cond_1

    .line 5428
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p2

    .line 5429
    iget-object p3, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p3, Lcom/autonavi/amap/mapcore/IPoint;

    iget p3, p3, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-long p3, p3

    iget-object p5, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p5, Lcom/autonavi/amap/mapcore/IPoint;

    iget p5, p5, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-long p5, p5

    invoke-static {p3, p4, p5, p6, p2}, Lcom/autonavi/base/ae/gmap/GLMapState;->geo2LonLat(JJLcom/autonavi/amap/mapcore/DPoint;)V

    .line 5430
    new-instance p3, Landroid/util/Pair;

    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    new-instance p4, Lcom/amap/api/maps/model/LatLng;

    iget-wide p5, p2, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v0, p2, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {p4, p5, p6, v0, v1}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    invoke-direct {p3, p1, p4}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 5434
    invoke-virtual {p2}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    return-object p3

    :cond_1
    const/4 p1, 0x0

    return-object p1

    .line 5439
    :cond_2
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 5440
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide p2

    double-to-int p2, p2

    int-to-long p2, p2

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide p4

    double-to-int p4, p4

    int-to-long p4, p4

    invoke-static {p2, p3, p4, p5, p1}, Lcom/autonavi/base/ae/gmap/GLMapState;->geo2LonLat(JJLcom/autonavi/amap/mapcore/DPoint;)V

    .line 5441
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

    .line 5444
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    return-object p2
.end method

.method public final canShowIndoorSwitch()Z
    .locals 3

    .line 2046
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getZoomLevel()F

    move-result v0

    const/high16 v1, 0x41880000    # 17.0f

    cmpl-float v0, v0, v1

    if-ltz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lcom/amap/api/col/3l/au;->g:Landroid/graphics/Point;

    if-eqz v0, :cond_0

    .line 2048
    invoke-static {}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain()Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v0

    .line 2049
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    iget-object v1, v1, Lcom/amap/api/col/3l/au;->g:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    iget-object v2, v2, Lcom/amap/api/col/3l/au;->g:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-direct {p0, v1, v2, v0}, Lcom/amap/api/col/3l/l;->a(IILcom/autonavi/base/amap/mapcore/FPoint;)V

    .line 2051
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->X:Landroid/graphics/Rect;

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

    .line 6787
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 6788
    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->canStopMapRender(I)Z

    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public final changeGLOverlayIndex()V
    .locals 1

    .line 1474
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->changeOverlayIndex()V

    return-void
.end method

.method public final changeLogoIconStyle(Ljava/lang/String;ZI)V
    .locals 1

    .line 6967
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 6968
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {v0, p1, p2, p3}, Lcom/amap/api/col/3l/ei;->a(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)V

    .line 6971
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    if-eqz p1, :cond_1

    .line 6972
    invoke-virtual {p1}, Lcom/amap/api/col/3l/ag;->requestRefreshLogo()V

    :cond_1
    return-void
.end method

.method public final changeMapLogo(IZ)V
    .locals 1

    .line 2993
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 2998
    :cond_0
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v0, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 2999
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-lez p1, :cond_2

    .line 3000
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-nez p2, :cond_1

    const/4 p2, 0x1

    goto :goto_0

    :cond_1
    const/4 p2, 0x0

    :goto_0
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/amap/api/col/3l/ei;->g(Ljava/lang/Boolean;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    return-void
.end method

.method public final changeSize(II)V
    .locals 1

    .line 6909
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 6910
    iput p1, p0, Lcom/amap/api/col/3l/l;->g:I

    .line 6911
    iput p2, p0, Lcom/amap/api/col/3l/l;->h:I

    .line 6912
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapWidth(I)V

    .line 6913
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1, p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapHeight(I)V

    :cond_0
    return-void
.end method

.method public final changeSurface(ILjavax/microedition/khronos/opengles/GL10;II)V
    .locals 4

    .line 3348
    sget-object v0, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "changeSurface "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 3349
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->az:Z

    .line 3350
    iget-boolean v1, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-nez v1, :cond_0

    const/4 v1, 0x0

    .line 3351
    invoke-virtual {p0, p1, p2, v1}, Lcom/amap/api/col/3l/l;->createSurface(ILjavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    .line 3353
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->ao:Lcom/amap/api/col/3l/z;

    if-eqz v1, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    if-eqz v2, :cond_2

    .line 3355
    iget v2, p0, Lcom/amap/api/col/3l/l;->g:I

    invoke-virtual {v1}, Lcom/amap/api/col/3l/z;->b()I

    move-result v1

    if-ne v2, v1, :cond_1

    iget v1, p0, Lcom/amap/api/col/3l/l;->h:I

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->ao:Lcom/amap/api/col/3l/z;

    invoke-virtual {v2}, Lcom/amap/api/col/3l/z;->c()I

    move-result v2

    if-eq v1, v2, :cond_2

    .line 3357
    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    const-string v2, "window"

    .line 3358
    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    if-eqz v1, :cond_2

    .line 3360
    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    .line 3361
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    if-eqz v1, :cond_2

    .line 3363
    invoke-virtual {v1, v2}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 3365
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->ao:Lcom/amap/api/col/3l/z;

    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v1, v3, v2}, Lcom/amap/api/col/3l/z;->a(II)V

    .line 3371
    :cond_2
    iput p3, p0, Lcom/amap/api/col/3l/l;->g:I

    .line 3372
    iput p4, p0, Lcom/amap/api/col/3l/l;->h:I

    .line 3373
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1, v0, v0, p3, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, p0, Lcom/amap/api/col/3l/l;->X:Landroid/graphics/Rect;

    .line 3376
    new-instance v1, Landroid/graphics/Rect;

    iget v2, p0, Lcom/amap/api/col/3l/l;->g:I

    iget v3, p0, Lcom/amap/api/col/3l/l;->h:I

    invoke-direct {v1, v0, v0, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iget v2, p0, Lcom/amap/api/col/3l/l;->g:I

    iget v3, p0, Lcom/amap/api/col/3l/l;->h:I

    invoke-direct {p0, p1, v1, v2, v3}, Lcom/amap/api/col/3l/l;->a(ILandroid/graphics/Rect;II)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3l/l;->F:I

    .line 3377
    sget-object p1, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    const-string v1, "create engine with frame complete"

    invoke-static {p1, v1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3378
    iget-boolean p1, p0, Lcom/amap/api/col/3l/l;->ax:Z

    if-nez p1, :cond_4

    .line 3380
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_3

    .line 3381
    iget v1, p0, Lcom/amap/api/col/3l/l;->ar:F

    invoke-virtual {p1, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapZoomScale(F)V

    .line 3382
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1, p3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapWidth(I)V

    .line 3383
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1, p4}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapHeight(I)V

    .line 3386
    :cond_3
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p1, v1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setIndoorEnable(IZ)V

    .line 3389
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p1, v1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setSimple3DEnable(IZ)V

    .line 3392
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p1, v1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setStyleChangeGradualEnable(IZ)V

    .line 3394
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    const-string v0, "{\"bounds\" : [{\"x2\" : 235405312,\"x1\" : 188874751,\"y2\" : 85065727,\"y1\" : 122421247}],\"sublyr\" : [{\"type\" : 4,\"sid\" : 9000006,\"zlevel\" : 2}],\"id\" : 9006,\"minzoom\" : 6,\"update_period\" : 90,\"maxzoom\" : 20,\"cachemode\" : 2,\"url\" : \"http://mpsapi.amap.com/ws/mps/lyrdata/ugc/\"}"

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->initMapOpenLayer(Ljava/lang/String;)V

    .line 3396
    new-instance p1, Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;

    invoke-direct {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;-><init>()V

    .line 3397
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/autonavi/base/amap/mapcore/AeUtil;->initIntersectionRes(Landroid/content/Context;Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;)V

    .line 3399
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget-object p1, p1, Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;->mIntersectionResPath:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setVectorOverlayPath(Ljava/lang/String;)V

    .line 3402
    :cond_4
    monitor-enter p0

    const/4 p1, 0x1

    .line 3403
    :try_start_0
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->ax:Z

    .line 3404
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3407
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->I:Z

    if-nez v0, :cond_5

    .line 3408
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    shr-int/lit8 v1, p3, 0x1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorX(I)V

    .line 3409
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    shr-int/lit8 v1, p4, 0x1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorY(I)V

    goto :goto_0

    .line 3411
    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget v1, p0, Lcom/amap/api/col/3l/l;->aC:I

    add-int/lit8 v2, p3, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorX(I)V

    .line 3412
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget v1, p0, Lcom/amap/api/col/3l/l;->aD:I

    add-int/lit8 v2, p4, -0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorY(I)V

    .line 3415
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result v2

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorY()I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setProjectionCenter(III)V

    .line 3416
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->a:Z

    .line 3418
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aU:Lcom/amap/api/col/3l/l$a;

    iget-boolean p1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    if-eqz p1, :cond_6

    .line 3419
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aU:Lcom/amap/api/col/3l/l$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3422
    :cond_6
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aL:Lcom/amap/api/col/3l/l$a;

    iget-boolean p1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    if-eqz p1, :cond_7

    .line 3423
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aL:Lcom/amap/api/col/3l/l$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3426
    :cond_7
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aM:Lcom/amap/api/col/3l/l$a;

    iget-boolean p1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    if-eqz p1, :cond_8

    .line 3427
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aM:Lcom/amap/api/col/3l/l$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3430
    :cond_8
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aJ:Lcom/amap/api/col/3l/l$a;

    iget-boolean p1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    if-eqz p1, :cond_9

    .line 3431
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aJ:Lcom/amap/api/col/3l/l$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3435
    :cond_9
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aN:Lcom/amap/api/col/3l/l$a;

    iget-boolean p1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    if-eqz p1, :cond_a

    .line 3436
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aN:Lcom/amap/api/col/3l/l$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3439
    :cond_a
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aX:Lcom/amap/api/col/3l/l$a;

    iget-boolean p1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    if-eqz p1, :cond_b

    .line 3440
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aX:Lcom/amap/api/col/3l/l$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3443
    :cond_b
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aO:Lcom/amap/api/col/3l/l$a;

    iget-boolean p1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    if-eqz p1, :cond_c

    .line 3444
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aO:Lcom/amap/api/col/3l/l$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3447
    :cond_c
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aP:Lcom/amap/api/col/3l/l$a;

    iget-boolean p1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    if-eqz p1, :cond_d

    .line 3448
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aP:Lcom/amap/api/col/3l/l$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3451
    :cond_d
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aQ:Lcom/amap/api/col/3l/l$a;

    iget-boolean p1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    if-eqz p1, :cond_e

    .line 3452
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aQ:Lcom/amap/api/col/3l/l$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3455
    :cond_e
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aV:Lcom/amap/api/col/3l/l$a;

    iget-boolean p1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    if-eqz p1, :cond_f

    .line 3456
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aV:Lcom/amap/api/col/3l/l$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3459
    :cond_f
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aK:Lcom/amap/api/col/3l/l$a;

    iget-boolean p1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    if-eqz p1, :cond_10

    .line 3460
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aK:Lcom/amap/api/col/3l/l$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3463
    :cond_10
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aR:Lcom/amap/api/col/3l/l$a;

    iget-boolean p1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    if-eqz p1, :cond_11

    .line 3464
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aR:Lcom/amap/api/col/3l/l$a;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3467
    :cond_11
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aS:Lcom/amap/api/col/3l/l$a;

    if-eqz p1, :cond_12

    .line 3468
    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3471
    :cond_12
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aT:Lcom/amap/api/col/3l/l$a;

    if-eqz p1, :cond_13

    .line 3472
    invoke-virtual {p1}, Lcom/amap/api/col/3l/l$a;->run()V

    .line 3475
    :cond_13
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->ag:Lcom/amap/api/maps/CustomRenderer;

    if-eqz p1, :cond_14

    .line 3476
    invoke-interface {p1, p2, p3, p4}, Lcom/amap/api/maps/CustomRenderer;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V

    .line 3478
    :cond_14
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_15

    .line 3479
    invoke-virtual {p1}, Lcom/autonavi/extra/b;->d()V

    .line 3481
    :cond_15
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    if-eqz p1, :cond_16

    .line 3482
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->aW:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 3486
    :cond_16
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->redrawInfoWindow()V

    return-void

    :catchall_0
    move-exception p1

    .line 3404
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final changeSurface(Ljavax/microedition/khronos/opengles/GL10;II)V
    .locals 1

    const/4 v0, 0x1

    .line 6754
    :try_start_0
    invoke-virtual {p0, v0, p1, p2, p3}, Lcom/amap/api/col/3l/l;->changeSurface(ILjavax/microedition/khronos/opengles/GL10;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 6756
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 6757
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final checkMapState(Lcom/autonavi/amap/api/mapcore/IGLMapState;)V
    .locals 12

    .line 6817
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 6820
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getLimitLatLngBounds()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 6823
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getLimitIPoints()[Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_1

    .line 6826
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v1

    .line 6827
    iget-object v4, v0, Lcom/amap/api/maps/model/LatLngBounds;->northeast:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, v4, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-object v6, v0, Lcom/amap/api/maps/model/LatLngBounds;->northeast:Lcom/amap/api/maps/model/LatLng;

    iget-wide v6, v6, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v4, v5, v6, v7, v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 6829
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v4

    .line 6830
    iget-object v5, v0, Lcom/amap/api/maps/model/LatLngBounds;->southwest:Lcom/amap/api/maps/model/LatLng;

    iget-wide v5, v5, Lcom/amap/api/maps/model/LatLng;->longitude:D

    iget-object v0, v0, Lcom/amap/api/maps/model/LatLngBounds;->southwest:Lcom/amap/api/maps/model/LatLng;

    iget-wide v7, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    invoke-static {v5, v6, v7, v8, v4}, Lcom/autonavi/base/ae/gmap/GLMapState;->lonlat2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/autonavi/amap/mapcore/IPoint;

    aput-object v1, v0, v3

    aput-object v4, v0, v2

    .line 6833
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setLimitIPoints([Lcom/autonavi/amap/mapcore/IPoint;)V

    move-object v1, v0

    .line 6838
    :cond_1
    iget-object v4, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    aget-object v0, v1, v3

    iget v5, v0, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    aget-object v0, v1, v3

    iget v6, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    aget-object v0, v1, v2

    iget v7, v0, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    aget-object v0, v1, v2

    iget v8, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapWidth()I

    move-result v9

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapHeight()I

    move-result v10

    invoke-static/range {v4 .. v10}, Lcom/amap/api/col/3l/dx;->a(Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;IIIIII)F

    move-result v0

    .line 6839
    invoke-interface {p1}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->getMapZoomer()F

    move-result v4

    .line 6840
    iget-object v5, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v5}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isSetLimitZoomLevel()Z

    move-result v5

    if-eqz v5, :cond_4

    .line 6842
    iget-object v5, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v5}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMaxZoomLevel()F

    move-result v5

    .line 6843
    iget-object v6, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v6}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMinZoomLevel()F

    move-result v6

    .line 6846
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

    .line 6860
    :goto_1
    invoke-interface {p1, v0}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->setMapZoomer(F)V

    .line 6863
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v0

    .line 6864
    invoke-interface {p1, v0}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->getMapGeoCenter(Lcom/autonavi/amap/mapcore/IPoint;)V

    .line 6865
    iget v10, v0, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 6866
    iget v11, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 6869
    aget-object v4, v1, v3

    iget v4, v4, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    aget-object v5, v1, v3

    iget v5, v5, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    aget-object v6, v1, v2

    iget v6, v6, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    aget-object v1, v1, v2

    iget v7, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    iget-object v8, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-object v9, p1

    invoke-static/range {v4 .. v11}, Lcom/amap/api/col/3l/dx;->a(IIIILcom/autonavi/amap/mapcore/interfaces/IMapConfig;Lcom/autonavi/amap/api/mapcore/IGLMapState;II)[I

    move-result-object v1

    .line 6872
    aget v3, v1, v3

    .line 6873
    aget v1, v1, v2

    int-to-double v2, v3

    int-to-double v4, v1

    .line 6875
    invoke-interface {p1, v2, v3, v4, v5}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->setMapGeoCenter(DD)V

    .line 6877
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    return-void

    .line 6880
    :cond_6
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isSetLimitZoomLevel()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 6881
    invoke-interface {p1}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->getMapZoomer()F

    move-result v0

    .line 6883
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMaxZoomLevel()F

    move-result v1

    .line 6884
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMinZoomLevel()F

    move-result v2

    .line 6885
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 6886
    invoke-interface {p1, v0}, Lcom/autonavi/amap/api/mapcore/IGLMapState;->setMapZoomer(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_7
    return-void

    :catchall_0
    move-exception p1

    .line 6890
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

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

    .line 1479
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-static {v0, p1}, Lcom/amap/api/col/3l/dx;->a(Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;F)F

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

    .line 4296
    :try_start_0
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->clear(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "AMapDelegateImp"

    const-string v2, "clear"

    .line 4298
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 4299
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 4300
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final clear(Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4307
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->hideInfoWindow()V

    const/4 v0, 0x0

    const-string v1, ""

    .line 4311
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    if-eqz v2, :cond_1

    if-eqz p1, :cond_0

    .line 4313
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/cl;->d()Ljava/lang/String;

    move-result-object v0

    .line 4314
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/cl;->e()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 4316
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/cl;->f()V

    .line 4320
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    invoke-interface {p1, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->clear([Ljava/lang/String;)V

    .line 4326
    new-instance p1, Lcom/amap/api/col/3l/l$20;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3l/l$20;-><init>(Lcom/amap/api/col/3l/l;)V

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    .line 4336
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "clear"

    .line 4338
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 4343
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 4344
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final clearTileCache()V
    .locals 1

    .line 1405
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->clearTileCache()V

    return-void
.end method

.method public final createGLOverlay(I)J
    .locals 2

    .line 6227
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 6228
    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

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

    .line 6640
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 6641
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

    .line 6313
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v1, :cond_1

    if-nez p2, :cond_0

    return v0

    .line 6317
    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v1, p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->createOverlayTexture(ILandroid/graphics/Bitmap;)I

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 6320
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_1
    return v0
.end method

.method public final declared-synchronized createSurface(ILjavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 3

    monitor-enter p0

    .line 3277
    :try_start_0
    sget-object p1, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    const-string v0, "createSurface"

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3278
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3l/l;->aI:J

    .line 3279
    iget p1, p0, Lcom/amap/api/col/3l/l;->Y:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_0

    .line 3280
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    invoke-interface {p1}, Lcom/amap/api/col/3l/ei;->d()Lcom/amap/api/col/3l/ed;

    move-result-object p1

    sget v0, Lcom/amap/api/col/3l/ed;->b:I

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/ed;->a(I)V

    goto :goto_0

    .line 3282
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    invoke-interface {p1}, Lcom/amap/api/col/3l/ei;->d()Lcom/amap/api/col/3l/ed;

    move-result-object p1

    sget v0, Lcom/amap/api/col/3l/ed;->a:I

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/ed;->a(I)V

    :goto_0
    const/4 p1, 0x0

    .line 3285
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->ax:Z

    .line 3286
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3l/l;->g:I

    .line 3287
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3l/l;->h:I

    .line 3288
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->az:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 3291
    :try_start_1
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/autonavi/base/amap/mapcore/AeUtil;->loadLib(Landroid/content/Context;)Z

    .line 3292
    sget-object p1, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    const-string v0, "load lib complete"

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3294
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/autonavi/base/amap/mapcore/AeUtil;->initCrashHandle(Landroid/content/Context;)V

    .line 3296
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/autonavi/base/amap/mapcore/AeUtil;->initResource(Landroid/content/Context;)Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;

    move-result-object p1

    .line 3297
    sget-object v0, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    const-string v1, "load res complete"

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3300
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->createAMapInstance(Lcom/autonavi/base/ae/gmap/GLMapEngine$InitParam;)Z

    .line 3301
    sget-object p1, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    const-string v0, "create engine complete"

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3306
    new-instance p1, Lcom/amap/api/col/3l/cq;

    invoke-direct {p1}, Lcom/amap/api/col/3l/cq;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->aF:Lcom/amap/api/col/3l/cq;

    .line 3307
    sget-object p1, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    const-string v0, "init shader complete"

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3309
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_1

    .line 3310
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    invoke-virtual {p1}, Lcom/autonavi/extra/b;->i()V

    :cond_1
    const/4 p1, 0x1

    .line 3313
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->aw:Z

    const/16 p1, 0x1f01

    .line 3316
    invoke-interface {p2, p1}, Ljavax/microedition/khronos/opengles/GL10;->glGetString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->l:Ljava/lang/String;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 3318
    :try_start_2
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    const-string v0, "AMapDElegateImp"

    const-string v1, "createSurface"

    .line 3319
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 3320
    sget-object v0, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "createSurface failed "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/dz;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 3321
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "init failed:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/amap/api/col/3l/du;->b(Landroid/content/Context;Ljava/lang/String;)V

    .line 3324
    :goto_1
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {}, Lcom/amap/api/col/3l/dx;->a()Lcom/amap/api/col/3l/fu;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/fr;->a(Landroid/content/Context;Lcom/amap/api/col/3l/fu;)Lcom/amap/api/col/3l/fs;

    move-result-object p1

    .line 3325
    iget-object p1, p1, Lcom/amap/api/col/3l/fs;->a:Lcom/amap/api/col/3l/fr$c;

    sget-object v0, Lcom/amap/api/col/3l/fr$c;->a:Lcom/amap/api/col/3l/fr$c;

    if-ne p1, v0, :cond_2

    .line 3326
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->n()V

    .line 3330
    :cond_2
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isTerrainEnable()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 3331
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->ac:Lcom/amap/api/col/3l/v;

    if-nez p1, :cond_3

    .line 3332
    new-instance p1, Lcom/amap/api/col/3l/v;

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {p1, v0, p0}, Lcom/amap/api/col/3l/v;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->ac:Lcom/amap/api/col/3l/v;

    const-wide/16 v0, 0x0

    .line 3333
    invoke-virtual {p1, v0, v1}, Lcom/amap/api/col/3l/v;->a(J)V

    .line 3337
    :cond_3
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->ag:Lcom/amap/api/maps/CustomRenderer;

    if-eqz p1, :cond_4

    .line 3338
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->ag:Lcom/amap/api/maps/CustomRenderer;

    invoke-interface {p1, p2, p3}, Lcom/amap/api/maps/CustomRenderer;->onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V

    .line 3340
    :cond_4
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_5

    .line 3341
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    invoke-virtual {p1}, Lcom/autonavi/extra/b;->c()V

    .line 3343
    :cond_5
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->onCreateAMapInstance()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 3344
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final createSurface(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .locals 2

    .line 6766
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/amap/api/col/3l/l;->am:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 6768
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 6769
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :goto_0
    const/4 v0, 0x1

    .line 6772
    :try_start_1
    invoke-virtual {p0, v0, p1, p2}, Lcom/amap/api/col/3l/l;->createSurface(ILjavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    :catchall_1
    move-exception p1

    .line 6774
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 6775
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final destroy()V
    .locals 5

    .line 5794
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 5796
    sget-object v0, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    const-string v1, "destroy map"

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 5800
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    if-eqz v0, :cond_0

    .line 5801
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    invoke-interface {v0}, Lcom/amap/api/maps/LocationSource;->deactivate()V

    :cond_0
    const/4 v0, 0x0

    .line 5803
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    .line 5805
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->aE:Lcom/amap/api/col/3l/l$b;

    .line 5807
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v1, :cond_1

    .line 5808
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    invoke-virtual {v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->renderPause()V

    .line 5811
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->h()V

    .line 5813
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->aa:Ljava/lang/Thread;

    if-eqz v1, :cond_2

    .line 5814
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->aa:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 5815
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->aa:Ljava/lang/Thread;

    .line 5818
    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->ab:Ljava/lang/Thread;

    if-eqz v1, :cond_3

    .line 5819
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->ab:Ljava/lang/Thread;

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 5820
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->ab:Ljava/lang/Thread;

    .line 5823
    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->ac:Lcom/amap/api/col/3l/v;

    if-eqz v1, :cond_4

    .line 5824
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->ac:Lcom/amap/api/col/3l/v;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/v;->a()V

    .line 5825
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->ac:Lcom/amap/api/col/3l/v;

    .line 5828
    :cond_4
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->ak:Lcom/amap/api/col/3l/cs;

    if-eqz v1, :cond_5

    .line 5829
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->ak:Lcom/amap/api/col/3l/cs;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/cs;->a()V

    .line 5830
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->ak:Lcom/amap/api/col/3l/cs;

    .line 5832
    :cond_5
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->al:Lcom/amap/api/col/3l/cu;

    if-eqz v1, :cond_6

    .line 5833
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->al:Lcom/amap/api/col/3l/cu;

    invoke-virtual {v1, v0}, Lcom/amap/api/col/3l/cu;->a(Lcom/amap/api/col/3l/cu$a;)V

    .line 5834
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->al:Lcom/amap/api/col/3l/cu;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/cu;->a()V

    .line 5835
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->al:Lcom/amap/api/col/3l/cu;

    .line 5841
    :cond_6
    invoke-static {}, Lcom/amap/api/col/3l/dl;->b()V

    .line 5843
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v1, :cond_7

    .line 5844
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setMapListener(Lcom/autonavi/base/amap/mapcore/interfaces/IAMapListener;)V

    .line 5845
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->releaseNetworkState()V

    .line 5847
    new-instance v1, Lcom/amap/api/col/3l/l$35;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3l/l$35;-><init>(Lcom/amap/api/col/3l/l;)V

    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    const/4 v1, 0x0

    .line 5867
    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_7

    add-int/lit8 v2, v1, 0x1

    const/16 v3, 0x32

    if-ge v1, v3, :cond_7

    const-wide/16 v3, 0x14

    .line 5869
    :try_start_1
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catch_0
    move-exception v1

    .line 5871
    :try_start_2
    invoke-static {v1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :goto_1
    move v1, v2

    goto :goto_0

    .line 5877
    :cond_7
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v1, :cond_8

    .line 5880
    :try_start_3
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    invoke-interface {v1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->onDetachedGLThread()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catch_1
    move-exception v1

    .line 5882
    :try_start_4
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 5883
    invoke-static {v1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 5888
    :cond_8
    :goto_2
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v1, :cond_9

    .line 5889
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    invoke-interface {v1}, Lcom/amap/api/col/3l/ei;->g()V

    .line 5890
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    .line 5893
    :cond_9
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    if-eqz v1, :cond_a

    .line 5894
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/cl;->c()V

    .line 5895
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    .line 5897
    :cond_a
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    .line 5898
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->t:Lcom/amap/api/col/3l/p;

    .line 5900
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->q()V

    .line 5901
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->Z:Lcom/amap/api/maps/model/MyTrafficStyle;

    .line 5904
    invoke-static {}, Lcom/amap/api/col/3l/dz;->a()V

    .line 5905
    invoke-static {}, Lcom/amap/api/col/3l/gy;->b()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "AMapDelegateImp"

    const-string v2, "destroy"

    .line 5911
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 5916
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 5917
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final destroySurface(I)V
    .locals 1

    .line 3491
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aA:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 3493
    :try_start_0
    iget-boolean p1, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz p1, :cond_3

    .line 3495
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    sget-object p1, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    .line 3498
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->r()V

    .line 3503
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz p1, :cond_2

    .line 3504
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getOverlayBundle(I)Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 3505
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getOverlayBundle(I)Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/autonavi/base/ae/gmap/gloverlay/GLOverlayBundle;->removeAll(Z)V

    .line 3507
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->destroyAMapEngine()V

    const/4 p1, 0x0

    .line 3508
    iput-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3509
    iget p1, p0, Lcom/amap/api/col/3l/l;->bd:I

    if-lez p1, :cond_1

    .line 3510
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    iget v0, p0, Lcom/amap/api/col/3l/l;->bd:I

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/du;->a(Landroid/content/Context;I)V

    .line 3512
    :cond_1
    sget-object p1, Lcom/amap/api/col/3l/dy;->c:Ljava/lang/String;

    const-string v0, "destroy engine complete"

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/dz;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 3515
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_3

    .line 3516
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    invoke-virtual {p1}, Lcom/autonavi/extra/b;->f()V

    :cond_3
    const/4 p1, 0x0

    .line 3520
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->aw:Z

    .line 3521
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->ax:Z

    .line 3522
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->az:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3526
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aA:Ljava/util/concurrent/locks/Lock;

    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    return-void

    :catchall_0
    move-exception p1

    .line 3524
    :try_start_1
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    .line 3526
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aA:Ljava/util/concurrent/locks/Lock;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 3527
    throw p1
.end method

.method public final drawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 2

    .line 2527
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 2532
    :cond_0
    invoke-static {}, Landroid/opengl/EGL14;->eglGetCurrentContext()Landroid/opengl/EGLContext;

    move-result-object p1

    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-ne p1, v0, :cond_1

    return-void

    .line 2536
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isMapEnable()Z

    move-result p1

    if-nez p1, :cond_2

    const/16 p1, 0x4100

    .line 2538
    invoke-static {p1}, Landroid/opengl/GLES20;->glClear(I)V

    return-void

    .line 2541
    :cond_2
    iget p1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->a(I)V

    .line 2543
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->renderAMap()V

    .line 2544
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->pushRendererState()V

    .line 2546
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aH:Lcom/amap/api/col/3l/k;

    if-eqz p1, :cond_3

    .line 2547
    invoke-virtual {p1}, Lcom/amap/api/col/3l/k;->a()V

    .line 2551
    :cond_3
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->i()V

    .line 2552
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->k()V

    .line 2553
    iget-boolean p1, p0, Lcom/amap/api/col/3l/l;->ay:Z

    if-nez p1, :cond_4

    const/4 p1, 0x1

    .line 2554
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->ay:Z

    .line 2561
    :cond_4
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->popRendererState()V

    .line 2564
    invoke-static {}, Lcom/amap/api/col/3l/do;->a()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 2566
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    instance-of p1, p1, Lcom/amap/api/col/3l/o;

    if-eqz p1, :cond_8

    .line 2567
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->d:Lcom/amap/api/col/3l/do;

    if-nez p1, :cond_5

    .line 2568
    new-instance p1, Lcom/amap/api/col/3l/do;

    invoke-direct {p1}, Lcom/amap/api/col/3l/do;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->d:Lcom/amap/api/col/3l/do;

    .line 2570
    :cond_5
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->d:Lcom/amap/api/col/3l/do;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/do;->e()V

    .line 2571
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->d:Lcom/amap/api/col/3l/do;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/do;->f()Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lcom/amap/api/col/3l/l;->d:Lcom/amap/api/col/3l/do;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/do;->d()Z

    move-result p1

    if-nez p1, :cond_8

    .line 2572
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    check-cast p1, Lcom/amap/api/col/3l/o;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/o;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    .line 2573
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->d:Lcom/amap/api/col/3l/do;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/do;->a(Landroid/graphics/Bitmap;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 2576
    invoke-static {}, Lcom/amap/api/col/3l/do;->b()Z

    move-result p1

    if-eqz p1, :cond_6

    .line 2578
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->removecache()V

    .line 2581
    :cond_6
    invoke-static {}, Lcom/amap/api/col/3l/do;->c()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 2583
    invoke-static {}, Lcom/amap/api/col/3l/do;->g()V

    .line 2586
    :cond_7
    sget-object p1, Lcom/amap/api/col/3l/dy;->g:Ljava/lang/String;

    const-string v0, "pure screen: found pure check"

    invoke-static {p1, v0}, Lcom/amap/api/col/3l/dz;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_8
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "PureScreenCheckTool.checkBlackScreen"

    .line 2592
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    :goto_0
    return-void
.end method

.method public final geo2Latlng(IILcom/autonavi/amap/mapcore/DPoint;)V
    .locals 3

    int-to-long v0, p1

    int-to-long p1, p2

    const/16 v2, 0x14

    .line 1497
    invoke-static {v0, v1, p1, p2, v2}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->pixelsToLatLong(JJI)Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 1498
    iget-wide v0, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    iput-wide v0, p3, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    .line 1499
    iget-wide v0, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iput-wide v0, p3, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    .line 1500
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    return-void
.end method

.method public final geo2Map(IILcom/autonavi/base/amap/mapcore/FPoint;)V
    .locals 4

    int-to-double v0, p1

    .line 1491
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v2

    sub-double/2addr v0, v2

    double-to-int p1, v0

    int-to-float p1, p1

    iput p1, p3, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    int-to-double p1, p2

    .line 1492
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v0

    sub-double/2addr p1, v0

    double-to-int p1, p1

    int-to-float p1, p1

    iput p1, p3, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    return-void
.end method

.method public final getAMapExtraInterfaceManager()Lcom/autonavi/extra/b;
    .locals 1

    .line 1085
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    return-object v0
.end method

.method public final getAMapProjection()Lcom/amap/api/maps/Projection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4888
    new-instance v0, Lcom/amap/api/maps/Projection;

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->y:Lcom/autonavi/base/amap/api/mapcore/IProjectionDelegate;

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

    .line 4880
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->x:Lcom/amap/api/maps/UiSettings;

    if-nez v0, :cond_0

    .line 4881
    new-instance v0, Lcom/amap/api/maps/UiSettings;

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    invoke-direct {v0, v1}, Lcom/amap/api/maps/UiSettings;-><init>(Lcom/autonavi/amap/mapcore/interfaces/IUiSettings;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/l;->x:Lcom/amap/api/maps/UiSettings;

    .line 4883
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->x:Lcom/amap/api/maps/UiSettings;

    return-object v0
.end method

.method public final getCamerInfo()Lcom/amap/api/maps/model/AMapCameraInfo;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final getCameraAngle()F
    .locals 1

    .line 5657
    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->getCameraDegree(I)F

    move-result v0

    return v0
.end method

.method public final getCameraDegree(I)F
    .locals 0

    .line 2843
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_0

    .line 2844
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

    .line 3663
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->I:Z

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->getCameraPositionPrj(Z)Lcom/amap/api/maps/model/CameraPosition;

    move-result-object v0

    return-object v0
.end method

.method public final getCameraPositionPrj(Z)Lcom/amap/api/maps/model/CameraPosition;
    .locals 9

    const/4 v0, 0x0

    .line 1960
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-nez v1, :cond_0

    return-object v0

    .line 1964
    :cond_0
    iget-boolean v1, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lcom/amap/api/col/3l/l;->H:Z

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v1, :cond_2

    if-eqz p1, :cond_1

    .line 1967
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 1968
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorY()I

    move-result v2

    invoke-virtual {p0, v1, v2, p1}, Lcom/amap/api/col/3l/l;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 1969
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v6, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    const/4 v8, 0x0

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Lcom/amap/api/maps/model/LatLng;-><init>(DDZ)V

    .line 1972
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    goto :goto_0

    .line 1974
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->g()Lcom/amap/api/maps/model/LatLng;

    move-result-object v1

    .line 1976
    :goto_0
    invoke-static {}, Lcom/amap/api/maps/model/CameraPosition;->builder()Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->target(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1977
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSR()F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->bearing(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1978
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSC()F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->tilt(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1979
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->zoom(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->build()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object p1

    return-object p1

    .line 1981
    :cond_2
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 1982
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v1

    double-to-int v1, v1

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v2

    double-to-int v2, v2

    invoke-virtual {p0, v1, v2, p1}, Lcom/amap/api/col/3l/l;->geo2Latlng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 1983
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v4, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 1986
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    .line 1987
    invoke-static {}, Lcom/amap/api/maps/model/CameraPosition;->builder()Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->target(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1988
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSR()F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->bearing(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1989
    invoke-virtual {v1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSC()F

    move-result v1

    invoke-virtual {p1, v1}, Lcom/amap/api/maps/model/CameraPosition$Builder;->tilt(F)Lcom/amap/api/maps/model/CameraPosition$Builder;

    move-result-object p1

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 1990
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

    .line 1993
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-object v0
.end method

.method public final getContext()Landroid/content/Context;
    .locals 1

    .line 3532
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    return-object v0
.end method

.method public final getCurrentWorldVectorMapStyle()Ljava/lang/String;
    .locals 3

    const-string v0, ""

    .line 5125
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    if-eqz v1, :cond_0

    .line 5126
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    invoke-virtual {v1}, Lcom/autonavi/extra/b;->j()Ljava/lang/Object;

    move-result-object v1

    .line 5127
    instance-of v2, v1, Ljava/lang/String;

    if-eqz v2, :cond_0

    .line 5128
    check-cast v1, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, v1

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 5132
    invoke-static {v1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-object v0
.end method

.method public final getCustomStyleManager()Lcom/amap/api/col/3l/k;
    .locals 1

    .line 1520
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aH:Lcom/amap/api/col/3l/k;

    return-object v0
.end method

.method public final getEngineIDWithGestureInfo(Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;)I
    .locals 1

    .line 3616
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 3617
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getEngineIDWithGestureInfo(Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;)I

    move-result p1

    return p1

    .line 3620
    :cond_0
    iget p1, p0, Lcom/amap/api/col/3l/l;->F:I

    return p1
.end method

.method public final getFinalMatrix()[F
    .locals 1

    .line 6632
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 6633
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMvpMatrix()[F

    move-result-object v0

    return-object v0

    .line 6635
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->m:[F

    return-object v0
.end method

.method public final getGLMapEngine()Lcom/autonavi/base/ae/gmap/GLMapEngine;
    .locals 1

    .line 1102
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    return-object v0
.end method

.method public final getGLMapView()Landroid/view/View;
    .locals 2

    .line 2032
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_0

    .line 2033
    check-cast v0, Landroid/view/View;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getGeoCenter(ILcom/autonavi/amap/mapcore/IPoint;)V
    .locals 2

    .line 2830
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_0

    .line 2831
    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v0

    double-to-int p1, v0

    iput p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 2832
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v0

    double-to-int p1, v0

    iput p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    :cond_0
    return-void
.end method

.method public final getGlOverlayLayer()Lcom/amap/api/maps/interfaces/IGlOverlayLayer;
    .locals 1

    .line 1090
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    return-object v0
.end method

.method public final getGlOverlayMgrPtr()J
    .locals 2

    .line 6236
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 6237
    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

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

.method public final getInfoWindowDelegate()Lcom/amap/api/col/3l/av;
    .locals 1

    .line 1699
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->w:Lcom/amap/api/col/3l/av;

    return-object v0
.end method

.method public final getLatLng2Map(DDLcom/autonavi/base/amap/mapcore/FPoint;)V
    .locals 7

    .line 1577
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v6

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    move-object v5, v6

    .line 1578
    invoke-virtual/range {v0 .. v5}, Lcom/amap/api/col/3l/l;->latlon2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 1579
    iget p1, v6, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget p2, v6, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    invoke-virtual {p0, p1, p2, p5}, Lcom/amap/api/col/3l/l;->geo2Map(IILcom/autonavi/base/amap/mapcore/FPoint;)V

    .line 1580
    invoke-virtual {v6}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    return-void
.end method

.method public final getLatLng2Pixel(DDLcom/autonavi/amap/mapcore/IPoint;)V
    .locals 1

    .line 1630
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1634
    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_2

    const/16 v0, 0x14

    .line 1637
    :try_start_0
    invoke-static {p1, p2, p3, p4, v0}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->latLongToPixels(DDI)Landroid/graphics/Point;

    move-result-object p1

    .line 1638
    invoke-static {}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain()Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object p2

    .line 1639
    iget p3, p1, Landroid/graphics/Point;->x:I

    iget p4, p1, Landroid/graphics/Point;->y:I

    invoke-direct {p0, p3, p4, p2}, Lcom/amap/api/col/3l/l;->a(IILcom/autonavi/base/amap/mapcore/FPoint;)V

    .line 1642
    iget p3, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    const p4, -0x39e3c000    # -10000.0f

    cmpl-float p3, p3, p4

    if-nez p3, :cond_1

    iget p3, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    cmpl-float p3, p3, p4

    if-nez p3, :cond_1

    .line 1643
    iget-object p3, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget p4, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p3, p4}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNewMapState(I)Lcom/autonavi/amap/api/mapcore/IGLMapState;

    move-result-object p3

    check-cast p3, Lcom/autonavi/base/ae/gmap/GLMapState;

    const/4 p4, 0x0

    .line 1644
    invoke-virtual {p3, p4}, Lcom/autonavi/base/ae/gmap/GLMapState;->setCameraDegree(F)V

    .line 1645
    invoke-virtual {p3}, Lcom/autonavi/base/ae/gmap/GLMapState;->recalculate()V

    .line 1646
    iget p4, p1, Landroid/graphics/Point;->x:I

    iget p1, p1, Landroid/graphics/Point;->y:I

    invoke-virtual {p3, p4, p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapState;->p20ToScreenPoint(IILcom/autonavi/base/amap/mapcore/FPoint;)V

    .line 1647
    invoke-virtual {p3}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V

    .line 1649
    :cond_1
    iget p1, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    float-to-int p1, p1

    iput p1, p5, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 1650
    iget p1, p2, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    float-to-int p1, p1

    iput p1, p5, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 1653
    invoke-virtual {p2}, Lcom/autonavi/base/amap/mapcore/FPoint;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 1655
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_2
    return-void
.end method

.method public final getLatLngRect([Lcom/autonavi/amap/mapcore/DPoint;)V
    .locals 7

    .line 6796
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getGeoRectangle()Lcom/autonavi/base/amap/mapcore/Rectangle;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 6798
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/Rectangle;->getClipRect()[Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    .line 6801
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

    .line 6805
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final getLogoMarginRate(I)F
    .locals 1

    .line 2104
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 2105
    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ei;->a(I)F

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final getLogoPosition()I
    .locals 3

    .line 2073
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ag;->getLogoPosition()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    const-string v1, "AMapDelegateImp"

    const-string v2, "getLogoPosition"

    .line 2075
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2076
    invoke-virtual {v0}, Landroid/os/RemoteException;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public final getMainHandler()Landroid/os/Handler;
    .locals 1

    .line 5557
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    return-object v0
.end method

.method public final getMapAngle(I)F
    .locals 0

    .line 2822
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_0

    .line 2823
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

    .line 1752
    invoke-virtual/range {p0 .. p0}, Lcom/amap/api/col/3l/l;->getMapWidth()I

    move-result v7

    .line 1753
    invoke-virtual/range {p0 .. p0}, Lcom/amap/api/col/3l/l;->getMapHeight()I

    move-result v8

    if-lez v7, :cond_2

    if-lez v8, :cond_2

    .line 1754
    iget-object v1, v6, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    .line 1758
    :cond_0
    iget-object v1, v6, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    move/from16 v2, p2

    invoke-static {v1, v2}, Lcom/amap/api/col/3l/dx;->a(Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;F)F

    move-result v9

    .line 1760
    new-instance v10, Lcom/autonavi/base/ae/gmap/GLMapState;

    iget v1, v6, Lcom/amap/api/col/3l/l;->F:I

    iget-object v2, v6, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeInstance()J

    move-result-wide v2

    invoke-direct {v10, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapState;-><init>(IJ)V

    if-eqz v0, :cond_1

    .line 1762
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v11

    .line 1763
    iget-wide v1, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v3, v0, Lcom/amap/api/maps/model/LatLng;->longitude:D

    move-object/from16 v0, p0

    move-object v5, v11

    invoke-virtual/range {v0 .. v5}, Lcom/amap/api/col/3l/l;->latlon2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V

    move/from16 v0, p4

    .line 1764
    invoke-virtual {v10, v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->setCameraDegree(F)V

    move/from16 v0, p3

    .line 1765
    invoke-virtual {v10, v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapAngle(F)V

    .line 1766
    iget v0, v11, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-double v0, v0

    iget v2, v11, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-double v2, v2

    invoke-virtual {v10, v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapGeoCenter(DD)V

    .line 1767
    invoke-virtual {v10, v9}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapZoomer(F)V

    .line 1768
    invoke-virtual {v10}, Lcom/autonavi/base/ae/gmap/GLMapState;->recalculate()V

    .line 1771
    invoke-virtual {v11}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    .line 1773
    :cond_1
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v0

    const/4 v1, 0x0

    .line 1774
    invoke-direct {v6, v10, v1, v1, v0}, Lcom/amap/api/col/3l/l;->a(Lcom/autonavi/base/ae/gmap/GLMapState;IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 1775
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    iget-wide v12, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v14, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    const/16 v16, 0x0

    move-object v11, v1

    invoke-direct/range {v11 .. v16}, Lcom/amap/api/maps/model/LatLng;-><init>(DDZ)V

    .line 1776
    invoke-direct {v6, v10, v7, v8, v0}, Lcom/amap/api/col/3l/l;->a(Lcom/autonavi/base/ae/gmap/GLMapState;IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 1777
    new-instance v2, Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, v0, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v7, v0, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    const/16 v22, 0x0

    move-object/from16 v17, v2

    move-wide/from16 v18, v3

    move-wide/from16 v20, v7

    invoke-direct/range {v17 .. v22}, Lcom/amap/api/maps/model/LatLng;-><init>(DDZ)V

    .line 1779
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    .line 1780
    invoke-virtual {v10}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V

    .line 1781
    invoke-static {}, Lcom/amap/api/maps/model/LatLngBounds;->builder()Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->include(Lcom/amap/api/maps/model/LatLng;)Lcom/amap/api/maps/model/LatLngBounds$Builder;

    move-result-object v0

    .line 1782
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

    .line 5672
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    return-object v0
.end method

.method public final getMapContentApprovalNumber()Ljava/lang/String;
    .locals 4

    .line 5019
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result v0

    if-nez v0, :cond_1

    .line 5021
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/du;->d(Landroid/content/Context;)V

    .line 5023
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    const-string v1, "approval_number"

    const-string v2, "mc"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5024
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const-string v0, "GS(2021)5875\u53f7 | GS(2020)2189\u53f7"

    return-object v0

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getMapHeight()I
    .locals 1

    .line 5652
    iget v0, p0, Lcom/amap/api/col/3l/l;->h:I

    return v0
.end method

.method public final getMapPrintScreen(Lcom/amap/api/maps/AMap$onMapPrintScreenListener;)V
    .locals 2

    .line 5155
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v1, Lcom/amap/api/maps/AMap$onMapPrintScreenListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    const/16 p1, 0x14

    .line 5156
    iput p1, p0, Lcom/amap/api/col/3l/l;->U:I

    const/4 p1, 0x1

    .line 5157
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->V:Z

    .line 5158
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5160
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final getMapProjection()Lcom/autonavi/base/ae/gmap/GLMapState;
    .locals 2

    .line 1411
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 1412
    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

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

    .line 4655
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapHeight()I

    move-result v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3l/dx;->a(II)Z

    move-result v0

    if-nez v0, :cond_0

    .line 4656
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 4659
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4660
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 4663
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getMapScreenMarkers()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final getMapScreenShot(Lcom/amap/api/maps/AMap$OnMapScreenShotListener;Z)V
    .locals 2

    .line 5167
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v1, Lcom/amap/api/maps/AMap$OnMapScreenShotListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(Ljava/lang/Integer;Ljava/lang/Object;)V

    const/16 p1, 0x14

    .line 5168
    iput p1, p0, Lcom/amap/api/col/3l/l;->U:I

    .line 5169
    iput-boolean p2, p0, Lcom/amap/api/col/3l/l;->V:Z

    .line 5170
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5172
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final getMapTextZIndex()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5318
    iget v0, p0, Lcom/amap/api/col/3l/l;->af:I

    return v0
.end method

.method public final getMapType()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4350
    iget v0, p0, Lcom/amap/api/col/3l/l;->Y:I

    return v0
.end method

.method public final getMapWidth()I
    .locals 1

    .line 5647
    iget v0, p0, Lcom/amap/api/col/3l/l;->g:I

    return v0
.end method

.method public final getMapZoomScale()F
    .locals 1

    .line 3054
    iget v0, p0, Lcom/amap/api/col/3l/l;->ar:F

    return v0
.end method

.method public final getMaskLayerType()I
    .locals 1

    .line 2119
    iget v0, p0, Lcom/amap/api/col/3l/l;->ah:I

    return v0
.end method

.method public final getMaxZoomLevel()F
    .locals 1

    .line 3669
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 3670
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMaxZoomLevel()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 3673
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_0
    const/high16 v0, 0x41a00000    # 20.0f

    return v0
.end method

.method public final getMinZoomLevel()F
    .locals 1

    .line 3682
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 3683
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMinZoomLevel()F

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    .line 3686
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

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

    .line 4836
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    if-eqz v0, :cond_0

    .line 4837
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->t:Lcom/amap/api/col/3l/p;

    iget-object v0, v0, Lcom/amap/api/col/3l/p;->a:Landroid/location/Location;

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

    .line 6424
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    if-eqz v0, :cond_0

    .line 6425
    invoke-virtual {v0}, Lcom/amap/api/col/3l/cl;->a()Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getNativeEngineID()I
    .locals 1

    .line 7036
    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    return v0
.end method

.method public final getNativeMapController()J
    .locals 2

    .line 7028
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 7029
    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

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

    .line 1526
    :try_start_0
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v2, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_1

    .line 1527
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1530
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

    .line 1662
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1665
    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_1

    .line 1666
    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getMapState(I)Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1668
    invoke-virtual {v0, p1, p2, p3}, Lcom/autonavi/base/ae/gmap/GLMapState;->screenToP20Point(IILandroid/graphics/Point;)V

    :cond_1
    return-void
.end method

.method public final getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V
    .locals 4

    .line 1585
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1589
    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_1

    .line 1590
    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getMapState(I)Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1592
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v1

    .line 1593
    invoke-virtual {v0, p1, p2, v1}, Lcom/autonavi/base/ae/gmap/GLMapState;->screenToP20Point(IILandroid/graphics/Point;)V

    .line 1595
    iget p1, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-long p1, p1

    iget v0, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-long v2, v0

    const/16 v0, 0x14

    invoke-static {p1, p2, v2, v3, v0}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->pixelsToLatLong(JJI)Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 1596
    iget-wide v2, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    iput-wide v2, p3, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    .line 1597
    iget-wide v2, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iput-wide v2, p3, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    .line 1599
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    .line 1601
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    :cond_1
    return-void
.end method

.method public final getPreciseLevel(I)F
    .locals 0

    .line 1145
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz p1, :cond_0

    .line 1146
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

    .line 1515
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->y:Lcom/autonavi/base/amap/api/mapcore/IProjectionDelegate;

    return-object v0
.end method

.method public final getProjectionMatrix()[F
    .locals 1

    .line 6663
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 6664
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getProjectionMatrix()[F

    move-result-object v0

    return-object v0

    .line 6666
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->o:[F

    return-object v0
.end method

.method public final getRect()Landroid/graphics/Rect;
    .locals 1

    .line 1747
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->X:Landroid/graphics/Rect;

    return-object v0
.end method

.method public final getRenderMode()I
    .locals 1

    .line 3010
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->getRenderMode()I

    move-result v0

    return v0
.end method

.method public final getSX()I
    .locals 2

    .line 7020
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 7021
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

    .line 7011
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 7012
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

    .line 5036
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/du;->e(Landroid/content/Context;)V

    .line 5037
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    const-string v1, "approval_number"

    const-string v2, "si"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5038
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    const-string v0, "GS(2021)1328\u53f7"

    return-object v0
.end method

.method public final getScalePerPixel()F
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5179
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object v0

    iget-object v0, v0, Lcom/amap/api/maps/model/CameraPosition;->target:Lcom/amap/api/maps/model/LatLng;

    .line 5180
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getZoomLevel()F

    move-result v1

    .line 5181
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

    const-wide/high16 v4, 0x4070000000000000L    # 256.0

    float-to-double v0, v1

    .line 5182
    invoke-static {v6, v7, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    mul-double v0, v0, v4

    div-double/2addr v2, v0

    double-to-float v0, v2

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapZoomScale()F

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    mul-float v0, v0, v1

    return v0

    :catchall_0
    move-exception v0

    const-string v1, "AMapDelegateImp"

    const-string v2, "getScalePerPixel"

    .line 5184
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 5185
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 5186
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    const/4 v0, 0x0

    return v0
.end method

.method public final getSkyHeight()F
    .locals 1

    .line 5662
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSkyHeight()F

    move-result v0

    return v0
.end method

.method public final getTerrainApprovalNumber()Ljava/lang/String;
    .locals 4

    .line 5047
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {v0}, Lcom/amap/api/col/3l/du;->f(Landroid/content/Context;)V

    .line 5048
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    const-string v1, "approval_number"

    const-string v2, "te"

    const-string v3, ""

    invoke-static {v0, v1, v2, v3}, Lcom/amap/api/col/3l/dn;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5049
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

    .line 1510
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    return-object v0
.end method

.method public final getUnitLengthByZoom(I)F
    .locals 4

    .line 6985
    new-instance v0, Lcom/autonavi/base/ae/gmap/GLMapState;

    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeInstance()J

    move-result-wide v2

    invoke-direct {v0, v1, v2, v3}, Lcom/autonavi/base/ae/gmap/GLMapState;-><init>(IJ)V

    int-to-float p1, p1

    .line 6986
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapState;->setMapZoomer(F)V

    .line 6987
    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapState;->recalculate()V

    const/4 p1, 0x1

    .line 6988
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapState;->getGLUnitWithWin(I)F

    move-result p1

    .line 6989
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

    .line 5677
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 5678
    invoke-interface {v0}, Lcom/amap/api/col/3l/ei;->j()Landroid/view/View;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getViewMatrix()[F
    .locals 1

    .line 6655
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 6656
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getViewMatrix()[F

    move-result-object v0

    return-object v0

    .line 6658
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->n:[F

    return-object v0
.end method

.method public final getWaterMarkerPositon()Landroid/graphics/Point;
    .locals 1

    .line 2024
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 2025
    invoke-interface {v0}, Lcom/amap/api/col/3l/ei;->a()Landroid/graphics/Point;

    move-result-object v0

    return-object v0

    .line 2027
    :cond_0
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    return-object v0
.end method

.method public final getWorldVectorMapLanguage()Ljava/lang/String;
    .locals 1

    .line 5148
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aZ:Ljava/lang/String;

    return-object v0
.end method

.method public final getWorldVectorMapStyle()Ljava/lang/String;
    .locals 1

    .line 5118
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->ba:Ljava/lang/String;

    return-object v0
.end method

.method public final getZoomLevel()F
    .locals 1

    .line 1505
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->c()F

    move-result v0

    return v0
.end method

.method public final getZoomToSpanLevel(Lcom/amap/api/maps/model/LatLng;Lcom/amap/api/maps/model/LatLng;)F
    .locals 8

    .line 5386
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v0

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 5387
    iget-boolean v1, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-nez v1, :cond_1

    .line 5388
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

    .line 5390
    invoke-virtual {p1}, Lcom/amap/api/maps/model/LatLngBounds$Builder;->build()Lcom/amap/api/maps/model/LatLngBounds;

    move-result-object v5

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapWidth()I

    move-result v6

    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getMapHeight()I

    move-result v7

    .line 5389
    invoke-static/range {v0 .. v7}, Lcom/amap/api/col/3l/dx;->a(Lcom/autonavi/amap/mapcore/interfaces/IMapConfig;IIIILcom/amap/api/maps/model/LatLngBounds;II)Landroid/util/Pair;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 5392
    iget-object p1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1

    .line 5394
    :cond_0
    new-instance p1, Lcom/autonavi/base/ae/gmap/GLMapState;

    iget p2, p0, Lcom/amap/api/col/3l/l;->F:I

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getNativeInstance()J

    move-result-wide v0

    invoke-direct {p1, p2, v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapState;-><init>(IJ)V

    .line 5395
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapState;->getMapZoomer()F

    move-result p2

    .line 5396
    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/GLMapState;->recycle()V

    return p2

    .line 5400
    :cond_1
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p1

    :catchall_0
    move-exception p1

    .line 5403
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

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

    .line 7238
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    const/4 v1, -0x1

    if-nez v0, :cond_0

    return v1

    .line 7242
    :cond_0
    new-instance v0, Ljava/util/concurrent/FutureTask;

    new-instance v2, Lcom/amap/api/col/3l/l$38;

    invoke-direct {v2, p0, p1}, Lcom/amap/api/col/3l/l$38;-><init>(Lcom/amap/api/col/3l/l;Ljava/util/List;)V

    invoke-direct {v0, v2}, Ljava/util/concurrent/FutureTask;-><init>(Ljava/util/concurrent/Callable;)V

    .line 7249
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    .line 7252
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

    .line 7256
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 7254
    invoke-virtual {p1}, Ljava/util/concurrent/ExecutionException;->printStackTrace()V

    :goto_0
    return v1
.end method

.method public final hideInfoWindow()V
    .locals 1

    .line 1570
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->w:Lcom/amap/api/col/3l/av;

    if-eqz v0, :cond_0

    .line 1571
    invoke-virtual {v0}, Lcom/amap/api/col/3l/av;->c()V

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

    .line 4469
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isIndoorEnable()Z

    move-result v0

    return v0
.end method

.method public final isLockMapAngle(I)Z
    .locals 0

    .line 1253
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->g(I)Z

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

    .line 5667
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->J:Z

    return v0
.end method

.method public final isMyLocationEnabled()Z
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4547
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->E:Z

    return v0
.end method

.method public final isTouchPoiEnable()Z
    .locals 1

    .line 7002
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 7003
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

    .line 4422
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isTrafficEnabled()Z

    move-result v0

    return v0
.end method

.method public final isUseAnchor()Z
    .locals 1

    .line 2019
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->I:Z

    return v0
.end method

.method public final latlon2Geo(DDLcom/autonavi/amap/mapcore/IPoint;)V
    .locals 1

    const/16 v0, 0x14

    .line 1484
    invoke-static {p1, p2, p3, p4, v0}, Lcom/autonavi/amap/mapcore/VirtualEarthProjection;->latLongToPixels(DDI)Landroid/graphics/Point;

    move-result-object p1

    .line 1485
    iget p2, p1, Landroid/graphics/Point;->x:I

    iput p2, p5, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 1486
    iget p1, p1, Landroid/graphics/Point;->y:I

    iput p1, p5, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    return-void
.end method

.method public final loadWorldVectorMap(Z)V
    .locals 1

    .line 7276
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 7277
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAbroadEnable(Z)V

    :cond_0
    return-void
.end method

.method public final map2Geo(FFLcom/autonavi/amap/mapcore/IPoint;)V
    .locals 4

    float-to-double v0, p1

    .line 1944
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v2

    add-double/2addr v0, v2

    double-to-int p1, v0

    iput p1, p3, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    float-to-double p1, p2

    .line 1945
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v0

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

    .line 3698
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lcom/amap/api/maps/CameraUpdate;->getCameraUpdateFactoryDelegate()Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->moveCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 3700
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final moveCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 3708
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v0, 0x0

    .line 3716
    :try_start_0
    iget-boolean v1, p0, Lcom/amap/api/col/3l/l;->H:Z

    if-eqz v1, :cond_3

    .line 3720
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getStateMessageCount()I

    move-result v1

    if-lez v1, :cond_3

    .line 3722
    invoke-static {}, Lcom/amap/api/col/3l/al;->c()Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object v1

    .line 3723
    sget-object v2, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage$Type;->changeGeoCenterZoomTiltBearing:Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage$Type;

    iput-object v2, v1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->nowType:Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage$Type;

    .line 3724
    new-instance v2, Lcom/autonavi/amap/mapcore/DPoint;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v3

    iget-object v5, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 3725
    invoke-virtual {v5}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v5

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/autonavi/amap/mapcore/DPoint;-><init>(DD)V

    iput-object v2, v1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->geoPoint:Lcom/autonavi/amap/mapcore/DPoint;

    .line 3726
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v2

    iput v2, v1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->zoom:F

    .line 3727
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSR()F

    move-result v2

    iput v2, v1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->bearing:F

    .line 3728
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSC()F

    move-result v2

    iput v2, v1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->tilt:F

    .line 3730
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v2, p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->addMessage(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;Z)V

    .line 3739
    :cond_1
    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getStateMessageCount()I

    move-result v2

    if-lez v2, :cond_2

    .line 3740
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    .line 3741
    invoke-virtual {v2}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->getStateMessage()Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 3743
    invoke-virtual {v2, v1}, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->mergeCameraUpdateDelegate(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_2
    move-object p1, v1

    goto :goto_1

    :catchall_0
    move-exception v1

    .line 3752
    invoke-static {v1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 3755
    :cond_3
    :goto_1
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 3756
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v2, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {v1, v2, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->clearAnimations(IZ)V

    const/4 v1, 0x1

    .line 3757
    iput-boolean v1, p1, Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;->isChangeFinished:Z

    .line 3758
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->a(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V

    .line 3759
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v1, p1, v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->addMessage(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;Z)V

    :cond_4
    :goto_2
    return-void
.end method

.method public final onAMapAppResourceRequest(Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;)V
    .locals 2

    .line 6328
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-nez v0, :cond_0

    return-void

    .line 6332
    :cond_0
    const-class v1, Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    .line 6334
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

    .line 6339
    invoke-interface {v1, p1}, Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;->onRequest(Lcom/autonavi/base/ae/gmap/AMapAppRequestParam;)V

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final onActivityPause()V
    .locals 1

    const/4 v0, 0x1

    .line 718
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->H:Z

    .line 719
    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/l;->c(I)V

    return-void
.end method

.method public final onActivityResume()V
    .locals 1

    const/4 v0, 0x0

    .line 724
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->H:Z

    .line 725
    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/l;->d(I)V

    return-void
.end method

.method public final onChangeFinish()V
    .locals 2

    .line 5564
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0xb

    .line 5565
    iput v1, v0, Landroid/os/Message;->what:I

    .line 5566
    iget-object v1, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public final onDoubleTap(ILandroid/view/MotionEvent;)Z
    .locals 1

    .line 2239
    iget-boolean p1, p0, Lcom/amap/api/col/3l/l;->aw:Z

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 2243
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    .line 2244
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    .line 2245
    invoke-direct {p0, p1, p2}, Lcom/amap/api/col/3l/l;->a(II)Z

    return v0
.end method

.method public final onFling()V
    .locals 2

    .line 5638
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 5639
    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->setFlingState(Z)V

    .line 5642
    :cond_0
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->T:Z

    return-void
.end method

.method public final onIndoorBuildingActivity(I[B)V
    .locals 7

    const-string p1, "utf-8"

    if-eqz p2, :cond_3

    .line 5700
    :try_start_0
    array-length v0, p2

    if-lez v0, :cond_3

    .line 5701
    new-instance v0, Lcom/amap/api/col/3l/au;

    invoke-direct {v0}, Lcom/amap/api/col/3l/au;-><init>()V

    const/4 v1, 0x0

    .line 5704
    aget-byte v2, p2, v1

    .line 5705
    new-instance v3, Ljava/lang/String;

    const/4 v4, 0x1

    invoke-direct {v3, p2, v4, v2, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v3, v0, Lcom/amap/api/col/3l/au;->a:Ljava/lang/String;

    add-int/2addr v2, v4

    add-int/lit8 v3, v2, 0x1

    .line 5707
    aget-byte v2, p2, v2

    .line 5708
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p2, v3, v2, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v4, v0, Lcom/amap/api/col/3l/au;->b:Ljava/lang/String;

    add-int/2addr v3, v2

    add-int/lit8 v2, v3, 0x1

    .line 5710
    aget-byte v3, p2, v3

    .line 5711
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p2, v2, v3, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v4, v0, Lcom/amap/api/col/3l/au;->activeFloorName:Ljava/lang/String;

    add-int/2addr v2, v3

    .line 5713
    invoke-static {p2, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v3

    iput v3, v0, Lcom/amap/api/col/3l/au;->activeFloorIndex:I

    add-int/lit8 v2, v2, 0x4

    add-int/lit8 v3, v2, 0x1

    .line 5715
    aget-byte v2, p2, v2

    .line 5716
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p2, v3, v2, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v4, v0, Lcom/amap/api/col/3l/au;->poiid:Ljava/lang/String;

    add-int/2addr v3, v2

    add-int/lit8 v2, v3, 0x1

    .line 5720
    aget-byte v3, p2, v3

    .line 5721
    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, p2, v2, v3, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    iput-object v4, v0, Lcom/amap/api/col/3l/au;->h:Ljava/lang/String;

    add-int/2addr v2, v3

    .line 5724
    invoke-static {p2, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v3

    iput v3, v0, Lcom/amap/api/col/3l/au;->c:I

    add-int/lit8 v2, v2, 0x4

    .line 5726
    iget v3, v0, Lcom/amap/api/col/3l/au;->c:I

    new-array v3, v3, [I

    iput-object v3, v0, Lcom/amap/api/col/3l/au;->floor_indexs:[I

    .line 5727
    iget v3, v0, Lcom/amap/api/col/3l/au;->c:I

    new-array v3, v3, [Ljava/lang/String;

    iput-object v3, v0, Lcom/amap/api/col/3l/au;->floor_names:[Ljava/lang/String;

    .line 5728
    iget v3, v0, Lcom/amap/api/col/3l/au;->c:I

    new-array v3, v3, [Ljava/lang/String;

    iput-object v3, v0, Lcom/amap/api/col/3l/au;->d:[Ljava/lang/String;

    const/4 v3, 0x0

    .line 5729
    :goto_0
    iget v4, v0, Lcom/amap/api/col/3l/au;->c:I

    if-ge v3, v4, :cond_2

    .line 5730
    iget-object v4, v0, Lcom/amap/api/col/3l/au;->floor_indexs:[I

    invoke-static {p2, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v5

    aput v5, v4, v3

    add-int/lit8 v2, v2, 0x4

    add-int/lit8 v4, v2, 0x1

    .line 5732
    aget-byte v2, p2, v2

    if-lez v2, :cond_0

    .line 5734
    iget-object v5, v0, Lcom/amap/api/col/3l/au;->floor_names:[Ljava/lang/String;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, p2, v4, v2, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v6, v5, v3

    add-int/2addr v4, v2

    :cond_0
    add-int/lit8 v2, v4, 0x1

    .line 5738
    aget-byte v4, p2, v4

    if-lez v4, :cond_1

    .line 5740
    iget-object v5, v0, Lcom/amap/api/col/3l/au;->d:[Ljava/lang/String;

    new-instance v6, Ljava/lang/String;

    invoke-direct {v6, p2, v2, v4, p1}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    aput-object v6, v5, v3

    add-int/2addr v2, v4

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 5746
    :cond_2
    invoke-static {p2, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result p1

    iput p1, v0, Lcom/amap/api/col/3l/au;->e:I

    add-int/lit8 v2, v2, 0x4

    .line 5748
    iget p1, v0, Lcom/amap/api/col/3l/au;->e:I

    if-lez p1, :cond_4

    .line 5749
    iget p1, v0, Lcom/amap/api/col/3l/au;->e:I

    new-array p1, p1, [I

    iput-object p1, v0, Lcom/amap/api/col/3l/au;->f:[I

    .line 5750
    :goto_1
    iget p1, v0, Lcom/amap/api/col/3l/au;->e:I

    if-ge v1, p1, :cond_4

    .line 5751
    iget-object p1, v0, Lcom/amap/api/col/3l/au;->f:[I

    invoke-static {p2, v2}, Lcom/autonavi/base/amap/mapcore/tools/GLConvertUtil;->getInt([BI)I

    move-result v3

    aput v3, p1, v1

    add-int/lit8 v2, v2, 0x4

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    .line 5757
    :cond_4
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->bg:Lcom/amap/api/col/3l/au;

    .line 5758
    new-instance p1, Lcom/amap/api/col/3l/l$34;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3l/l$34;-><init>(Lcom/amap/api/col/3l/l;)V

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->post(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5767
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 5768
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final onLongPress(ILandroid/view/MotionEvent;)V
    .locals 8

    const/4 v0, 0x0

    .line 2140
    :try_start_0
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->Q:Z

    .line 2141
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->b(I)V

    .line 2143
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v1, 0x1

    invoke-interface {p1, p2, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getHitBaseOverlay(Landroid/view/MotionEvent;I)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    .line 2144
    instance-of v2, p1, Lcom/amap/api/maps/model/Marker;

    if-eqz v2, :cond_0

    .line 2145
    check-cast p1, Lcom/amap/api/maps/model/Marker;

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    .line 2148
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v2, 0x3

    invoke-interface {p1, p2, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getHitBaseOverlay(Landroid/view/MotionEvent;I)Lcom/amap/api/maps/model/BaseOverlay;

    move-result-object p1

    .line 2149
    instance-of v2, p1, Lcom/amap/api/maps/model/GLTFOverlay;

    if-eqz v2, :cond_1

    .line 2150
    check-cast p1, Lcom/amap/api/maps/model/GLTFOverlay;

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    .line 2153
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    .line 2154
    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->isDraggable()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 2155
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/Marker;->getPosition()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 2157
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object p2

    .line 2158
    iget-wide v3, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v5, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    move-object v2, p0

    move-object v7, p2

    invoke-virtual/range {v2 .. v7}, Lcom/amap/api/col/3l/l;->getLatLng2Pixel(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 2159
    iget p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    add-int/lit8 p1, p1, -0x3c

    iput p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 2160
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 2161
    iget v2, p2, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget v3, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    invoke-virtual {p0, v2, v3, p1}, Lcom/amap/api/col/3l/l;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2162
    new-instance v2, Lcom/amap/api/maps/model/LatLng;

    iget-wide v3, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v5, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 2163
    iget-object v3, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v3, v2}, Lcom/amap/api/maps/model/Marker;->setPosition(Lcom/amap/api/maps/model/LatLng;)V

    .line 2164
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    invoke-virtual {v3}, Lcom/amap/api/maps/model/Marker;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->set2Top(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 2166
    :try_start_1
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v3, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 2167
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_3

    .line 2168
    monitor-enter v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 2169
    :goto_0
    :try_start_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_2

    .line 2170
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    iget-object v4, p0, Lcom/amap/api/col/3l/l;->O:Lcom/amap/api/maps/model/Marker;

    invoke-interface {v3, v4}, Lcom/amap/api/maps/AMap$OnMarkerDragListener;->onMarkerDragStart(Lcom/amap/api/maps/model/Marker;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2172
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

    .line 2175
    invoke-static {v0, v2, v3}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2176
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 2178
    :cond_3
    :goto_1
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->M:Z

    .line 2181
    invoke-virtual {p2}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    .line 2182
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    goto/16 :goto_3

    .line 2186
    :cond_4
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lcom/amap/api/col/3l/l;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/GLTFOverlay;->isDraggable()Z

    move-result p1

    if-eqz p1, :cond_5

    .line 2187
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/GLTFOverlay;->getLatlng()Lcom/amap/api/maps/model/LatLng;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 2189
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object p2

    .line 2190
    iget-wide v3, p1, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-wide v5, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    move-object v2, p0

    move-object v7, p2

    invoke-virtual/range {v2 .. v7}, Lcom/amap/api/col/3l/l;->getLatLng2Pixel(DDLcom/autonavi/amap/mapcore/IPoint;)V

    .line 2191
    iget p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    add-int/lit8 p1, p1, -0x3c

    iput p1, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 2192
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object p1

    .line 2193
    iget v0, p2, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget v2, p2, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    invoke-virtual {p0, v0, v2, p1}, Lcom/amap/api/col/3l/l;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2194
    new-instance v0, Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, p1, Lcom/autonavi/amap/mapcore/DPoint;->y:D

    iget-wide v4, p1, Lcom/autonavi/amap/mapcore/DPoint;->x:D

    invoke-direct {v0, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 2195
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    invoke-virtual {v2, v0}, Lcom/amap/api/maps/model/GLTFOverlay;->setLatLng(Lcom/amap/api/maps/model/LatLng;)V

    .line 2196
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->P:Lcom/amap/api/maps/model/GLTFOverlay;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/GLTFOverlay;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->set2Top(Ljava/lang/String;)V

    .line 2198
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->N:Z

    .line 2201
    invoke-virtual {p2}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    .line 2202
    invoke-virtual {p1}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V

    goto :goto_3

    .line 2207
    :cond_5
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v2, Lcom/amap/api/maps/AMap$OnMapLongClickListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_7

    .line 2208
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_7

    .line 2209
    invoke-static {}, Lcom/autonavi/amap/mapcore/DPoint;->obtain()Lcom/autonavi/amap/mapcore/DPoint;

    move-result-object v2

    .line 2210
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    float-to-int v3, v3

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p2

    float-to-int p2, p2

    invoke-virtual {p0, v3, p2, v2}, Lcom/amap/api/col/3l/l;->getPixel2LatLng(IILcom/autonavi/amap/mapcore/DPoint;)V

    .line 2211
    monitor-enter p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 2212
    :goto_2
    :try_start_5
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-ge v0, p2, :cond_6

    .line 2213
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

    .line 2215
    :cond_6
    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 2216
    :try_start_6
    iput-boolean v1, p0, Lcom/amap/api/col/3l/l;->R:Z

    .line 2217
    invoke-virtual {v2}, Lcom/autonavi/amap/mapcore/DPoint;->recycle()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :catchall_2
    move-exception p2

    .line 2215
    :try_start_7
    monitor-exit p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :try_start_8
    throw p2

    .line 2222
    :cond_7
    :goto_3
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/16 p2, 0x1e

    invoke-virtual {p1, p2}, Lcom/autonavi/base/ae/gmap/GLMapRender;->resetTickCount(I)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    return-void

    :catchall_3
    move-exception p1

    const-string p2, "AMapDelegateImp"

    const-string v0, "onLongPress"

    .line 2224
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2225
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final onMapBlankClick(DD)V
    .locals 0

    .line 6221
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/amap/api/col/3l/l;->a(DD)V

    return-void
.end method

.method public final onMapPOIClick(Lcom/autonavi/base/ae/gmap/MapPoi;)V
    .locals 6

    .line 6204
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isTouchPoiEnable()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 6208
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v1, Lcom/amap/api/maps/AMap$OnPOIClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 6209
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_1

    if-eqz p1, :cond_1

    .line 6210
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v0

    const/16 v1, 0x14

    .line 6211
    iput v1, v0, Landroid/os/Message;->what:I

    .line 6212
    new-instance v1, Lcom/amap/api/maps/model/LatLng;

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/MapPoi;->getLatitude()D

    move-result-wide v2

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/MapPoi;->getLongitude()D

    move-result-wide v4

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 6213
    new-instance v2, Lcom/amap/api/maps/model/Poi;

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/MapPoi;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Lcom/autonavi/base/ae/gmap/MapPoi;->getPoiid()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v3, v1, p1}, Lcom/amap/api/maps/model/Poi;-><init>(Ljava/lang/String;Lcom/amap/api/maps/model/LatLng;Ljava/lang/String;)V

    .line 6214
    iput-object v2, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 6215
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public final onPause()V
    .locals 2

    .line 1820
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->f()V

    .line 1821
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1822
    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->setFlingState(Z)V

    :cond_0
    return-void
.end method

.method public final onResume()V
    .locals 2

    .line 1797
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    const/high16 v1, 0x41700000    # 15.0f

    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->setRenderFps(F)V

    .line 1798
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    const/4 v1, 0x0

    .line 1799
    invoke-interface {v0, v1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setRenderMode(I)V

    .line 1803
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    if-eqz v0, :cond_0

    .line 1804
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->setFlingState(Z)V

    .line 1808
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    if-eqz v0, :cond_1

    .line 1809
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/cl;->b()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    .line 1813
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final onSingleTapConfirmed(ILandroid/view/MotionEvent;)Z
    .locals 2

    .line 2261
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 v0, 0x1

    .line 2267
    :try_start_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->b(I)V

    .line 2270
    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/l;->h(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_1

    return v0

    .line 2275
    :cond_1
    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/l;->e(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_2

    return v0

    .line 2279
    :cond_2
    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/l;->g(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_3

    return v0

    .line 2284
    :cond_3
    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/l;->d(Landroid/view/MotionEvent;)Z

    .line 2289
    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/l;->f(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_4

    return v0

    .line 2294
    :cond_4
    invoke-direct {p0, p2}, Lcom/amap/api/col/3l/l;->c(Landroid/view/MotionEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception p1

    const-string p2, "AMapDelegateImp"

    const-string v1, "onSingleTapUp"

    .line 2296
    invoke-static {p1, p2, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 2297
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return v0
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 1856
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->H:Z

    const/4 v1, 0x0

    if-nez v0, :cond_7

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->at:Z

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1859
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->be:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/4 v2, 0x3

    iput v2, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureState:I

    .line 1860
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->be:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/16 v2, 0x8

    iput v2, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mGestureType:I

    .line 1861
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->be:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    const/4 v2, 0x2

    new-array v3, v2, [F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    aput v4, v3, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    const/4 v4, 0x1

    aput v1, v3, v4

    iput-object v3, v0, Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;->mLocation:[F

    .line 1862
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->be:Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->getEngineIDWithGestureInfo(Lcom/autonavi/base/ae/gmap/gesture/EAMapPlatformGestureInfo;)I

    .line 1864
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->l()V

    .line 1866
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    if-eqz v0, :cond_2

    if-eq v0, v4, :cond_1

    goto :goto_0

    .line 1873
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->e()V

    goto :goto_0

    .line 1868
    :cond_2
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->m()V

    .line 1869
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->d()V

    .line 1883
    :goto_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const-string v1, "AMapDelegateImp"

    if-ne v0, v2, :cond_3

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->M:Z

    if-eqz v0, :cond_3

    .line 1885
    :try_start_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->a(Landroid/view/MotionEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    const-string v0, "onDragMarker"

    .line 1887
    invoke-static {p1, v1, v0}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1888
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_1
    return v4

    .line 1893
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v2, :cond_4

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->N:Z

    if-eqz v0, :cond_4

    .line 1895
    :try_start_1
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->b(Landroid/view/MotionEvent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    const-string v0, "onDragGLTF"

    .line 1897
    invoke-static {p1, v1, v0}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1898
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :goto_2
    return v4

    .line 1904
    :cond_4
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ap:Z

    if-eqz v0, :cond_5

    .line 1909
    :try_start_2
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->ao:Lcom/amap/api/col/3l/z;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/z;->a(Landroid/view/MotionEvent;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v0

    .line 1911
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 1916
    :cond_5
    :goto_3
    :try_start_3
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v1, Lcom/amap/api/maps/AMap$OnMapTouchListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 1917
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_6

    .line 1918
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1919
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    .line 1920
    iput v1, v0, Landroid/os/Message;->what:I

    .line 1921
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iput-object p1, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1922
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    :catchall_3
    :cond_6
    return v4

    :cond_7
    :goto_4
    return v1
.end method

.method public final pixel2Map(IILandroid/graphics/PointF;)V
    .locals 3

    .line 1933
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->H:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 1934
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v0

    .line 1935
    invoke-virtual {p0, p1, p2, v0}, Lcom/amap/api/col/3l/l;->getPixel2Geo(IILcom/autonavi/amap/mapcore/IPoint;)V

    .line 1936
    iget p1, v0, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    int-to-float p1, p1

    iget-object p2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSX()D

    move-result-wide v1

    double-to-float p2, v1

    sub-float/2addr p1, p2

    iput p1, p3, Landroid/graphics/PointF;->x:F

    .line 1937
    iget p1, v0, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    int-to-float p1, p1

    iget-object p2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSY()D

    move-result-wide v1

    double-to-float p2, v1

    sub-float/2addr p1, p2

    iput p1, p3, Landroid/graphics/PointF;->y:F

    .line 1938
    invoke-virtual {v0}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    :cond_0
    return-void
.end method

.method public final post(Ljava/lang/Runnable;)V
    .locals 1

    .line 2124
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    if-eqz v0, :cond_0

    .line 2125
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public final queueEvent(Ljava/lang/Runnable;)V
    .locals 7

    const-string v0, "queueEvent"

    const-string v1, "AMapdelegateImp"

    const-wide/16 v2, -0x1

    .line 733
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

    .line 735
    :try_start_1
    invoke-static {v4}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 736
    invoke-static {v4, v1, v0}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    move-wide v4, v2

    :goto_0
    cmp-long v6, v4, v2

    if-eqz v6, :cond_0

    .line 740
    iget-wide v2, p0, Lcom/amap/api/col/3l/l;->am:J

    cmp-long v6, v4, v2

    if-nez v6, :cond_0

    .line 741
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void

    .line 743
    :cond_0
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v2, :cond_1

    .line 744
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    invoke-interface {v2, p1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_1
    return-void

    :catchall_1
    move-exception p1

    .line 748
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 749
    invoke-static {p1, v1, v0}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final redrawInfoWindow()V
    .locals 2

    .line 1688
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1692
    :cond_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_1

    .line 1693
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    const/16 v1, 0x12

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_1
    return-void
.end method

.method public final refreshLogo()V
    .locals 1

    .line 6978
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 6979
    invoke-interface {v0}, Lcom/amap/api/col/3l/ei;->c()V

    :cond_0
    return-void
.end method

.method public final reloadMap()V
    .locals 0

    return-void
.end method

.method public final reloadMapCustomStyle()V
    .locals 1

    .line 6433
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aH:Lcom/amap/api/col/3l/k;

    if-eqz v0, :cond_0

    .line 6434
    invoke-virtual {v0}, Lcom/amap/api/col/3l/k;->b()V

    :cond_0
    return-void
.end method

.method public final removeAMapAppResourceListener(Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;)V
    .locals 2

    .line 7231
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7232
    const-class v1, Lcom/amap/api/maps/AMap$AMapAppResourceRequestListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeEngineGLOverlay(Lcom/autonavi/base/ae/gmap/gloverlay/BaseMapOverlay;)V
    .locals 1

    .line 6615
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 6616
    new-instance v0, Lcom/amap/api/col/3l/l$37;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3l/l$37;-><init>(Lcom/amap/api/col/3l/l;Lcom/autonavi/base/ae/gmap/gloverlay/BaseMapOverlay;)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public final removeGLModel(Ljava/lang/String;)Z
    .locals 2

    .line 1463
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-interface {v0, p1}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->removeOverlay(Ljava/lang/String;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "removeGLModel"

    .line 1466
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1467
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

    .line 1455
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 1456
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->D:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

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

    .line 7132
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7133
    const-class v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7208
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7209
    const-class v1, Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7200
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7201
    const-class v1, Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7139
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7140
    const-class v1, Lcom/amap/api/maps/AMap$OnMapClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnMapLoadedListener(Lcom/amap/api/maps/AMap$OnMapLoadedListener;)V
    .locals 2

    .line 7159
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7160
    const-class v1, Lcom/amap/api/maps/AMap$OnMapLoadedListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7193
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7194
    const-class v1, Lcom/amap/api/maps/AMap$OnMapLongClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7166
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7167
    const-class v1, Lcom/amap/api/maps/AMap$OnMapTouchListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7173
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7174
    const-class v1, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final removeOnMarkerDragListener(Lcom/amap/api/maps/AMap$OnMarkerDragListener;)V
    .locals 2

    .line 7152
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7153
    const-class v1, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7216
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7217
    const-class v1, Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7187
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7188
    const-class v1, Lcom/amap/api/maps/AMap$OnPOIClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 7180
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 7181
    const-class v1, Lcom/amap/api/maps/AMap$OnPolylineClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->b(Ljava/lang/Integer;Ljava/lang/Object;)V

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

    .line 5206
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->removecache(Lcom/amap/api/maps/AMap$OnCacheRemoveListener;)V

    return-void
.end method

.method public final removecache(Lcom/amap/api/maps/AMap$OnCacheRemoveListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5211
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 5213
    :try_start_0
    new-instance v0, Lcom/amap/api/col/3l/l$d;

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {v0, p0, v1, p1}, Lcom/amap/api/col/3l/l$d;-><init>(Lcom/amap/api/col/3l/l;Landroid/content/Context;Lcom/amap/api/maps/AMap$OnCacheRemoveListener;)V

    .line 5215
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 5216
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "removecache"

    .line 5218
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 5219
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 5220
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method public final renderSurface(Ljavax/microedition/khronos/opengles/GL10;)V
    .locals 0

    .line 6781
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->drawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    return-void
.end method

.method public final requestRender()V
    .locals 1

    .line 2986
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapRender;->isRenderPause()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2987
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->requestRender()V

    :cond_0
    return-void
.end method

.method public final resetMinMaxZoomPreference()V
    .locals 4

    .line 5479
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->resetMinMaxZoomPreference()V

    .line 5483
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ag;->isZoomControlsEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isNeedUpdateZoomControllerState()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 5484
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v1, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 5485
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    .line 5486
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    .line 5487
    :goto_0
    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 5488
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v3

    invoke-interface {v2, v3}, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;->invalidateZoomController(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 5490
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

    .line 5494
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final resetRenderTime()V
    .locals 2

    .line 2949
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    .line 2950
    invoke-virtual {v0, v1}, Lcom/autonavi/base/ae/gmap/GLMapRender;->resetTickCount(I)V

    :cond_0
    return-void
.end method

.method public final resetRenderTimeLongLong()V
    .locals 2

    .line 2939
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->an:Lcom/autonavi/base/ae/gmap/GLMapRender;

    if-eqz v0, :cond_0

    const/16 v1, 0x1e

    .line 2940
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

    .line 4537
    :try_start_0
    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/l;->c(I)V

    .line 4538
    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3l/l;->a(IZ)V

    .line 4539
    iget p1, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->d(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4541
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setAMapGestureListener(Lcom/amap/api/maps/model/AMapGestureListener;)V
    .locals 1

    .line 5377
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->ao:Lcom/amap/api/col/3l/z;

    if-eqz v0, :cond_0

    .line 5378
    iput-object p1, p0, Lcom/amap/api/col/3l/l;->v:Lcom/amap/api/maps/model/AMapGestureListener;

    .line 5379
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/z;->a(Lcom/amap/api/maps/model/AMapGestureListener;)V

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

    .line 5284
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->I:Z

    .line 5286
    iput p1, p0, Lcom/amap/api/col/3l/l;->aC:I

    .line 5287
    iput p2, p0, Lcom/amap/api/col/3l/l;->aD:I

    .line 5288
    iget-boolean p1, p0, Lcom/amap/api/col/3l/l;->ax:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz p1, :cond_2

    .line 5289
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorX()I

    move-result p1

    iget p2, p0, Lcom/amap/api/col/3l/l;->aC:I

    if-ne p1, p2, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getAnchorY()I

    move-result p1

    iget p2, p0, Lcom/amap/api/col/3l/l;->aD:I

    if-eq p1, p2, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 5290
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget p2, p0, Lcom/amap/api/col/3l/l;->aC:I

    invoke-virtual {p1, p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorX(I)V

    .line 5291
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget p2, p0, Lcom/amap/api/col/3l/l;->aD:I

    invoke-virtual {p1, p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setAnchorY(I)V

    .line 5295
    new-instance p1, Lcom/amap/api/col/3l/l$31;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3l/l$31;-><init>(Lcom/amap/api/col/3l/l;)V

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    :cond_2
    return-void
.end method

.method public final setConstructingRoadEnable(Z)V
    .locals 1

    .line 4750
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ax:Z

    if-eqz v0, :cond_0

    .line 4751
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4752
    new-instance v0, Lcom/amap/api/col/3l/l$28;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3l/l$28;-><init>(Lcom/amap/api/col/3l/l;Z)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    .line 4764
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aR:Lcom/amap/api/col/3l/l$a;

    iput-boolean p1, v0, Lcom/amap/api/col/3l/l$a;->c:Z

    .line 4765
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aR:Lcom/amap/api/col/3l/l$a;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    .line 4766
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aR:Lcom/amap/api/col/3l/l$a;

    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    iput v0, p1, Lcom/amap/api/col/3l/l$a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4769
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setCustomMapStyle(Lcom/amap/api/maps/model/CustomMapStyleOptions;)V
    .locals 2

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 6385
    :try_start_0
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/l;->a(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 6388
    :cond_0
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->isEnable()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 6389
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 6390
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTexturePath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 6391
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleTextureData()[B

    move-result-object v0

    if-nez v0, :cond_1

    .line 6392
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResDataPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 6393
    invoke-virtual {p1}, Lcom/amap/api/maps/model/CustomMapStyleOptions;->getStyleResData()[B

    move-result-object v0

    if-eqz v0, :cond_2

    .line 6396
    :cond_1
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->o()V

    .line 6399
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aH:Lcom/amap/api/col/3l/k;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/k;->c()V

    .line 6400
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aH:Lcom/amap/api/col/3l/k;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/k;->a(Lcom/amap/api/maps/model/CustomMapStyleOptions;)V

    .line 6402
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_3

    .line 6403
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    invoke-virtual {p1}, Lcom/autonavi/extra/b;->i()V

    .line 6408
    :cond_3
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 6410
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setCustomMapStyle(Z[B)V
    .locals 1

    const/4 v0, 0x0

    .line 6510
    invoke-direct {p0, p1, p2, v0}, Lcom/amap/api/col/3l/l;->a(Z[BZ)V

    return-void
.end method

.method public final setCustomMapStyleID(Ljava/lang/String;)V
    .locals 1

    .line 6366
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStyleID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 6367
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomStyleID(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 6368
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->A:Z

    :cond_0
    return-void
.end method

.method public final setCustomMapStylePath(Ljava/lang/String;)V
    .locals 1

    .line 6358
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStylePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 6359
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomStylePath(Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 6360
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->A:Z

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

    .line 5279
    iput-object p1, p0, Lcom/amap/api/col/3l/l;->ag:Lcom/amap/api/maps/CustomRenderer;

    return-void
.end method

.method public final setCustomTextureResourcePath(Ljava/lang/String;)V
    .locals 1

    .line 6374
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 6375
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setCustomTextureResourcePath(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final setGestureStatus(II)V
    .locals 0

    .line 1131
    iget p1, p0, Lcom/amap/api/col/3l/l;->aB:I

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    if-ne p2, p1, :cond_0

    return-void

    .line 1134
    :cond_0
    iput p2, p0, Lcom/amap/api/col/3l/l;->aB:I

    return-void
.end method

.method public final setHideLogoEnble(Z)V
    .locals 1

    .line 6956
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 6957
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setHideLogoEnble(Z)V

    .line 6958
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 6959
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/ag;->setLogoEnable(Z)V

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

    .line 5345
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_2

    .line 5349
    iget-object v0, p1, Lcom/amap/api/maps/model/IndoorBuildingInfo;->activeFloorName:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, p1, Lcom/amap/api/maps/model/IndoorBuildingInfo;->poiid:Ljava/lang/String;

    if-nez v0, :cond_1

    goto :goto_0

    .line 5354
    :cond_1
    check-cast p1, Lcom/amap/api/col/3l/au;

    iput-object p1, p0, Lcom/amap/api/col/3l/l;->c:Lcom/amap/api/col/3l/au;

    .line 5360
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 5361
    new-instance p1, Lcom/amap/api/col/3l/l$33;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3l/l$33;-><init>(Lcom/amap/api/col/3l/l;)V

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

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

    .line 4475
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_5

    .line 4476
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setIndoorEnable(Z)V

    .line 4477
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    if-eqz p1, :cond_0

    .line 4479
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_4

    .line 4480
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v2, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {v0, v2, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setIndoorEnable(IZ)V

    goto :goto_2

    .line 4484
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 4485
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    iget v2, p0, Lcom/amap/api/col/3l/l;->F:I

    invoke-virtual {v0, v2, v1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setIndoorEnable(IZ)V

    .line 4488
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isSetLimitZoomLevel()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMaxZoomLevel()F

    move-result v2

    goto :goto_0

    :cond_2
    const/high16 v2, 0x41a00000    # 20.0f

    :goto_0
    iput v2, v0, Lcom/autonavi/base/amap/mapcore/MapConfig;->maxZoomLevel:F
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 4490
    :try_start_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ag;->isZoomControlsEnabled()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 4491
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v2, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 4492
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_4

    .line 4493
    monitor-enter v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 4494
    :goto_1
    :try_start_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 4495
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getSZ()F

    move-result v3

    invoke-interface {v2, v3}, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;->invalidateZoomController(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 4497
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

    .line 4506
    :catchall_1
    :cond_4
    :goto_2
    :try_start_4
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/amap/api/col/3l/du;->c(Landroid/content/Context;Z)V

    .line 4507
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ag;->isIndoorSwitchEnabled()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 4508
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->j:Landroid/os/Handler;

    new-instance v1, Lcom/amap/api/col/3l/l$23;

    invoke-direct {v1, p0, p1}, Lcom/amap/api/col/3l/l$23;-><init>(Lcom/amap/api/col/3l/l;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 4525
    :cond_5
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aV:Lcom/amap/api/col/3l/l$a;

    iput-boolean p1, v0, Lcom/amap/api/col/3l/l$a;->c:Z

    .line 4526
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aV:Lcom/amap/api/col/3l/l$a;

    iput-boolean v1, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    .line 4527
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aV:Lcom/amap/api/col/3l/l$a;

    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    iput v0, p1, Lcom/amap/api/col/3l/l$a;->f:I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_6
    return-void

    :catchall_2
    move-exception p1

    .line 4530
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setInfoWindowAdapter(Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5003
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 5007
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->w:Lcom/amap/api/col/3l/av;

    if-eqz v0, :cond_1

    .line 5008
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/av;->a(Lcom/amap/api/maps/AMap$CommonInfoWindowAdapter;)V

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

    .line 4992
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4996
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->w:Lcom/amap/api/col/3l/av;

    if-eqz v0, :cond_1

    .line 4997
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/av;->a(Lcom/amap/api/maps/AMap$InfoWindowAdapter;)V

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

    .line 4589
    new-instance v0, Lcom/amap/api/col/3l/l$24;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3l/l$24;-><init>(Lcom/amap/api/col/3l/l;Z)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final setLocationSource(Lcom/amap/api/maps/LocationSource;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4845
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4850
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    instance-of v0, v0, Lcom/amap/api/col/3l/aw;

    if-eqz v0, :cond_1

    .line 4851
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    invoke-interface {v0}, Lcom/amap/api/maps/LocationSource;->deactivate()V

    .line 4853
    :cond_1
    iput-object p1, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    if-eqz p1, :cond_2

    .line 4855
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Lcom/amap/api/col/3l/ei;->h(Ljava/lang/Boolean;)V

    return-void

    .line 4857
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, v0}, Lcom/amap/api/col/3l/ei;->h(Ljava/lang/Boolean;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "setLocationSource"

    .line 4860
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 4861
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 4862
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setLogoBottomMargin(I)V
    .locals 1

    .line 2090
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 2091
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ei;->c(Ljava/lang/Integer;)V

    :cond_0
    return-void
.end method

.method public final setLogoLeftMargin(I)V
    .locals 1

    .line 2097
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 2098
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ei;->d(Ljava/lang/Integer;)V

    :cond_0
    return-void
.end method

.method public final setLogoMarginRate(IF)V
    .locals 1

    .line 2112
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 2113
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Lcom/amap/api/col/3l/ei;->a(Ljava/lang/Integer;Ljava/lang/Float;)V

    :cond_0
    return-void
.end method

.method public final setLogoPosition(I)V
    .locals 1

    .line 2083
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 2084
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ei;->b(Ljava/lang/Integer;)V

    :cond_0
    return-void
.end method

.method public final setMapCustomEnable(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 6496
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->o()V

    :cond_0
    const/4 v0, 0x0

    .line 6499
    invoke-virtual {p0, p1, v0}, Lcom/amap/api/col/3l/l;->setMapCustomEnable(ZZ)V

    return-void
.end method

.method public final setMapCustomEnable(ZZ)V
    .locals 4

    .line 6447
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_5

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    move v1, p2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 6459
    :goto_0
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStylePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    .line 6460
    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStyleID()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 6470
    :try_start_0
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isProFunctionAuthEnable()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStyleID()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 6472
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->ak:Lcom/amap/api/col/3l/cs;

    if-eqz v2, :cond_2

    .line 6473
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->ak:Lcom/amap/api/col/3l/cs;

    iget-object v3, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v3}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getCustomStyleID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/amap/api/col/3l/cs;->a(Ljava/lang/String;)V

    .line 6474
    iget-object v2, p0, Lcom/amap/api/col/3l/l;->ak:Lcom/amap/api/col/3l/cs;

    invoke-virtual {v2}, Lcom/amap/api/col/3l/cs;->b()V

    goto :goto_1

    :catchall_0
    move-exception p1

    goto :goto_2

    :cond_2
    :goto_1
    if-nez p2, :cond_3

    .line 6478
    iget-boolean p2, p0, Lcom/amap/api/col/3l/l;->A:Z

    if-nez p2, :cond_3

    iget-object p2, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p2}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result p2

    xor-int/2addr p2, p1

    if-eqz p2, :cond_4

    :cond_3
    const/4 p2, 0x0

    .line 6479
    invoke-direct {p0, p1, p2, v1}, Lcom/amap/api/col/3l/l;->a(Z[BZ)V

    .line 6481
    :cond_4
    iput-boolean v0, p0, Lcom/amap/api/col/3l/l;->A:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 6483
    :goto_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 6484
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void

    .line 6487
    :cond_5
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->aM:Lcom/amap/api/col/3l/l$a;

    const/4 v0, 0x1

    iput-boolean v0, p2, Lcom/amap/api/col/3l/l$a;->b:Z

    .line 6488
    iget-object p2, p0, Lcom/amap/api/col/3l/l;->aM:Lcom/amap/api/col/3l/l$a;

    iput-boolean p1, p2, Lcom/amap/api/col/3l/l$a;->c:Z

    return-void
.end method

.method public final setMapEnable(Z)V
    .locals 1

    .line 1095
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 1096
    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapEnable(Z)V

    :cond_0
    return-void
.end method

.method public final setMapLanguage(Ljava/lang/String;)V
    .locals 2

    .line 5057
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-nez v0, :cond_0

    goto :goto_2

    .line 5061
    :cond_0
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 5065
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMapLanguage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    const-string v0, "en"

    .line 5070
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x1

    xor-int/2addr p1, v1

    if-eqz p1, :cond_3

    .line 5072
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    const-string v0, "zh_cn"

    invoke-virtual {p1, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapLanguage(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 5073
    iput p1, p0, Lcom/amap/api/col/3l/l;->af:I

    goto :goto_1

    .line 5075
    :cond_3
    iget p1, p0, Lcom/amap/api/col/3l/l;->Y:I

    if-eq p1, v1, :cond_4

    .line 5077
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/amap/api/col/3l/l;->setMapType(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 5079
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 5080
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 5083
    :cond_4
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {p1, v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMapLanguage(Ljava/lang/String;)V

    const/16 p1, -0x2710

    .line 5084
    iput p1, p0, Lcom/amap/api/col/3l/l;->af:I

    .line 5088
    :goto_1
    :try_start_1
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->getCameraPosition()Lcom/amap/api/maps/model/CameraPosition;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->b(Lcom/amap/api/maps/model/CameraPosition;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    :catchall_1
    move-exception p1

    .line 5090
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 5091
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_5
    :goto_2
    return-void
.end method

.method public final setMapStatusLimits(Lcom/amap/api/maps/model/LatLngBounds;)V
    .locals 1

    .line 5501
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setLimitLatLngBounds(Lcom/amap/api/maps/model/LatLngBounds;)V

    .line 5502
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->p()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5504
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 5505
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setMapTextEnable(Z)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4669
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ax:Z

    if-eqz v0, :cond_0

    .line 4670
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4671
    new-instance v0, Lcom/amap/api/col/3l/l$25;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3l/l$25;-><init>(Lcom/amap/api/col/3l/l;Z)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    .line 4682
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aO:Lcom/amap/api/col/3l/l$a;

    iput-boolean p1, v0, Lcom/amap/api/col/3l/l$a;->c:Z

    .line 4683
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aO:Lcom/amap/api/col/3l/l$a;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    .line 4684
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aO:Lcom/amap/api/col/3l/l$a;

    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    iput v0, p1, Lcom/amap/api/col/3l/l$a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4687
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setMapTextZIndex(I)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 5312
    iput p1, p0, Lcom/amap/api/col/3l/l;->af:I

    const/4 p1, 0x0

    .line 5313
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->i:Z

    return-void
.end method

.method public final setMapType(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4355
    iget v0, p0, Lcom/amap/api/col/3l/l;->Y:I

    if-ne p1, v0, :cond_1

    .line 4357
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->isCustomStyleEnable()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    .line 4361
    :cond_1
    iput p1, p0, Lcom/amap/api/col/3l/l;->Y:I

    .line 4362
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/l;->h(I)V

    return-void
.end method

.method public final setMapWidgetListener(Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;)V
    .locals 2

    .line 316
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 317
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v1, Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V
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

    .line 5469
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0, p1}, Lcom/autonavi/base/amap/mapcore/MapConfig;->setMaxZoomLevel(F)V

    return-void
.end method

.method public final setMinZoomLevel(F)V
    .locals 1

    .line 5474
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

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

    .line 4552
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4556
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_4

    .line 4557
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    if-eqz v0, :cond_3

    if-eqz p1, :cond_1

    .line 4559
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->t:Lcom/amap/api/col/3l/p;

    invoke-interface {v0, v1}, Lcom/amap/api/maps/LocationSource;->activate(Lcom/amap/api/maps/LocationSource$OnLocationChangedListener;)V

    .line 4560
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/ei;->h(Ljava/lang/Boolean;)V

    .line 4561
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    if-nez v0, :cond_4

    .line 4562
    new-instance v0, Lcom/amap/api/col/3l/cl;

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3l/cl;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    goto :goto_0

    .line 4565
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    if-eqz v0, :cond_2

    .line 4566
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/cl;->c()V

    const/4 v0, 0x0

    .line 4567
    iput-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    .line 4569
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    invoke-interface {v0}, Lcom/amap/api/maps/LocationSource;->deactivate()V

    goto :goto_0

    .line 4572
    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {v0, v1}, Lcom/amap/api/col/3l/ei;->h(Ljava/lang/Boolean;)V

    :cond_4
    :goto_0
    if-nez p1, :cond_5

    .line 4576
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->z:Lcom/amap/api/col/3l/ag;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/ag;->setMyLocationButtonEnabled(Z)V

    .line 4578
    :cond_5
    iput-boolean p1, p0, Lcom/amap/api/col/3l/l;->E:Z

    .line 4579
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "setMyLocationEnabled"

    .line 4581
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 4582
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 4583
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setMyLocationRotateAngle(F)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4869
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    if-eqz v0, :cond_0

    .line 4870
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/cl;->a(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 4873
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setMyLocationStyle(Lcom/amap/api/maps/model/MyLocationStyle;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4602
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4608
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    if-nez v0, :cond_1

    .line 4609
    new-instance v0, Lcom/amap/api/col/3l/cl;

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3l/cl;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    .line 4613
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    if-eqz v0, :cond_4

    .line 4614
    invoke-virtual {p1}, Lcom/amap/api/maps/model/MyLocationStyle;->getInterval()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    cmp-long v4, v0, v2

    if-gez v4, :cond_2

    .line 4616
    invoke-virtual {p1, v2, v3}, Lcom/amap/api/maps/model/MyLocationStyle;->interval(J)Lcom/amap/api/maps/model/MyLocationStyle;

    .line 4620
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    instance-of v0, v0, Lcom/amap/api/col/3l/aw;

    if-eqz v0, :cond_3

    .line 4621
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    check-cast v0, Lcom/amap/api/col/3l/aw;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/MyLocationStyle;->getInterval()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/amap/api/col/3l/aw;->a(J)V

    .line 4623
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    check-cast v0, Lcom/amap/api/col/3l/aw;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/MyLocationStyle;->getMyLocationType()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/aw;->a(I)V

    .line 4627
    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/cl;->a(Lcom/amap/api/maps/model/MyLocationStyle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    return-void

    :catchall_0
    move-exception p1

    .line 4631
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setMyLocationType(I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4639
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    if-eqz v0, :cond_0

    .line 4640
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/cl;->a()Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 4641
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/cl;->a()Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/amap/api/maps/model/MyLocationStyle;->myLocationType(I)Lcom/amap/api/maps/model/MyLocationStyle;

    .line 4642
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/cl;->a()Lcom/amap/api/maps/model/MyLocationStyle;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->setMyLocationStyle(Lcom/amap/api/maps/model/MyLocationStyle;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 4648
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setNaviLabelEnable(ZII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4723
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ax:Z

    if-eqz v0, :cond_0

    .line 4724
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4725
    new-instance v0, Lcom/amap/api/col/3l/l$27;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/amap/api/col/3l/l$27;-><init>(Lcom/amap/api/col/3l/l;ZII)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    .line 4736
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aQ:Lcom/amap/api/col/3l/l$a;

    iput-boolean p1, v0, Lcom/amap/api/col/3l/l$a;->c:Z

    .line 4737
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aQ:Lcom/amap/api/col/3l/l$a;

    iput p2, p1, Lcom/amap/api/col/3l/l$a;->g:I

    .line 4738
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aQ:Lcom/amap/api/col/3l/l$a;

    iput p3, p1, Lcom/amap/api/col/3l/l$a;->h:I

    .line 4739
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aQ:Lcom/amap/api/col/3l/l$a;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    .line 4740
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aQ:Lcom/amap/api/col/3l/l$a;

    iget p2, p0, Lcom/amap/api/col/3l/l;->F:I

    iput p2, p1, Lcom/amap/api/col/3l/l$a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4743
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setOnCameraChangeListener(Lcom/amap/api/maps/AMap$OnCameraChangeListener;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 4958
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 4959
    const-class v1, Lcom/amap/api/maps/AMap$OnCameraChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V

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

    .line 4975
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 4976
    const-class v1, Lcom/amap/api/maps/AMap$OnIndoorBuildingActiveListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V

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

    .line 4966
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 4967
    const-class v1, Lcom/amap/api/maps/AMap$OnInfoWindowClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V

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

    .line 4894
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 4895
    const-class v1, Lcom/amap/api/maps/AMap$OnMapClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V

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

    .line 4918
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 4919
    const-class v1, Lcom/amap/api/maps/AMap$OnMapLongClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V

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

    .line 4902
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 4903
    const-class v1, Lcom/amap/api/maps/AMap$OnMapTouchListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V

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

    .line 4950
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 4951
    const-class v1, Lcom/amap/api/maps/AMap$OnMapLoadedListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V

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

    .line 4926
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 4927
    const-class v1, Lcom/amap/api/maps/AMap$OnMarkerClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V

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

    .line 4942
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 4943
    const-class v1, Lcom/amap/api/maps/AMap$OnMarkerDragListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setOnMultiPointClickListener(Lcom/amap/api/maps/AMap$OnMultiPointClickListener;)V
    .locals 0

    .line 5014
    iput-object p1, p0, Lcom/amap/api/col/3l/l;->aG:Lcom/amap/api/maps/AMap$OnMultiPointClickListener;

    return-void
.end method

.method public final setOnMyLocationChangeListener(Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;)V
    .locals 2

    .line 4983
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 4984
    const-class v1, Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V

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

    .line 4910
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 4911
    const-class v1, Lcom/amap/api/maps/AMap$OnPOIClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V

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

    .line 4934
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    if-eqz v0, :cond_0

    .line 4935
    const-class v1, Lcom/amap/api/maps/AMap$OnPolylineClickListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1, p1}, Lcom/amap/api/col/3l/q;->a(ILjava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public final setRenderFps(I)V
    .locals 2

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 5332
    :try_start_0
    iput p1, p0, Lcom/amap/api/col/3l/l;->ai:I

    goto :goto_0

    :cond_0
    const/16 v0, 0xa

    const/16 v1, 0x28

    .line 5334
    invoke-static {p1, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3l/l;->ai:I

    .line 5336
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-static {p1}, Lcom/amap/api/col/3l/du;->g(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 5338
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    .line 5339
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final setRenderMode(I)V
    .locals 1

    .line 6898
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    if-eqz v0, :cond_0

    .line 6899
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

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

    .line 4698
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ax:Z

    if-eqz v0, :cond_0

    .line 4699
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4700
    new-instance v0, Lcom/amap/api/col/3l/l$26;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3l/l$26;-><init>(Lcom/amap/api/col/3l/l;Z)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    .line 4711
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aP:Lcom/amap/api/col/3l/l$a;

    iput-boolean p1, v0, Lcom/amap/api/col/3l/l$a;->c:Z

    .line 4712
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aP:Lcom/amap/api/col/3l/l$a;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    .line 4713
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aP:Lcom/amap/api/col/3l/l$a;

    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    iput v0, p1, Lcom/amap/api/col/3l/l$a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4716
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setRunLowFrame(Z)V
    .locals 1

    if-nez p1, :cond_0

    .line 5194
    :try_start_0
    iget p1, p0, Lcom/amap/api/col/3l/l;->ai:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    .line 5197
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->m()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 5200
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public final setTerrainAuth(Z)V
    .locals 1

    .line 6345
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 6349
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-nez v0, :cond_1

    return-void

    .line 6353
    :cond_1
    invoke-virtual {v0, p1}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->setTerrainAuth(Z)V

    return-void
.end method

.method public final setTouchPoiEnable(Z)V
    .locals 1

    .line 6995
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_0

    .line 6996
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

    .line 4431
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 4433
    new-instance v0, Lcom/amap/api/col/3l/l$22;

    invoke-direct {v0, p0, p1, p1}, Lcom/amap/api/col/3l/l$22;-><init>(Lcom/amap/api/col/3l/l;ZZ)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    .line 4457
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aJ:Lcom/amap/api/col/3l/l$a;

    iput-boolean p1, v0, Lcom/amap/api/col/3l/l$a;->c:Z

    .line 4458
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aJ:Lcom/amap/api/col/3l/l$a;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    .line 4459
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aJ:Lcom/amap/api/col/3l/l$a;

    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    iput v0, p1, Lcom/amap/api/col/3l/l$a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4462
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setTrafficStyleWithTexture([BLcom/amap/api/maps/model/MyTrafficStyle;)V
    .locals 1

    .line 4775
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4781
    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ax:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    .line 4782
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4783
    new-instance v0, Lcom/amap/api/col/3l/l$29;

    invoke-direct {v0, p0, p1, p2}, Lcom/amap/api/col/3l/l$29;-><init>(Lcom/amap/api/col/3l/l;[BLcom/amap/api/maps/model/MyTrafficStyle;)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    .line 4794
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aT:Lcom/amap/api/col/3l/l$a;

    iput-object p1, v0, Lcom/amap/api/col/3l/l$a;->i:[B

    .line 4795
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aT:Lcom/amap/api/col/3l/l$a;

    iput-object p2, p1, Lcom/amap/api/col/3l/l$a;->j:Lcom/amap/api/maps/model/MyTrafficStyle;

    .line 4796
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aT:Lcom/amap/api/col/3l/l$a;

    const/4 p2, 0x1

    iput-boolean p2, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    .line 4797
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aT:Lcom/amap/api/col/3l/l$a;

    iget p2, p0, Lcom/amap/api/col/3l/l;->F:I

    iput p2, p1, Lcom/amap/api/col/3l/l$a;->f:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 4800
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setTrafficStyleWithTextureData([B)V
    .locals 1

    .line 4806
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4811
    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->ax:Z

    if-eqz v0, :cond_1

    if-eqz p1, :cond_1

    .line 4812
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    .line 4813
    new-instance v0, Lcom/amap/api/col/3l/l$30;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3l/l$30;-><init>(Lcom/amap/api/col/3l/l;[B)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void

    .line 4824
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->aS:Lcom/amap/api/col/3l/l$a;

    iput-object p1, v0, Lcom/amap/api/col/3l/l$a;->i:[B

    .line 4825
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aS:Lcom/amap/api/col/3l/l$a;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/amap/api/col/3l/l$a;->b:Z

    .line 4826
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aS:Lcom/amap/api/col/3l/l$a;

    iget v0, p0, Lcom/amap/api/col/3l/l;->F:I

    iput v0, p1, Lcom/amap/api/col/3l/l$a;->f:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 4829
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setVisibilityEx(I)V
    .locals 1

    .line 707
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->B:Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    if-eqz v0, :cond_0

    .line 709
    :try_start_0
    invoke-interface {v0, p1}, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 711
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    return-void
.end method

.method public final setWorldVectorMapStyle(Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 5099
    invoke-direct {p0, v0, v1}, Lcom/amap/api/col/3l/l;->a(ZZ)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 5103
    :cond_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->ba:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 5107
    :cond_1
    iput-object p1, p0, Lcom/amap/api/col/3l/l;->ba:Ljava/lang/String;

    .line 5108
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->aY:Lcom/autonavi/extra/b;

    if-eqz p1, :cond_2

    .line 5109
    invoke-virtual {p1}, Lcom/autonavi/extra/b;->i()V

    .line 5113
    :cond_2
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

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

    .line 1740
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 1741
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ei;->a(Ljava/lang/Integer;)V

    :cond_0
    return-void
.end method

.method public final setZoomScaleParam(F)V
    .locals 0

    .line 5632
    iput p1, p0, Lcom/amap/api/col/3l/l;->ar:F

    return-void
.end method

.method public final showCompassEnabled(Z)V
    .locals 1

    .line 1726
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 1727
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ei;->d(Ljava/lang/Boolean;)V

    :cond_0
    return-void
.end method

.method public final showHideBuildings(I)V
    .locals 1

    .line 7263
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-nez v0, :cond_0

    return-void

    .line 7266
    :cond_0
    new-instance v0, Lcom/amap/api/col/3l/l$39;

    invoke-direct {v0, p0, p1}, Lcom/amap/api/col/3l/l$39;-><init>(Lcom/amap/api/col/3l/l;I)V

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/l;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final showIndoorSwitchControlsEnabled(Z)V
    .locals 1

    .line 1711
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 1712
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ei;->a(Ljava/lang/Boolean;)V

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

    .line 1558
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->w:Lcom/amap/api/col/3l/av;

    if-eqz v0, :cond_1

    .line 1561
    :try_start_0
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/av;->a(Lcom/amap/api/maps/model/BaseOverlay;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1563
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

    .line 1542
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->w:Lcom/amap/api/col/3l/av;

    if-eqz v0, :cond_1

    .line 1545
    :try_start_0
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/av;->a(Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1547
    invoke-virtual {p1}, Landroid/os/RemoteException;->printStackTrace()V

    :cond_1
    return-void
.end method

.method public final showLogoEnabled(Z)V
    .locals 1

    .line 6648
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    .line 6649
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ei;->f(Ljava/lang/Boolean;)V

    :cond_0
    return-void
.end method

.method public final showMyLocationButtonEnabled(Z)V
    .locals 1

    .line 1718
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 1719
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ei;->c(Ljava/lang/Boolean;)V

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

    .line 1423
    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->E:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->L:Lcom/amap/api/maps/LocationSource;

    if-nez v0, :cond_1

    goto :goto_2

    .line 1430
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    if-nez v0, :cond_2

    .line 1431
    new-instance v0, Lcom/amap/api/col/3l/cl;

    iget-object v1, p0, Lcom/amap/api/col/3l/l;->e:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3l/cl;-><init>(Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    .line 1433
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

    .line 1434
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/cl;->a(Landroid/location/Location;)V

    .line 1437
    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->u:Lcom/amap/api/col/3l/q;

    const-class v1, Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/q;->a(I)Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1438
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_5

    .line 1439
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    .line 1440
    :goto_0
    :try_start_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 1441
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;

    invoke-interface {v2, p1}, Lcom/amap/api/maps/AMap$OnMyLocationChangeListener;->onMyLocationChange(Landroid/location/Location;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1443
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

    .line 1445
    :cond_5
    :goto_1
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    return-void

    .line 1424
    :cond_6
    :goto_2
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    if-eqz p1, :cond_7

    .line 1425
    iget-object p1, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/cl;->c()V

    :cond_7
    const/4 p1, 0x0

    .line 1427
    iput-object p1, p0, Lcom/amap/api/col/3l/l;->K:Lcom/amap/api/col/3l/cl;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    :catchall_1
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "showMyLocationOverlay"

    .line 1447
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1448
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final showScaleEnabled(Z)V
    .locals 1

    .line 1733
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 1734
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ei;->e(Ljava/lang/Boolean;)V

    :cond_0
    return-void
.end method

.method public final showZoomControlsEnabled(Z)V
    .locals 1

    .line 1704
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->G:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->C:Lcom/amap/api/col/3l/ei;

    if-eqz v0, :cond_0

    .line 1705
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/amap/api/col/3l/ei;->b(Ljava/lang/Boolean;)V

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

    .line 3855
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 3856
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    invoke-virtual {v0}, Lcom/autonavi/base/ae/gmap/GLMapEngine;->interruptAnimation()V

    .line 3858
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 3860
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final toMapLenWithWin(I)F
    .locals 2

    .line 1950
    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/amap/api/col/3l/l;->H:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/l;->f:Lcom/autonavi/base/ae/gmap/GLMapEngine;

    if-eqz v0, :cond_0

    .line 1951
    iget v1, p0, Lcom/amap/api/col/3l/l;->F:I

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

    .line 1213
    iget-boolean p1, p0, Lcom/amap/api/col/3l/l;->aw:Z

    if-nez p1, :cond_0

    return-void

    .line 1216
    :cond_0
    invoke-direct {p0}, Lcom/amap/api/col/3l/l;->c()F

    move-result p1

    float-to-int p1, p1

    int-to-float p1, p1

    .line 1217
    iget-object v0, p0, Lcom/amap/api/col/3l/l;->b:Lcom/autonavi/base/amap/mapcore/MapConfig;

    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/MapConfig;->getMinZoomLevel()F

    move-result v0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    .line 1220
    :try_start_0
    invoke-static {}, Lcom/amap/api/col/3l/al;->b()Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;

    move-result-object p1

    .line 1222
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/l;->animateCamera(Lcom/autonavi/amap/mapcore/AbstractCameraUpdateMessage;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImp"

    const-string v1, "onDoubleTap"

    .line 1224
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 1225
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 1228
    :goto_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/l;->resetRenderTime()V

    :cond_1
    return-void
.end method

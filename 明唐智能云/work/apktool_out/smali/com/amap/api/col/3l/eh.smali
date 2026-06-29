.class public final Lcom/amap/api/col/3l/eh;
.super Landroid/view/ViewGroup;
.source "MapOverlayViewGroup.java"

# interfaces
.implements Lcom/amap/api/col/3l/ei;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/eh$a;
    }
.end annotation


# instance fields
.field a:Lcom/amap/api/col/3l/ej;

.field b:Lcom/amap/api/col/3l/av;

.field private c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field private d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

.field private e:Landroid/content/Context;

.field private f:Lcom/amap/api/col/3l/el;

.field private g:Lcom/amap/api/col/3l/eg;

.field private h:Lcom/amap/api/col/3l/ee;

.field private i:Lcom/amap/api/col/3l/ek;

.field private j:Lcom/amap/api/col/3l/ed;

.field private k:Lcom/amap/api/col/3l/ef;

.field private l:Lcom/amap/api/col/3l/em;

.field private m:Landroid/view/View;

.field private n:Lcom/amap/api/maps/model/BasePointOverlay;

.field private o:Landroid/graphics/drawable/Drawable;

.field private p:Z

.field private q:Landroid/view/View;

.field private r:Z

.field private s:Z

.field private t:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;Lcom/amap/api/maps/interfaces/IGlOverlayLayer;)V
    .locals 2

    .line 77
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 62
    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->o:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x1

    .line 63
    iput-boolean v0, p0, Lcom/amap/api/col/3l/eh;->p:Z

    .line 69
    iput-boolean v0, p0, Lcom/amap/api/col/3l/eh;->s:Z

    .line 70
    iput-boolean v0, p0, Lcom/amap/api/col/3l/eh;->t:Z

    .line 79
    :try_start_0
    iput-object p3, p0, Lcom/amap/api/col/3l/eh;->d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 80
    iput-object p2, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 81
    iput-object p1, p0, Lcom/amap/api/col/3l/eh;->e:Landroid/content/Context;

    .line 82
    new-instance p2, Lcom/amap/api/col/3l/ej;

    invoke-direct {p2}, Lcom/amap/api/col/3l/ej;-><init>()V

    iput-object p2, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    .line 83
    new-instance p2, Lcom/amap/api/col/3l/ed;

    invoke-direct {p2, p1}, Lcom/amap/api/col/3l/ed;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/amap/api/col/3l/eh;->j:Lcom/amap/api/col/3l/ed;

    .line 84
    new-instance p2, Landroid/view/ViewGroup$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, p3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 87
    iget-object p3, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {p3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapView()Landroid/view/View;

    move-result-object p3

    const/4 v1, 0x0

    if-eqz p3, :cond_0

    .line 88
    iget-object p3, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {p3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p0, p3, v1, p2}, Lcom/amap/api/col/3l/eh;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 91
    :goto_0
    iget-object p3, p0, Lcom/amap/api/col/3l/eh;->j:Lcom/amap/api/col/3l/ed;

    invoke-virtual {p0, p3, v0, p2}, Lcom/amap/api/col/3l/eh;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 93
    iget-boolean p2, p0, Lcom/amap/api/col/3l/eh;->s:Z

    if-nez p2, :cond_1

    .line 94
    invoke-direct {p0, p1}, Lcom/amap/api/col/3l/eh;->a(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    .line 97
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 98
    invoke-static {p1}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method private a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 715
    instance-of v0, p1, Lcom/amap/api/maps/model/Marker;

    const/4 v1, 0x0

    const-string v2, "getInfoWindow or getInfoContents"

    const-string v3, "infowindow_bg.9.png"

    const-string v4, "showInfoWindow decodeDrawableFromAsset"

    const/4 v5, 0x0

    const-string v6, "MapOverlayViewGroup"

    if-eqz v0, :cond_5

    .line 720
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->o:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_0

    .line 721
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->e:Landroid/content/Context;

    invoke-static {v0, v3}, Lcom/amap/api/col/3l/dm;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->o:Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 725
    invoke-static {v0, v6, v4}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 727
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 733
    :cond_0
    :goto_0
    :try_start_1
    iget-boolean v0, p0, Lcom/amap/api/col/3l/eh;->r:Z

    if-eqz v0, :cond_2

    .line 734
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/av;->a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-nez v0, :cond_1

    .line 737
    :try_start_2
    iget-object v3, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    invoke-virtual {v3, p1}, Lcom/amap/api/col/3l/av;->b(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object v0

    .line 740
    :cond_1
    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->q:Landroid/view/View;

    .line 742
    iput-boolean v1, p0, Lcom/amap/api/col/3l/eh;->r:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    .line 744
    :cond_2
    :try_start_3
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->q:Landroid/view/View;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :goto_1
    if-nez v0, :cond_4

    .line 748
    :try_start_4
    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/av;->a()Z

    move-result v1

    if-nez v1, :cond_3

    return-object v5

    .line 751
    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    invoke-virtual {v1, p1}, Lcom/amap/api/col/3l/av;->a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object v5, p1

    goto :goto_2

    :catchall_1
    move-exception p1

    move-object v5, v0

    goto :goto_3

    :cond_4
    move-object v5, v0

    :goto_2
    if-eqz v5, :cond_c

    .line 754
    :try_start_5
    invoke-virtual {v5}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_c

    .line 755
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->o:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_8

    :catchall_2
    move-exception p1

    .line 759
    :goto_3
    invoke-static {p1, v6, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 761
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_8

    .line 766
    :cond_5
    :try_start_6
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->o:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_6

    .line 767
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->e:Landroid/content/Context;

    invoke-static {v0, v3}, Lcom/amap/api/col/3l/dm;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->o:Landroid/graphics/drawable/Drawable;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    .line 771
    invoke-static {v0, v6, v4}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 773
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 781
    :cond_6
    :goto_4
    :try_start_7
    iget-boolean v0, p0, Lcom/amap/api/col/3l/eh;->r:Z

    if-eqz v0, :cond_8

    .line 782
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/av;->a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    if-nez v0, :cond_7

    .line 785
    :try_start_8
    iget-object v3, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    invoke-virtual {v3, p1}, Lcom/amap/api/col/3l/av;->b(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object v0

    .line 788
    :cond_7
    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->q:Landroid/view/View;

    .line 790
    iput-boolean v1, p0, Lcom/amap/api/col/3l/eh;->r:Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_5

    .line 792
    :cond_8
    :try_start_9
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->q:Landroid/view/View;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :goto_5
    if-nez v0, :cond_a

    .line 796
    :try_start_a
    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    invoke-virtual {v1}, Lcom/amap/api/col/3l/av;->a()Z

    move-result v1

    if-nez v1, :cond_9

    return-object v5

    .line 799
    :cond_9
    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    invoke-virtual {v1, p1}, Lcom/amap/api/col/3l/av;->a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    move-object v5, p1

    goto :goto_6

    :catchall_4
    move-exception p1

    move-object v5, v0

    goto :goto_7

    :cond_a
    move-object v5, v0

    .line 802
    :goto_6
    :try_start_b
    invoke-virtual {v5}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_b

    .line 803
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->o:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :cond_b
    return-object v5

    :catchall_5
    move-exception p1

    .line 807
    :goto_7
    invoke-static {p1, v6, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 809
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_c
    :goto_8
    return-object v5
.end method

.method static synthetic a(Lcom/amap/api/col/3l/eh;)Lcom/amap/api/col/3l/ek;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/amap/api/col/3l/eh;->i:Lcom/amap/api/col/3l/ek;

    return-object p0
.end method

.method private a(Landroid/content/Context;)V
    .locals 3

    .line 103
    new-instance v0, Lcom/amap/api/col/3l/el;

    invoke-direct {v0, p1}, Lcom/amap/api/col/3l/el;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    .line 104
    iget-boolean v1, p0, Lcom/amap/api/col/3l/eh;->t:Z

    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/el;->c(Z)V

    .line 106
    new-instance v0, Lcom/amap/api/col/3l/ek;

    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-direct {v0, p1, v1}, Lcom/amap/api/col/3l/ek;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->i:Lcom/amap/api/col/3l/ek;

    .line 107
    new-instance v0, Lcom/amap/api/col/3l/ef;

    invoke-direct {v0, p1}, Lcom/amap/api/col/3l/ef;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->k:Lcom/amap/api/col/3l/ef;

    .line 108
    new-instance v0, Lcom/amap/api/col/3l/em;

    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-direct {v0, p1, v1}, Lcom/amap/api/col/3l/em;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->l:Lcom/amap/api/col/3l/em;

    .line 110
    new-instance v0, Lcom/amap/api/col/3l/eg;

    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-direct {v0, p1, v1}, Lcom/amap/api/col/3l/eg;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->g:Lcom/amap/api/col/3l/eg;

    .line 112
    new-instance v0, Lcom/amap/api/col/3l/ee;

    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-direct {v0, p1, v1}, Lcom/amap/api/col/3l/ee;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->h:Lcom/amap/api/col/3l/ee;

    .line 114
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 117
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3l/eh;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->i:Lcom/amap/api/col/3l/ek;

    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3l/eh;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p1, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 122
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->k:Lcom/amap/api/col/3l/ef;

    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3l/eh;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    new-instance p1, Lcom/amap/api/col/3l/eh$a;

    new-instance v0, Lcom/autonavi/base/amap/mapcore/FPoint;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/autonavi/base/amap/mapcore/FPoint;-><init>(FF)V

    const/16 v2, 0x53

    invoke-direct {p1, v0, v2}, Lcom/amap/api/col/3l/eh$a;-><init>(Lcom/autonavi/base/amap/mapcore/FPoint;I)V

    .line 127
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->l:Lcom/amap/api/col/3l/em;

    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3l/eh;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    new-instance p1, Lcom/amap/api/col/3l/eh$a;

    .line 131
    invoke-static {v1, v1}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain(FF)Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v0

    invoke-direct {p1, v0, v2}, Lcom/amap/api/col/3l/eh$a;-><init>(Lcom/autonavi/base/amap/mapcore/FPoint;I)V

    .line 134
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->g:Lcom/amap/api/col/3l/eg;

    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3l/eh;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    new-instance p1, Lcom/amap/api/col/3l/eh$a;

    .line 138
    invoke-static {v1, v1}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain(FF)Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v0

    const/16 v1, 0x33

    invoke-direct {p1, v0, v1}, Lcom/amap/api/col/3l/eh$a;-><init>(Lcom/autonavi/base/amap/mapcore/FPoint;I)V

    .line 140
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->h:Lcom/amap/api/col/3l/ee;

    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3l/eh;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->h:Lcom/amap/api/col/3l/ee;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/ee;->setVisibility(I)V

    .line 143
    new-instance p1, Lcom/amap/api/col/3l/eh$1;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3l/eh$1;-><init>(Lcom/amap/api/col/3l/eh;)V

    .line 193
    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v1, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setMapWidgetListener(Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;)V

    .line 197
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object p1

    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->isMyLocationButtonEnabled()Z

    move-result p1

    if-nez p1, :cond_0

    .line 198
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->g:Lcom/amap/api/col/3l/eg;

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/eg;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImpGLSurfaceView"

    const-string v1, "locationView gone"

    .line 201
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 203
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method private a(Landroid/view/View;IIII)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    .line 908
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    if-eqz v0, :cond_2

    if-ne p1, v0, :cond_1

    return-void

    .line 913
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V

    .line 914
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    invoke-virtual {p0, v0}, Lcom/amap/api/col/3l/eh;->removeView(Landroid/view/View;)V

    .line 917
    :cond_2
    iput-object p1, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    .line 919
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 920
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    .line 921
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setDrawingCacheQuality(I)V

    const/4 v0, -0x2

    if-eqz p1, :cond_3

    .line 929
    iget v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 930
    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    move v3, p1

    move v2, v0

    goto :goto_0

    :cond_3
    const/4 v2, -0x2

    const/4 v3, -0x2

    .line 932
    :goto_0
    new-instance p1, Lcom/amap/api/col/3l/eh$a;

    int-to-float v4, p2

    int-to-float v5, p3

    const/16 v8, 0x51

    move-object v1, p1

    move v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v8}, Lcom/amap/api/col/3l/eh$a;-><init>(IIFFIII)V

    .line 936
    iget-object p2, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    invoke-virtual {p0, p2, p1}, Lcom/amap/api/col/3l/eh;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private a(Landroid/view/View;IIIII)V
    .locals 2

    and-int/lit8 v0, p6, 0x7

    and-int/lit8 p6, p6, 0x70

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    sub-int/2addr p4, p2

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 1022
    div-int/lit8 v0, p2, 0x2

    sub-int/2addr p4, v0

    :cond_1
    :goto_0
    const/16 v0, 0x50

    if-ne p6, v0, :cond_2

    sub-int/2addr p5, p3

    goto :goto_2

    :cond_2
    const/16 v0, 0x11

    if-ne p6, v0, :cond_3

    .line 1028
    div-int/lit8 p6, p3, 0x2

    :goto_1
    sub-int/2addr p5, p6

    goto :goto_2

    :cond_3
    const/16 v0, 0x10

    if-ne p6, v0, :cond_4

    .line 1030
    div-int/lit8 p5, p5, 0x2

    div-int/lit8 p6, p3, 0x2

    goto :goto_1

    :cond_4
    :goto_2
    add-int p6, p4, p2

    add-int v0, p5, p3

    .line 1032
    invoke-virtual {p1, p4, p5, p6, v0}, Landroid/view/View;->layout(IIII)V

    .line 1034
    instance-of p1, p1, Lcom/autonavi/base/amap/api/mapcore/IGLSurfaceView;

    if-eqz p1, :cond_5

    .line 1035
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {p1, p2, p3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->changeSize(II)V

    :cond_5
    return-void
.end method

.method private a(Landroid/view/View;II[I)V
    .locals 4

    .line 984
    instance-of v0, p1, Landroid/widget/ListView;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    .line 985
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 987
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    aput v3, p4, v2

    .line 988
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    aput v0, p4, v1

    :cond_0
    if-lez p2, :cond_1

    if-gtz p3, :cond_2

    .line 992
    :cond_1
    invoke-virtual {p1, v2, v2}, Landroid/view/View;->measure(II)V

    :cond_2
    const/4 v0, -0x1

    const/4 v3, -0x2

    if-ne p2, v3, :cond_3

    .line 995
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    aput p2, p4, v2

    goto :goto_0

    :cond_3
    if-ne p2, v0, :cond_4

    .line 997
    invoke-virtual {p0}, Lcom/amap/api/col/3l/eh;->getMeasuredWidth()I

    move-result p2

    aput p2, p4, v2

    goto :goto_0

    .line 999
    :cond_4
    aput p2, p4, v2

    :goto_0
    if-ne p3, v3, :cond_5

    .line 1003
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    aput p1, p4, v1

    return-void

    :cond_5
    if-ne p3, v0, :cond_6

    .line 1005
    invoke-virtual {p0}, Lcom/amap/api/col/3l/eh;->getMeasuredHeight()I

    move-result p1

    aput p1, p4, v1

    return-void

    .line 1007
    :cond_6
    aput p3, p4, v1

    return-void
.end method

.method private a(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .locals 9

    const/4 v2, 0x2

    new-array v2, v2, [I

    .line 595
    iget v3, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget v0, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/amap/api/col/3l/eh;->a(Landroid/view/View;II[I)V

    .line 596
    instance-of v0, p1, Lcom/amap/api/col/3l/ef;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_0

    .line 597
    aget v3, v2, v3

    aget v5, v2, v4

    const/16 v6, 0x14

    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 598
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getWaterMarkerPositon()Landroid/graphics/Point;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Point;->y:I

    add-int/lit8 v0, v0, -0x50

    aget v2, v2, v4

    sub-int v7, v0, v2

    const/16 v8, 0x33

    move-object v0, p0

    move-object v1, p1

    move v2, v3

    move v3, v5

    move v4, v6

    move v5, v7

    move v6, v8

    .line 597
    invoke-direct/range {v0 .. v6}, Lcom/amap/api/col/3l/eh;->a(Landroid/view/View;IIIII)V

    return-void

    .line 601
    :cond_0
    aget v3, v2, v3

    aget v4, v2, v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x33

    move-object v0, p0

    move-object v1, p1

    move v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move v6, v7

    invoke-direct/range {v0 .. v6}, Lcom/amap/api/col/3l/eh;->a(Landroid/view/View;IIIII)V

    return-void
.end method

.method private a(Landroid/view/View;Lcom/amap/api/col/3l/eh$a;)V
    .locals 12

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 607
    iget v1, p2, Lcom/amap/api/col/3l/eh$a;->width:I

    iget v2, p2, Lcom/amap/api/col/3l/eh$a;->height:I

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/amap/api/col/3l/eh;->a(Landroid/view/View;II[I)V

    .line 608
    instance-of v1, p1, Lcom/amap/api/col/3l/em;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    .line 609
    aget v6, v0, v3

    aget v7, v0, v2

    invoke-virtual {p0}, Lcom/amap/api/col/3l/eh;->getWidth()I

    move-result v1

    aget v0, v0, v3

    sub-int v8, v1, v0

    .line 610
    invoke-virtual {p0}, Lcom/amap/api/col/3l/eh;->getHeight()I

    move-result v9

    iget v10, p2, Lcom/amap/api/col/3l/eh$a;->e:I

    move-object v4, p0

    move-object v5, p1

    .line 609
    invoke-direct/range {v4 .. v10}, Lcom/amap/api/col/3l/eh;->a(Landroid/view/View;IIIII)V

    return-void

    .line 613
    :cond_0
    instance-of v1, p1, Lcom/amap/api/col/3l/eg;

    if-eqz v1, :cond_1

    .line 614
    aget v6, v0, v3

    aget v7, v0, v2

    invoke-virtual {p0}, Lcom/amap/api/col/3l/eh;->getWidth()I

    move-result v1

    aget v3, v0, v3

    sub-int v8, v1, v3

    aget v9, v0, v2

    iget v10, p2, Lcom/amap/api/col/3l/eh$a;->e:I

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v4 .. v10}, Lcom/amap/api/col/3l/eh;->a(Landroid/view/View;IIIII)V

    return-void

    .line 618
    :cond_1
    instance-of v1, p1, Lcom/amap/api/col/3l/ee;

    if-eqz v1, :cond_2

    .line 619
    aget v6, v0, v3

    aget v7, v0, v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    iget v10, p2, Lcom/amap/api/col/3l/eh$a;->e:I

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v4 .. v10}, Lcom/amap/api/col/3l/eh;->a(Landroid/view/View;IIIII)V

    return-void

    .line 620
    :cond_2
    iget-object v1, p2, Lcom/amap/api/col/3l/eh$a;->a:Lcom/autonavi/base/amap/mapcore/FPoint;

    if-eqz v1, :cond_4

    .line 621
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v1

    .line 622
    iget-object v4, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v4}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v4

    .line 623
    iget-object v5, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v5}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapProjection()Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object v5

    if-eqz v4, :cond_3

    if-eqz v5, :cond_3

    .line 625
    iget-object v4, p2, Lcom/amap/api/col/3l/eh$a;->a:Lcom/autonavi/base/amap/mapcore/FPoint;

    iget v4, v4, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    float-to-int v4, v4

    iput v4, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 626
    iget-object v4, p2, Lcom/amap/api/col/3l/eh$a;->a:Lcom/autonavi/base/amap/mapcore/FPoint;

    iget v4, v4, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    float-to-int v4, v4

    iput v4, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 629
    :cond_3
    iget v4, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget v5, p2, Lcom/amap/api/col/3l/eh$a;->c:I

    add-int/2addr v4, v5

    iput v4, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 630
    iget v4, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    iget v5, p2, Lcom/amap/api/col/3l/eh$a;->d:I

    add-int/2addr v4, v5

    iput v4, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 632
    aget v7, v0, v3

    aget v8, v0, v2

    iget v9, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget v10, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    iget v11, p2, Lcom/amap/api/col/3l/eh$a;->e:I

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v5 .. v11}, Lcom/amap/api/col/3l/eh;->a(Landroid/view/View;IIIII)V

    .line 634
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    :cond_4
    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3l/eh;)Lcom/amap/api/col/3l/ee;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/amap/api/col/3l/eh;->h:Lcom/amap/api/col/3l/ee;

    return-object p0
.end method

.method static synthetic c(Lcom/amap/api/col/3l/eh;)Lcom/amap/api/col/3l/em;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/amap/api/col/3l/eh;->l:Lcom/amap/api/col/3l/em;

    return-object p0
.end method

.method static synthetic d(Lcom/amap/api/col/3l/eh;)Landroid/view/View;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    return-object p0
.end method

.method static synthetic e(Lcom/amap/api/col/3l/eh;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/amap/api/col/3l/eh;->o:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic f(Lcom/amap/api/col/3l/eh;)Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    return-object v0
.end method

.method private k()V
    .locals 2

    .line 335
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->i:Lcom/amap/api/col/3l/ek;

    if-nez v0, :cond_0

    .line 336
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 340
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ek;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 341
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->i:Lcom/amap/api/col/3l/ek;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/ek;->postInvalidate()V

    :cond_1
    return-void
.end method

.method private l()V
    .locals 1

    .line 479
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->l:Lcom/amap/api/col/3l/em;

    if-eqz v0, :cond_0

    .line 480
    invoke-virtual {v0}, Lcom/amap/api/col/3l/em;->a()V

    .line 482
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->i:Lcom/amap/api/col/3l/ek;

    if-eqz v0, :cond_1

    .line 483
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ek;->a()V

    .line 485
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    if-eqz v0, :cond_2

    .line 486
    invoke-virtual {v0}, Lcom/amap/api/col/3l/el;->a()V

    .line 489
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->g:Lcom/amap/api/col/3l/eg;

    if-eqz v0, :cond_3

    .line 490
    invoke-virtual {v0}, Lcom/amap/api/col/3l/eg;->a()V

    .line 493
    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->h:Lcom/amap/api/col/3l/ee;

    if-eqz v0, :cond_4

    .line 494
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ee;->a()V

    .line 497
    :cond_4
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->k:Lcom/amap/api/col/3l/ef;

    if-eqz v0, :cond_5

    .line 498
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ef;->a()V

    :cond_5
    return-void
.end method


# virtual methods
.method public final a(I)F
    .locals 1

    .line 368
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    if-eqz v0, :cond_0

    .line 369
    invoke-direct {p0}, Lcom/amap/api/col/3l/eh;->k()V

    .line 370
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/el;->d(I)F

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final a()Landroid/graphics/Point;
    .locals 1

    .line 394
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 397
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/col/3l/el;->b()Landroid/graphics/Point;

    move-result-object v0

    return-object v0
.end method

.method public final a(Landroid/graphics/Canvas;)V
    .locals 4

    .line 1062
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 1063
    invoke-virtual {v0, v1}, Landroid/view/View;->getDrawingCache(Z)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1065
    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    .line 1066
    iget-object v2, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v2

    int-to-float v1, v1

    int-to-float v2, v2

    .line 1067
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method public final a(Lcom/amap/api/col/3l/ef$a;)V
    .locals 3

    .line 1076
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->k:Lcom/amap/api/col/3l/ef;

    if-nez v0, :cond_0

    .line 1077
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 1079
    :cond_0
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/ef;->a(Lcom/amap/api/col/3l/ef$a;)V

    return-void
.end method

.method public final a(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 6

    .line 459
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 460
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    invoke-virtual {v0, p0, v2}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 463
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object v0

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->isLogoEnable()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 466
    :cond_1
    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->isLoadWorldGridMap()Z

    move-result v0

    if-eqz v0, :cond_2

    iget v0, p1, Lcom/amap/api/maps/model/CameraPosition;->zoom:F

    const/high16 v2, 0x40c00000    # 6.0f

    cmpl-float v0, v0, v2

    if-ltz v0, :cond_2

    iget-object v0, p1, Lcom/amap/api/maps/model/CameraPosition;->target:Lcom/amap/api/maps/model/LatLng;

    iget-wide v2, v0, Lcom/amap/api/maps/model/LatLng;->latitude:D

    iget-object p1, p1, Lcom/amap/api/maps/model/CameraPosition;->target:Lcom/amap/api/maps/model/LatLng;

    iget-wide v4, p1, Lcom/amap/api/maps/model/LatLng;->longitude:D

    .line 467
    invoke-static {v2, v3, v4, v5}, Lcom/amap/api/col/3l/dq;->a(DD)Z

    move-result p1

    if-nez p1, :cond_2

    .line 469
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/el;->setVisibility(I)V

    return-void

    .line 472
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMaskLayerType()I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_3

    .line 473
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3l/el;->setVisibility(I)V

    :cond_3
    return-void
.end method

.method public final a(Ljava/lang/Boolean;)V
    .locals 3

    .line 209
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->k:Lcom/amap/api/col/3l/ef;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 210
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_2

    .line 214
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    .line 218
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->canShowIndoorSwitch()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 219
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->k:Lcom/amap/api/col/3l/ef;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3l/ef;->a(Z)V

    :cond_2
    return-void
.end method

.method public final a(Ljava/lang/Float;)V
    .locals 3

    .line 300
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->l:Lcom/amap/api/col/3l/em;

    if-nez v0, :cond_0

    .line 301
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 305
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/em;->a(F)V

    :cond_1
    return-void
.end method

.method public final a(Ljava/lang/Integer;)V
    .locals 3

    .line 310
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->l:Lcom/amap/api/col/3l/em;

    if-nez v0, :cond_0

    .line 311
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 315
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/em;->a(I)V

    :cond_1
    return-void
.end method

.method public final a(Ljava/lang/Integer;Ljava/lang/Float;)V
    .locals 3

    .line 376
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    if-nez v0, :cond_0

    .line 377
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 381
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-virtual {v0, p1, p2}, Lcom/amap/api/col/3l/el;->a(IF)V

    .line 382
    invoke-direct {p0}, Lcom/amap/api/col/3l/eh;->k()V

    :cond_1
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)V
    .locals 4

    .line 281
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    const/4 v1, 0x2

    if-nez v0, :cond_0

    .line 282
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p2, v2, p1

    aput-object p3, v2, v1

    invoke-virtual {v0, p0, v2}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 286
    :cond_0
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_1

    .line 288
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/el;->b(Z)V

    return-void

    .line 290
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 293
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {v0, p1, p3}, Lcom/amap/api/col/3l/el;->a(Ljava/lang/String;I)V

    .line 294
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3l/el;->d(Z)V

    return-void
.end method

.method public final a(Z)V
    .locals 1

    .line 504
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    if-eqz v0, :cond_0

    .line 505
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/el;->c(Z)V

    .line 507
    :cond_0
    iput-boolean p1, p0, Lcom/amap/api/col/3l/eh;->t:Z

    return-void
.end method

.method public final b(Ljava/lang/Boolean;)V
    .locals 3

    .line 226
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->l:Lcom/amap/api/col/3l/em;

    if-nez v0, :cond_0

    .line 227
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 230
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/em;->a(Z)V

    return-void
.end method

.method public final b(Ljava/lang/Integer;)V
    .locals 3

    .line 320
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    if-nez v0, :cond_0

    .line 321
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 325
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/el;->a(I)V

    .line 326
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/el;->postInvalidate()V

    .line 327
    invoke-direct {p0}, Lcom/amap/api/col/3l/eh;->k()V

    :cond_1
    return-void
.end method

.method public final b()Z
    .locals 1

    .line 413
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    if-eqz v0, :cond_0

    .line 414
    invoke-virtual {v0}, Lcom/amap/api/col/3l/el;->d()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final c()V
    .locals 2

    .line 421
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    if-nez v0, :cond_0

    .line 422
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 426
    invoke-virtual {v0}, Lcom/amap/api/col/3l/el;->c()V

    :cond_1
    return-void
.end method

.method public final c(Ljava/lang/Boolean;)V
    .locals 3

    .line 235
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->g:Lcom/amap/api/col/3l/eg;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 236
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    invoke-virtual {v0, p0, v2}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 239
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 240
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->g:Lcom/amap/api/col/3l/eg;

    invoke-virtual {p1, v1}, Lcom/amap/api/col/3l/eg;->setVisibility(I)V

    return-void

    .line 242
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->g:Lcom/amap/api/col/3l/eg;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/amap/api/col/3l/eg;->setVisibility(I)V

    return-void
.end method

.method public final c(Ljava/lang/Integer;)V
    .locals 3

    .line 346
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    if-nez v0, :cond_0

    .line 347
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 351
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/el;->b(I)V

    .line 352
    invoke-direct {p0}, Lcom/amap/api/col/3l/eh;->k()V

    :cond_1
    return-void
.end method

.method public final d()Lcom/amap/api/col/3l/ed;
    .locals 1

    .line 435
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->j:Lcom/amap/api/col/3l/ed;

    return-object v0
.end method

.method public final d(Ljava/lang/Boolean;)V
    .locals 3

    .line 249
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->h:Lcom/amap/api/col/3l/ee;

    if-nez v0, :cond_0

    .line 250
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 253
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/ee;->a(Z)V

    return-void
.end method

.method public final d(Ljava/lang/Integer;)V
    .locals 3

    .line 357
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    if-nez v0, :cond_0

    .line 358
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 362
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/el;->c(I)V

    .line 363
    invoke-direct {p0}, Lcom/amap/api/col/3l/eh;->k()V

    :cond_1
    return-void
.end method

.method public final e()Lcom/amap/api/col/3l/ef;
    .locals 1

    .line 439
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->k:Lcom/amap/api/col/3l/ef;

    return-object v0
.end method

.method public final e(Ljava/lang/Boolean;)V
    .locals 3

    .line 257
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->i:Lcom/amap/api/col/3l/ek;

    if-nez v0, :cond_0

    .line 258
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 261
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/ek;->a(Z)V

    return-void
.end method

.method public final f()Lcom/amap/api/col/3l/el;
    .locals 1

    .line 455
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    return-object v0
.end method

.method public final f(Ljava/lang/Boolean;)V
    .locals 3

    .line 265
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 266
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    invoke-virtual {v0, p0, v2}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 270
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3l/el;->setVisibility(I)V

    return-void
.end method

.method public final g()V
    .locals 1

    .line 1040
    invoke-virtual {p0}, Lcom/amap/api/col/3l/eh;->hideInfoWindow()V

    .line 1041
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->o:Landroid/graphics/drawable/Drawable;

    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/drawable/Drawable;)V

    .line 1042
    invoke-direct {p0}, Lcom/amap/api/col/3l/eh;->l()V

    .line 1043
    invoke-virtual {p0}, Lcom/amap/api/col/3l/eh;->removeAllViews()V

    const/4 v0, 0x0

    .line 1045
    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->q:Landroid/view/View;

    return-void
.end method

.method public final g(Ljava/lang/Boolean;)V
    .locals 3

    .line 401
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 402
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    invoke-virtual {v0, p0, v2}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 406
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 407
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    invoke-virtual {p1, v2}, Lcom/amap/api/col/3l/el;->a(Z)V

    return-void

    .line 408
    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    if-eqz p1, :cond_2

    .line 409
    invoke-virtual {p1, v1}, Lcom/amap/api/col/3l/el;->a(Z)V

    :cond_2
    return-void
.end method

.method public final h()V
    .locals 2

    .line 1084
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->h:Lcom/amap/api/col/3l/ee;

    if-nez v0, :cond_0

    .line 1085
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 1087
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ee;->b()V

    return-void
.end method

.method public final h(Ljava/lang/Boolean;)V
    .locals 3

    .line 1093
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->g:Lcom/amap/api/col/3l/eg;

    if-nez v0, :cond_0

    .line 1094
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 1096
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/eg;->a(Z)V

    return-void
.end method

.method public final hideInfoWindow()V
    .locals 6

    .line 948
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 949
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3l/eh$2;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3l/eh$2;-><init>(Lcom/amap/api/col/3l/eh;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 965
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v0, :cond_0

    .line 967
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v1}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "setInfoWindowShown"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    aput-object v5, v3, v4

    invoke-interface {v0, v1, v2, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const/4 v0, 0x0

    .line 969
    iput-object v0, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    .line 972
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final i()V
    .locals 1

    .line 1119
    iget-boolean v0, p0, Lcom/amap/api/col/3l/eh;->s:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->e:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 1120
    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/eh;->a(Landroid/content/Context;)V

    .line 1121
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    if-eqz v0, :cond_0

    .line 1122
    invoke-virtual {v0}, Lcom/amap/api/col/3l/ej;->a()V

    :cond_0
    return-void
.end method

.method public final i(Ljava/lang/Boolean;)V
    .locals 3

    .line 1102
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->k:Lcom/amap/api/col/3l/ef;

    if-nez v0, :cond_0

    .line 1103
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->a:Lcom/amap/api/col/3l/ej;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3l/ej;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 1105
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3l/ef;->a(Z)V

    return-void
.end method

.method public final isInfoWindowShown()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final j()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public final onInfoWindowTap(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1050
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1053
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    iget-object v3, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    iget-object v4, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    .line 1054
    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v4

    iget-object v5, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getBottom()I

    move-result v5

    invoke-direct {v0, v2, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1055
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    invoke-static {v0, v2, p1}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/Rect;II)Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v1
.end method

.method public final onLayout(ZIIII)V
    .locals 0

    .line 568
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/eh;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_2

    .line 570
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3l/eh;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 574
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    instance-of p4, p4, Lcom/amap/api/col/3l/eh$a;

    if-eqz p4, :cond_0

    .line 576
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    check-cast p4, Lcom/amap/api/col/3l/eh$a;

    .line 577
    invoke-direct {p0, p3, p4}, Lcom/amap/api/col/3l/eh;->a(Landroid/view/View;Lcom/amap/api/col/3l/eh$a;)V

    goto :goto_1

    .line 580
    :cond_0
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    invoke-direct {p0, p3, p4}, Lcom/amap/api/col/3l/eh;->a(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 584
    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    if-eqz p1, :cond_3

    .line 585
    iget-object p1, p0, Lcom/amap/api/col/3l/eh;->f:Lcom/amap/api/col/3l/el;

    invoke-virtual {p1}, Lcom/amap/api/col/3l/el;->c()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    return-void

    :catchall_0
    move-exception p1

    .line 588
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final redrawInfoWindow()V
    .locals 10

    .line 827
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    const/16 v1, 0x8

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget-object v2, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v2}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->checkInBounds(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 829
    iget-boolean v0, p0, Lcom/amap/api/col/3l/eh;->p:Z

    if-nez v0, :cond_0

    return-void

    .line 833
    :cond_0
    invoke-static {}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain()Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v0

    .line 834
    iget-object v2, p0, Lcom/amap/api/col/3l/eh;->d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget-object v3, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v3}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getMarkerInfoWindowOffset(Ljava/lang/String;Lcom/autonavi/base/amap/mapcore/FPoint;)V

    .line 836
    iget v2, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    float-to-int v2, v2

    .line 837
    iget v3, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    const/high16 v4, 0x40000000    # 2.0f

    add-float/2addr v3, v4

    float-to-int v9, v3

    .line 838
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/FPoint;->recycle()V

    .line 854
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-direct {p0, v0}, Lcom/amap/api/col/3l/eh;->a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_2

    .line 857
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 858
    invoke-virtual {p0}, Lcom/amap/api/col/3l/eh;->hideInfoWindow()V

    :cond_1
    return-void

    .line 862
    :cond_2
    invoke-static {}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain()Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v0

    .line 863
    iget-object v3, p0, Lcom/amap/api/col/3l/eh;->d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget-object v5, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v5}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getOverlayScreenPos(Ljava/lang/String;Lcom/autonavi/base/amap/mapcore/FPoint;)V

    .line 864
    iget v3, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    float-to-int v5, v3

    iget v3, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    float-to-int v6, v3

    move-object v3, p0

    move v7, v2

    move v8, v9

    invoke-direct/range {v3 .. v8}, Lcom/amap/api/col/3l/eh;->a(Landroid/view/View;IIII)V

    .line 865
    iget-object v3, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    if-eqz v3, :cond_5

    .line 866
    iget-object v3, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/amap/api/col/3l/eh$a;

    if-eqz v3, :cond_3

    .line 868
    iget v4, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    iget v5, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    invoke-static {v4, v5}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain(FF)Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v4

    iput-object v4, v3, Lcom/amap/api/col/3l/eh$a;->a:Lcom/autonavi/base/amap/mapcore/FPoint;

    .line 869
    iput v2, v3, Lcom/amap/api/col/3l/eh$a;->c:I

    .line 870
    iput v9, v3, Lcom/amap/api/col/3l/eh$a;->d:I

    :cond_3
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    .line 872
    invoke-virtual/range {v2 .. v7}, Lcom/amap/api/col/3l/eh;->onLayout(ZIIII)V

    .line 874
    iget-object v2, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    invoke-virtual {v2}, Lcom/amap/api/col/3l/av;->a()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 876
    iget-object v2, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    iget-object v3, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v3}, Lcom/amap/api/maps/model/BasePointOverlay;->getTitle()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v4}, Lcom/amap/api/maps/model/BasePointOverlay;->getSnippet()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/amap/api/col/3l/av;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 879
    :cond_4
    iget-object v2, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-ne v2, v1, :cond_5

    .line 880
    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 883
    :cond_5
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/FPoint;->recycle()V

    return-void

    .line 886
    :cond_6
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_7

    .line 887
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->m:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_7
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "MapOverlayViewGroup"

    const-string v2, "redrawInfoWindow"

    .line 891
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 892
    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setInfoWindowAdapterManager(Lcom/amap/api/col/3l/av;)V
    .locals 0

    .line 390
    iput-object p1, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    return-void
.end method

.method public final showInfoWindow(Lcom/amap/api/maps/model/BasePointOverlay;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    .line 645
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/av;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 646
    invoke-virtual {p1}, Lcom/amap/api/maps/model/BasePointOverlay;->getTitle()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BasePointOverlay;->getSnippet()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 651
    :cond_1
    invoke-virtual {p1}, Lcom/amap/api/maps/model/BasePointOverlay;->isInfoWindowEnable()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 656
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 657
    invoke-virtual {p0}, Lcom/amap/api/col/3l/eh;->hideInfoWindow()V

    .line 663
    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    if-eqz v0, :cond_4

    .line 664
    iput-object p1, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    const/4 v0, 0x1

    .line 665
    iput-boolean v0, p0, Lcom/amap/api/col/3l/eh;->r:Z

    .line 668
    iget-object v1, p0, Lcom/amap/api/col/3l/eh;->d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object p1

    const-string v2, "setInfoWindowShown"

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v4, v0, v3

    invoke-interface {v1, p1, v2, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-void
.end method

.method public final showInfoWindow(Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 682
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    invoke-virtual {v0}, Lcom/amap/api/col/3l/av;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 683
    invoke-virtual {p1}, Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;->getTitle()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;->getSnippet()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 688
    :cond_1
    invoke-virtual {p1}, Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;->isInfoWindowEnable()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 693
    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v0}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 694
    invoke-virtual {p0}, Lcom/amap/api/col/3l/eh;->hideInfoWindow()V

    .line 700
    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3l/eh;->b:Lcom/amap/api/col/3l/av;

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    .line 702
    invoke-virtual {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;->setInfoWindowShown(Z)V

    .line 704
    iput-boolean v0, p0, Lcom/amap/api/col/3l/eh;->r:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-void
.end method

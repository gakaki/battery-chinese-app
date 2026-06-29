.class public final Lcom/amap/api/col/3sl/ei;
.super Landroid/view/ViewGroup;
.source "MapOverlayViewGroup.java"

# interfaces
.implements Lcom/amap/api/col/3sl/ej;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/ei$a;
    }
.end annotation


# instance fields
.field a:Lcom/amap/api/col/3sl/ek;

.field b:Lcom/amap/api/col/3sl/aw;

.field private c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field private d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

.field private e:Landroid/content/Context;

.field private f:Lcom/amap/api/col/3sl/em;

.field private g:Lcom/amap/api/col/3sl/eh;

.field private h:Lcom/amap/api/col/3sl/ef;

.field private i:Lcom/amap/api/col/3sl/el;

.field private j:Lcom/amap/api/col/3sl/ee;

.field private k:Lcom/amap/api/col/3sl/eg;

.field private l:Lcom/amap/api/col/3sl/en;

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

    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->o:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ei;->p:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ei;->s:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ei;->t:Z

    :try_start_0
    iput-object p3, p0, Lcom/amap/api/col/3sl/ei;->d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iput-object p2, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    iput-object p1, p0, Lcom/amap/api/col/3sl/ei;->e:Landroid/content/Context;

    .line 82
    new-instance p2, Lcom/amap/api/col/3sl/ek;

    invoke-direct {p2}, Lcom/amap/api/col/3sl/ek;-><init>()V

    iput-object p2, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    .line 83
    new-instance p2, Lcom/amap/api/col/3sl/ee;

    invoke-direct {p2, p1}, Lcom/amap/api/col/3sl/ee;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/amap/api/col/3sl/ei;->j:Lcom/amap/api/col/3sl/ee;

    .line 84
    new-instance p2, Landroid/view/ViewGroup$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, p3}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    iget-object p3, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 87
    invoke-interface {p3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapView()Landroid/view/View;

    move-result-object p3

    const/4 v1, 0x0

    if-eqz p3, :cond_0

    iget-object p3, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 88
    invoke-interface {p3}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getGLMapView()Landroid/view/View;

    move-result-object p3

    invoke-virtual {p0, p3, v1, p2}, Lcom/amap/api/col/3sl/ei;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object p3, p0, Lcom/amap/api/col/3sl/ei;->j:Lcom/amap/api/col/3sl/ee;

    .line 91
    invoke-virtual {p0, p3, v0, p2}, Lcom/amap/api/col/3sl/ei;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    iget-boolean p2, p0, Lcom/amap/api/col/3sl/ei;->s:Z

    if-nez p2, :cond_1

    .line 94
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/ei;->a(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception p1

    .line 97
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 98
    invoke-static {p1}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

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

    const-string v5, "MapOverlayViewGroup"

    const/4 v6, 0x0

    if-eqz v0, :cond_5

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->o:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->e:Landroid/content/Context;

    .line 721
    invoke-static {v0, v3}, Lcom/amap/api/col/3sl/dn;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->o:Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 725
    invoke-static {v0, v5, v4}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 727
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_0
    :goto_0
    :try_start_1
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ei;->r:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    .line 734
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-nez v0, :cond_1

    :try_start_2
    iget-object v3, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    .line 737
    invoke-virtual {v3, p1}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object v0

    :cond_1
    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->q:Landroid/view/View;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/ei;->r:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :cond_2
    :try_start_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->q:Landroid/view/View;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :goto_1
    if-nez v0, :cond_4

    :try_start_4
    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    .line 748
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/aw;->a()Z

    move-result v1

    if-nez v1, :cond_3

    return-object v6

    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    .line 751
    invoke-virtual {v1, p1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object v6, p1

    goto :goto_2

    :catchall_1
    move-exception p1

    move-object v6, v0

    goto :goto_3

    :cond_4
    move-object v6, v0

    :goto_2
    if-eqz v6, :cond_c

    .line 754
    :try_start_5
    invoke-virtual {v6}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_c

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->o:Landroid/graphics/drawable/Drawable;

    .line 755
    invoke-virtual {v6, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_8

    :catchall_2
    move-exception p1

    .line 759
    :goto_3
    invoke-static {p1, v5, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 761
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_8

    :cond_5
    :try_start_6
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->o:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->e:Landroid/content/Context;

    .line 767
    invoke-static {v0, v3}, Lcom/amap/api/col/3sl/dn;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->o:Landroid/graphics/drawable/Drawable;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    .line 771
    invoke-static {v0, v5, v4}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 773
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_6
    :goto_4
    :try_start_7
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ei;->r:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    .line 782
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    if-nez v0, :cond_7

    :try_start_8
    iget-object v3, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    .line 785
    invoke-virtual {v3, p1}, Lcom/amap/api/col/3sl/aw;->b(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object v0

    :cond_7
    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->q:Landroid/view/View;

    iput-boolean v1, p0, Lcom/amap/api/col/3sl/ei;->r:Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    goto :goto_5

    :cond_8
    :try_start_9
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->q:Landroid/view/View;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    :goto_5
    if-nez v0, :cond_a

    :try_start_a
    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    .line 796
    invoke-virtual {v1}, Lcom/amap/api/col/3sl/aw;->a()Z

    move-result v1

    if-nez v1, :cond_9

    return-object v6

    :cond_9
    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    .line 799
    invoke-virtual {v1, p1}, Lcom/amap/api/col/3sl/aw;->a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    move-object v6, p1

    goto :goto_6

    :catchall_4
    move-exception p1

    move-object v6, v0

    goto :goto_7

    :cond_a
    move-object v6, v0

    .line 802
    :goto_6
    :try_start_b
    invoke-virtual {v6}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    if-nez p1, :cond_b

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->o:Landroid/graphics/drawable/Drawable;

    .line 803
    invoke-virtual {v6, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    :cond_b
    return-object v6

    :catchall_5
    move-exception p1

    .line 807
    :goto_7
    invoke-static {p1, v5, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 809
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_c
    :goto_8
    return-object v6
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/ei;)Lcom/amap/api/col/3sl/el;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/amap/api/col/3sl/ei;->i:Lcom/amap/api/col/3sl/el;

    return-object p0
.end method

.method private a(Landroid/content/Context;)V
    .locals 3

    .line 103
    new-instance v0, Lcom/amap/api/col/3sl/em;

    invoke-direct {v0, p1}, Lcom/amap/api/col/3sl/em;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    iget-boolean v1, p0, Lcom/amap/api/col/3sl/ei;->t:Z

    .line 104
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/em;->c(Z)V

    .line 106
    new-instance v0, Lcom/amap/api/col/3sl/el;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-direct {v0, p1, v1}, Lcom/amap/api/col/3sl/el;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->i:Lcom/amap/api/col/3sl/el;

    .line 107
    new-instance v0, Lcom/amap/api/col/3sl/eg;

    invoke-direct {v0, p1}, Lcom/amap/api/col/3sl/eg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->k:Lcom/amap/api/col/3sl/eg;

    .line 108
    new-instance v0, Lcom/amap/api/col/3sl/en;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-direct {v0, p1, v1}, Lcom/amap/api/col/3sl/en;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->l:Lcom/amap/api/col/3sl/en;

    .line 110
    new-instance v0, Lcom/amap/api/col/3sl/eh;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-direct {v0, p1, v1}, Lcom/amap/api/col/3sl/eh;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->g:Lcom/amap/api/col/3sl/eh;

    .line 112
    new-instance v0, Lcom/amap/api/col/3sl/ef;

    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    invoke-direct {v0, p1, v1}, Lcom/amap/api/col/3sl/ef;-><init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->h:Lcom/amap/api/col/3sl/ef;

    .line 114
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    .line 117
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/ei;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->i:Lcom/amap/api/col/3sl/el;

    .line 118
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/ei;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance p1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p1, v0, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->k:Lcom/amap/api/col/3sl/eg;

    .line 122
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/ei;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 124
    new-instance p1, Lcom/amap/api/col/3sl/ei$a;

    new-instance v0, Lcom/autonavi/base/amap/mapcore/FPoint;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Lcom/autonavi/base/amap/mapcore/FPoint;-><init>(FF)V

    const/16 v2, 0x53

    invoke-direct {p1, v0, v2}, Lcom/amap/api/col/3sl/ei$a;-><init>(Lcom/autonavi/base/amap/mapcore/FPoint;I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->l:Lcom/amap/api/col/3sl/en;

    .line 127
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/ei;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    new-instance p1, Lcom/amap/api/col/3sl/ei$a;

    .line 131
    invoke-static {v1, v1}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain(FF)Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v0

    invoke-direct {p1, v0, v2}, Lcom/amap/api/col/3sl/ei$a;-><init>(Lcom/autonavi/base/amap/mapcore/FPoint;I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->g:Lcom/amap/api/col/3sl/eh;

    .line 134
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/ei;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    new-instance p1, Lcom/amap/api/col/3sl/ei$a;

    .line 138
    invoke-static {v1, v1}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain(FF)Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v0

    const/16 v1, 0x33

    invoke-direct {p1, v0, v1}, Lcom/amap/api/col/3sl/ei$a;-><init>(Lcom/autonavi/base/amap/mapcore/FPoint;I)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->h:Lcom/amap/api/col/3sl/ef;

    .line 140
    invoke-virtual {p0, v0, p1}, Lcom/amap/api/col/3sl/ei;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->h:Lcom/amap/api/col/3sl/ef;

    const/16 v0, 0x8

    .line 141
    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/ef;->setVisibility(I)V

    .line 143
    new-instance p1, Lcom/amap/api/col/3sl/ei$1;

    invoke-direct {p1, p0}, Lcom/amap/api/col/3sl/ei$1;-><init>(Lcom/amap/api/col/3sl/ei;)V

    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 193
    invoke-interface {v1, p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->setMapWidgetListener(Lcom/autonavi/base/ae/gmap/listener/AMapWidgetListener;)V

    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 197
    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getUiSettings()Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;

    move-result-object p1

    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IUiSettingsDelegate;->isMyLocationButtonEnabled()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->g:Lcom/amap/api/col/3sl/eh;

    .line 198
    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/eh;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "AMapDelegateImpGLSurfaceView"

    const-string v1, "locationView gone"

    .line 201
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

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

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    if-eqz v0, :cond_2

    if-ne p1, v0, :cond_1

    return-void

    .line 913
    :cond_1
    invoke-virtual {v0}, Landroid/view/View;->clearFocus()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    .line 914
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/ei;->removeView(Landroid/view/View;)V

    :cond_2
    iput-object p1, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    .line 919
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    const/4 v1, 0x1

    .line 920
    invoke-virtual {v0, v1}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    const/4 v1, 0x0

    .line 921
    invoke-virtual {v0, v1}, Landroid/view/View;->setDrawingCacheQuality(I)V

    if-eqz p1, :cond_3

    .line 929
    iget v0, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 930
    iget p1, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    move v3, p1

    move v2, v0

    goto :goto_0

    :cond_3
    const/4 v0, -0x2

    const/4 v2, -0x2

    const/4 v3, -0x2

    .line 932
    :goto_0
    new-instance p1, Lcom/amap/api/col/3sl/ei$a;

    int-to-float v4, p2

    int-to-float v5, p3

    const/16 v8, 0x51

    move-object v1, p1

    move v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v8}, Lcom/amap/api/col/3sl/ei$a;-><init>(IIFFIII)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    .line 936
    invoke-virtual {p0, p2, p1}, Lcom/amap/api/col/3sl/ei;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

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

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 1035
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
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ei;->getMeasuredWidth()I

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
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ei;->getMeasuredHeight()I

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

    invoke-direct {p0, p1, v3, v0, v2}, Lcom/amap/api/col/3sl/ei;->a(Landroid/view/View;II[I)V

    .line 596
    instance-of v0, p1, Lcom/amap/api/col/3sl/eg;

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v0, :cond_0

    aget v3, v2, v3

    aget v5, v2, v4

    const/16 v6, 0x14

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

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
    invoke-direct/range {v0 .. v6}, Lcom/amap/api/col/3sl/ei;->a(Landroid/view/View;IIIII)V

    return-void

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

    .line 601
    invoke-direct/range {v0 .. v6}, Lcom/amap/api/col/3sl/ei;->a(Landroid/view/View;IIIII)V

    return-void
.end method

.method private a(Landroid/view/View;Lcom/amap/api/col/3sl/ei$a;)V
    .locals 12

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 607
    iget v1, p2, Lcom/amap/api/col/3sl/ei$a;->width:I

    iget v2, p2, Lcom/amap/api/col/3sl/ei$a;->height:I

    invoke-direct {p0, p1, v1, v2, v0}, Lcom/amap/api/col/3sl/ei;->a(Landroid/view/View;II[I)V

    .line 608
    instance-of v1, p1, Lcom/amap/api/col/3sl/en;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    aget v6, v0, v3

    aget v7, v0, v2

    .line 609
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ei;->getWidth()I

    move-result v1

    aget v0, v0, v3

    sub-int v8, v1, v0

    .line 610
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ei;->getHeight()I

    move-result v9

    iget v10, p2, Lcom/amap/api/col/3sl/ei$a;->e:I

    move-object v4, p0

    move-object v5, p1

    .line 609
    invoke-direct/range {v4 .. v10}, Lcom/amap/api/col/3sl/ei;->a(Landroid/view/View;IIIII)V

    return-void

    .line 613
    :cond_0
    instance-of v1, p1, Lcom/amap/api/col/3sl/eh;

    if-eqz v1, :cond_1

    aget v6, v0, v3

    aget v7, v0, v2

    .line 614
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ei;->getWidth()I

    move-result v1

    aget v3, v0, v3

    sub-int v8, v1, v3

    aget v9, v0, v2

    iget v10, p2, Lcom/amap/api/col/3sl/ei$a;->e:I

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v4 .. v10}, Lcom/amap/api/col/3sl/ei;->a(Landroid/view/View;IIIII)V

    return-void

    .line 618
    :cond_1
    instance-of v1, p1, Lcom/amap/api/col/3sl/ef;

    if-eqz v1, :cond_2

    aget v6, v0, v3

    aget v7, v0, v2

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 619
    iget v10, p2, Lcom/amap/api/col/3sl/ei$a;->e:I

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v4 .. v10}, Lcom/amap/api/col/3sl/ei;->a(Landroid/view/View;IIIII)V

    return-void

    .line 620
    :cond_2
    iget-object v1, p2, Lcom/amap/api/col/3sl/ei$a;->a:Lcom/autonavi/base/amap/mapcore/FPoint;

    if-eqz v1, :cond_4

    .line 621
    invoke-static {}, Lcom/autonavi/amap/mapcore/IPoint;->obtain()Lcom/autonavi/amap/mapcore/IPoint;

    move-result-object v1

    iget-object v4, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 622
    invoke-interface {v4}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapConfig()Lcom/autonavi/base/amap/mapcore/MapConfig;

    move-result-object v4

    iget-object v5, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 623
    invoke-interface {v5}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMapProjection()Lcom/autonavi/base/ae/gmap/GLMapState;

    move-result-object v5

    if-eqz v4, :cond_3

    if-eqz v5, :cond_3

    .line 625
    iget-object v4, p2, Lcom/amap/api/col/3sl/ei$a;->a:Lcom/autonavi/base/amap/mapcore/FPoint;

    iget v4, v4, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    float-to-int v4, v4

    iput v4, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 626
    iget-object v4, p2, Lcom/amap/api/col/3sl/ei$a;->a:Lcom/autonavi/base/amap/mapcore/FPoint;

    iget v4, v4, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    float-to-int v4, v4

    iput v4, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    .line 629
    :cond_3
    iget v4, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget v5, p2, Lcom/amap/api/col/3sl/ei$a;->c:I

    add-int/2addr v4, v5

    iput v4, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    .line 630
    iget v4, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    iget v5, p2, Lcom/amap/api/col/3sl/ei$a;->d:I

    add-int/2addr v4, v5

    iput v4, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    aget v7, v0, v3

    aget v8, v0, v2

    .line 632
    iget v9, v1, Lcom/autonavi/amap/mapcore/IPoint;->x:I

    iget v10, v1, Lcom/autonavi/amap/mapcore/IPoint;->y:I

    iget v11, p2, Lcom/amap/api/col/3sl/ei$a;->e:I

    move-object v5, p0

    move-object v6, p1

    invoke-direct/range {v5 .. v11}, Lcom/amap/api/col/3sl/ei;->a(Landroid/view/View;IIIII)V

    .line 634
    invoke-virtual {v1}, Lcom/autonavi/amap/mapcore/IPoint;->recycle()V

    :cond_4
    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/ei;)Lcom/amap/api/col/3sl/ef;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/amap/api/col/3sl/ei;->h:Lcom/amap/api/col/3sl/ef;

    return-object p0
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/ei;)Lcom/amap/api/col/3sl/en;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/amap/api/col/3sl/ei;->l:Lcom/amap/api/col/3sl/en;

    return-object p0
.end method

.method static synthetic d(Lcom/amap/api/col/3sl/ei;)Landroid/view/View;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    return-object p0
.end method

.method static synthetic e(Lcom/amap/api/col/3sl/ei;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 44
    iget-object p0, p0, Lcom/amap/api/col/3sl/ei;->o:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method

.method static synthetic f(Lcom/amap/api/col/3sl/ei;)Landroid/view/View;
    .locals 1

    const/4 v0, 0x0

    .line 44
    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    return-object v0
.end method

.method private k()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->i:Lcom/amap/api/col/3sl/el;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 336
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 340
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/el;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->i:Lcom/amap/api/col/3sl/el;

    .line 341
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/el;->postInvalidate()V

    :cond_1
    return-void
.end method

.method private l()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->l:Lcom/amap/api/col/3sl/en;

    if-eqz v0, :cond_0

    .line 480
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/en;->a()V

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->i:Lcom/amap/api/col/3sl/el;

    if-eqz v0, :cond_1

    .line 483
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/el;->a()V

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    if-eqz v0, :cond_2

    .line 486
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/em;->a()V

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->g:Lcom/amap/api/col/3sl/eh;

    if-eqz v0, :cond_3

    .line 490
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/eh;->a()V

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->h:Lcom/amap/api/col/3sl/ef;

    if-eqz v0, :cond_4

    .line 494
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ef;->a()V

    :cond_4
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->k:Lcom/amap/api/col/3sl/eg;

    if-eqz v0, :cond_5

    .line 498
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/eg;->a()V

    :cond_5
    return-void
.end method


# virtual methods
.method public final a(I)F
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    if-eqz v0, :cond_0

    .line 369
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ei;->k()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    .line 370
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/em;->d(I)F

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final a()Landroid/graphics/Point;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 397
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/em;->b()Landroid/graphics/Point;

    move-result-object v0

    return-object v0
.end method

.method public final a(Landroid/graphics/Canvas;)V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 1063
    invoke-virtual {v0, v1}, Landroid/view/View;->getDrawingCache(Z)Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    .line 1065
    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    .line 1066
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

.method public final a(Lcom/amap/api/col/3sl/eg$a;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->k:Lcom/amap/api/col/3sl/eg;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 1077
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 1079
    :cond_0
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/eg;->a(Lcom/amap/api/col/3sl/eg$a;)V

    return-void
.end method

.method public final a(Lcom/amap/api/maps/model/CameraPosition;)V
    .locals 6

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    .line 460
    invoke-virtual {v0, p0, v2}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 463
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
    invoke-static {v2, v3, v4, v5}, Lcom/amap/api/col/3sl/dr;->a(DD)Z

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    const/16 v0, 0x8

    .line 469
    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/em;->setVisibility(I)V

    return-void

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 472
    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMaskLayerType()I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    .line 473
    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/em;->setVisibility(I)V

    :cond_3
    return-void
.end method

.method public final a(Ljava/lang/Boolean;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->k:Lcom/amap/api/col/3sl/eg;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 210
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_2

    .line 214
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_1

    return-void

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 218
    invoke-interface {p1}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->canShowIndoorSwitch()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->k:Lcom/amap/api/col/3sl/eg;

    .line 219
    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/eg;->a(Z)V

    :cond_2
    return-void
.end method

.method public final a(Ljava/lang/Float;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->l:Lcom/amap/api/col/3sl/en;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 301
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 305
    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/en;->a(F)V

    :cond_1
    return-void
.end method

.method public final a(Ljava/lang/Integer;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->l:Lcom/amap/api/col/3sl/en;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 311
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 315
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/en;->a(I)V

    :cond_1
    return-void
.end method

.method public final a(Ljava/lang/Integer;Ljava/lang/Float;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    const/4 p1, 0x1

    aput-object p2, v1, p1

    .line 377
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 381
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    invoke-virtual {v0, p1, p2}, Lcom/amap/api/col/3sl/em;->a(IF)V

    .line 382
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ei;->k()V

    :cond_1
    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/Integer;)V
    .locals 4

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    const/4 v1, 0x2

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v2, 0x3

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p1, v2, v3

    const/4 p1, 0x1

    aput-object p2, v2, p1

    aput-object p3, v2, v1

    .line 282
    invoke-virtual {v0, p0, v2}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 286
    :cond_0
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    .line 288
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/em;->b(Z)V

    return-void

    .line 290
    :cond_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    .line 293
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {v0, p1, p3}, Lcom/amap/api/col/3sl/em;->a(Ljava/lang/String;I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    .line 294
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-virtual {p1, p2}, Lcom/amap/api/col/3sl/em;->d(Z)V

    return-void
.end method

.method public final a(Z)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    if-eqz v0, :cond_0

    .line 505
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/em;->c(Z)V

    :cond_0
    iput-boolean p1, p0, Lcom/amap/api/col/3sl/ei;->t:Z

    return-void
.end method

.method public final b(Ljava/lang/Boolean;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->l:Lcom/amap/api/col/3sl/en;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 227
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 230
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/en;->a(Z)V

    return-void
.end method

.method public final b(Ljava/lang/Integer;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 321
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 325
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/em;->a(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    .line 326
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/em;->postInvalidate()V

    .line 327
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ei;->k()V

    :cond_1
    return-void
.end method

.method public final b()Z
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    if-eqz v0, :cond_0

    .line 414
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/em;->d()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final c()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 422
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 426
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/em;->c()V

    :cond_1
    return-void
.end method

.method public final c(Ljava/lang/Boolean;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->g:Lcom/amap/api/col/3sl/eh;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    .line 236
    invoke-virtual {v0, p0, v2}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 239
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->g:Lcom/amap/api/col/3sl/eh;

    .line 240
    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/eh;->setVisibility(I)V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->g:Lcom/amap/api/col/3sl/eh;

    const/16 v0, 0x8

    .line 242
    invoke-virtual {p1, v0}, Lcom/amap/api/col/3sl/eh;->setVisibility(I)V

    return-void
.end method

.method public final c(Ljava/lang/Integer;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 347
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 351
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/em;->b(I)V

    .line 352
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ei;->k()V

    :cond_1
    return-void
.end method

.method public final d()Lcom/amap/api/col/3sl/ee;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->j:Lcom/amap/api/col/3sl/ee;

    return-object v0
.end method

.method public final d(Ljava/lang/Boolean;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->h:Lcom/amap/api/col/3sl/ef;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 250
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 253
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/ef;->a(Z)V

    return-void
.end method

.method public final d(Ljava/lang/Integer;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 358
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 362
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/em;->c(I)V

    .line 363
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ei;->k()V

    :cond_1
    return-void
.end method

.method public final e()Lcom/amap/api/col/3sl/eg;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->k:Lcom/amap/api/col/3sl/eg;

    return-object v0
.end method

.method public final e(Ljava/lang/Boolean;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->i:Lcom/amap/api/col/3sl/el;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 258
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 261
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/el;->a(Z)V

    return-void
.end method

.method public final f()Lcom/amap/api/col/3sl/em;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    return-object v0
.end method

.method public final f(Ljava/lang/Boolean;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    .line 266
    invoke-virtual {v0, p0, v2}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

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
    invoke-virtual {v0, v1}, Lcom/amap/api/col/3sl/em;->setVisibility(I)V

    return-void
.end method

.method public final g()V
    .locals 1

    .line 1040
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ei;->hideInfoWindow()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->o:Landroid/graphics/drawable/Drawable;

    .line 1041
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/drawable/Drawable;)V

    .line 1042
    invoke-direct {p0}, Lcom/amap/api/col/3sl/ei;->l()V

    .line 1043
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ei;->removeAllViews()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->q:Landroid/view/View;

    return-void
.end method

.method public final g(Ljava/lang/Boolean;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p1, v2, v1

    .line 402
    invoke-virtual {v0, p0, v2}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    :cond_0
    if-eqz v0, :cond_1

    .line 406
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    .line 407
    invoke-virtual {p1, v2}, Lcom/amap/api/col/3sl/em;->a(Z)V

    return-void

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    if-eqz p1, :cond_2

    .line 409
    invoke-virtual {p1, v1}, Lcom/amap/api/col/3sl/em;->a(Z)V

    :cond_2
    return-void
.end method

.method public final h()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->h:Lcom/amap/api/col/3sl/ef;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    .line 1085
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 1087
    :cond_0
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ef;->b()V

    return-void
.end method

.method public final h(Ljava/lang/Boolean;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->g:Lcom/amap/api/col/3sl/eh;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 1094
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 1096
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/eh;->a(Z)V

    return-void
.end method

.method public final hideInfoWindow()V
    .locals 6

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    if-eqz v0, :cond_1

    .line 948
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->c:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 949
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/amap/api/col/3sl/ei$2;

    invoke-direct {v1, p0}, Lcom/amap/api/col/3sl/ei$2;-><init>(Lcom/amap/api/col/3sl/ei;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 967
    invoke-virtual {v0}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v0

    const-string v2, "setInfoWindowShown"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-interface {v1, v0, v2, v3}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->getNativeProperties(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;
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

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ei;->s:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->e:Landroid/content/Context;

    if-eqz v0, :cond_0

    .line 1120
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/ei;->a(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    if-eqz v0, :cond_0

    .line 1122
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/ek;->a()V

    :cond_0
    return-void
.end method

.method public final i(Ljava/lang/Boolean;)V
    .locals 3

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->k:Lcom/amap/api/col/3sl/eg;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->a:Lcom/amap/api/col/3sl/ek;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    .line 1103
    invoke-virtual {v0, p0, v1}, Lcom/amap/api/col/3sl/ek;->a(Ljava/lang/Object;[Ljava/lang/Object;)V

    return-void

    .line 1105
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/eg;->a(Z)V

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

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1053
    :cond_0
    new-instance v0, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    iget-object v3, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    iget-object v4, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    .line 1054
    invoke-virtual {v4}, Landroid/view/View;->getRight()I

    move-result v4

    iget-object v5, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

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

    invoke-static {v0, v2, p1}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Rect;II)Z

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
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ei;->getChildCount()I

    move-result p1

    const/4 p2, 0x0

    :goto_0
    if-ge p2, p1, :cond_2

    .line 570
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3sl/ei;->getChildAt(I)Landroid/view/View;

    move-result-object p3

    if-eqz p3, :cond_1

    .line 574
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    instance-of p4, p4, Lcom/amap/api/col/3sl/ei$a;

    if-eqz p4, :cond_0

    .line 576
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    check-cast p4, Lcom/amap/api/col/3sl/ei$a;

    .line 577
    invoke-direct {p0, p3, p4}, Lcom/amap/api/col/3sl/ei;->a(Landroid/view/View;Lcom/amap/api/col/3sl/ei$a;)V

    goto :goto_1

    .line 580
    :cond_0
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p4

    invoke-direct {p0, p3, p4}, Lcom/amap/api/col/3sl/ei;->a(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    :goto_1
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    iget-object p1, p0, Lcom/amap/api/col/3sl/ei;->f:Lcom/amap/api/col/3sl/em;

    if-eqz p1, :cond_3

    .line 585
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/em;->c()V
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

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    const/16 v1, 0x8

    if-eqz v0, :cond_6

    iget-object v2, p0, Lcom/amap/api/col/3sl/ei;->d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 827
    invoke-virtual {v0}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2, v0}, Lcom/amap/api/maps/interfaces/IGlOverlayLayer;->checkInBounds(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/ei;->p:Z

    if-nez v0, :cond_0

    return-void

    .line 833
    :cond_0
    invoke-static {}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain()Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v0

    iget-object v2, p0, Lcom/amap/api/col/3sl/ei;->d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget-object v3, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    .line 834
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

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    .line 854
    invoke-direct {p0, v0}, Lcom/amap/api/col/3sl/ei;->a(Lcom/amap/api/maps/model/BasePointOverlay;)Landroid/view/View;

    move-result-object v4

    if-nez v4, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 857
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 858
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ei;->hideInfoWindow()V

    :cond_1
    return-void

    .line 862
    :cond_2
    invoke-static {}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain()Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v0

    iget-object v3, p0, Lcom/amap/api/col/3sl/ei;->d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    iget-object v5, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    .line 863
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

    invoke-direct/range {v3 .. v8}, Lcom/amap/api/col/3sl/ei;->a(Landroid/view/View;IIII)V

    iget-object v3, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    if-eqz v3, :cond_5

    .line 866
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Lcom/amap/api/col/3sl/ei$a;

    if-eqz v3, :cond_3

    .line 868
    iget v4, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->x:F

    iget v5, v0, Lcom/autonavi/base/amap/mapcore/FPoint;->y:F

    invoke-static {v4, v5}, Lcom/autonavi/base/amap/mapcore/FPoint;->obtain(FF)Lcom/autonavi/base/amap/mapcore/FPoint;

    move-result-object v4

    iput-object v4, v3, Lcom/amap/api/col/3sl/ei$a;->a:Lcom/autonavi/base/amap/mapcore/FPoint;

    .line 869
    iput v2, v3, Lcom/amap/api/col/3sl/ei$a;->c:I

    .line 870
    iput v9, v3, Lcom/amap/api/col/3sl/ei$a;->d:I

    :cond_3
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, p0

    .line 872
    invoke-virtual/range {v2 .. v7}, Lcom/amap/api/col/3sl/ei;->onLayout(ZIIII)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    .line 874
    invoke-virtual {v2}, Lcom/amap/api/col/3sl/aw;->a()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    iget-object v3, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    .line 876
    invoke-virtual {v3}, Lcom/amap/api/maps/model/BasePointOverlay;->getTitle()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    invoke-virtual {v4}, Lcom/amap/api/maps/model/BasePointOverlay;->getSnippet()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/amap/api/col/3sl/aw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    iget-object v2, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    .line 879
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-ne v2, v1, :cond_5

    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    const/4 v2, 0x0

    .line 880
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 883
    :cond_5
    invoke-virtual {v0}, Lcom/autonavi/base/amap/mapcore/FPoint;->recycle()V

    return-void

    :cond_6
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    if-eqz v0, :cond_7

    .line 886
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->m:Landroid/view/View;

    .line 887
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
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 892
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public final setInfoWindowAdapterManager(Lcom/amap/api/col/3sl/aw;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    return-void
.end method

.method public final showInfoWindow(Lcom/amap/api/maps/model/BasePointOverlay;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    if-eqz v0, :cond_1

    .line 645
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/aw;->a()Z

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

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v0, :cond_3

    .line 656
    invoke-virtual {v0}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 657
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ei;->hideInfoWindow()V

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    if-eqz v0, :cond_4

    iput-object p1, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ei;->r:Z

    iget-object v1, p0, Lcom/amap/api/col/3sl/ei;->d:Lcom/amap/api/maps/interfaces/IGlOverlayLayer;

    .line 668
    invoke-virtual {p1}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object p1

    const-string v2, "setInfoWindowShown"

    new-array v0, v0, [Ljava/lang/Object;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v4, 0x0

    aput-object v3, v0, v4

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

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    if-eqz v0, :cond_1

    .line 682
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/aw;->a()Z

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

    :cond_2
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->n:Lcom/amap/api/maps/model/BasePointOverlay;

    if-eqz v0, :cond_3

    .line 693
    invoke-virtual {v0}, Lcom/amap/api/maps/model/BasePointOverlay;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 694
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/ei;->hideInfoWindow()V

    :cond_3
    iget-object v0, p0, Lcom/amap/api/col/3sl/ei;->b:Lcom/amap/api/col/3sl/aw;

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    .line 702
    invoke-virtual {p1, v0}, Lcom/autonavi/base/amap/api/mapcore/BaseOverlayImp;->setInfoWindowShown(Z)V

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/ei;->r:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_4
    return-void
.end method

.class final Lcom/amap/api/maps/AMap$2;
.super Ljava/lang/Object;
.source "AMap.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/maps/AMap;->a(Lcom/amap/api/maps/AMap$b;Lcom/amap/api/maps/AMap$OnMapSnapshotListener;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/maps/AMap$OnMapSnapshotListener;

.field final synthetic b:Lcom/amap/api/maps/AMap$b;

.field final synthetic c:Ljava/lang/Runnable;

.field final synthetic d:Lcom/amap/api/maps/AMap;


# direct methods
.method constructor <init>(Lcom/amap/api/maps/AMap;Lcom/amap/api/maps/AMap$OnMapSnapshotListener;Lcom/amap/api/maps/AMap$b;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/maps/AMap$2;->d:Lcom/amap/api/maps/AMap;

    iput-object p2, p0, Lcom/amap/api/maps/AMap$2;->a:Lcom/amap/api/maps/AMap$OnMapSnapshotListener;

    iput-object p3, p0, Lcom/amap/api/maps/AMap$2;->b:Lcom/amap/api/maps/AMap$b;

    iput-object p4, p0, Lcom/amap/api/maps/AMap$2;->c:Ljava/lang/Runnable;

    .line 1959
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private a()Landroid/view/ViewGroup;
    .locals 4

    iget-object v0, p0, Lcom/amap/api/maps/AMap$2;->d:Lcom/amap/api/maps/AMap;

    .line 1962
    invoke-static {v0}, Lcom/amap/api/maps/AMap;->a(Lcom/amap/api/maps/AMap;)Lcom/autonavi/amap/mapcore/interfaces/IAMap;

    move-result-object v0

    instance-of v0, v0, Lcom/amap/api/col/3sl/m;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/maps/AMap$2;->d:Lcom/amap/api/maps/AMap;

    .line 1963
    invoke-static {v0}, Lcom/amap/api/maps/AMap;->a(Lcom/amap/api/maps/AMap;)Lcom/autonavi/amap/mapcore/interfaces/IAMap;

    move-result-object v0

    check-cast v0, Lcom/amap/api/col/3sl/m;

    .line 1964
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/m;->getGLMapView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1967
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, -0x1

    .line 1968
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setBackgroundColor(I)V

    .line 1969
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1971
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x14

    .line 1972
    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/view/ViewGroup;->setPadding(IIII)V

    .line 1973
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-object v1

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method private a(Landroid/view/ViewGroup;Ljava/lang/Runnable;)V
    .locals 8

    .line 1980
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 1981
    new-instance v1, Landroid/view/animation/ScaleAnimation;

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3e4ccccd    # 0.2f

    invoke-direct {v1, v2, v3, v2, v3}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    .line 1982
    new-instance v2, Landroid/view/animation/TranslateAnimation;

    .line 1983
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v3

    int-to-double v3, v3

    const-wide v5, 0x3fa999999999999aL    # 0.05

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    double-to-float v3, v3

    .line 1984
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getHeight()I

    move-result v0

    int-to-double v4, v0

    const-wide/high16 v6, 0x3fe8000000000000L    # 0.75

    invoke-static {v4, v5}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v4, v4, v6

    double-to-float v0, v4

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3, v4, v0}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 1986
    new-instance v0, Landroid/view/animation/AnimationSet;

    const/4 v3, 0x1

    invoke-direct {v0, v3}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 1987
    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 1988
    invoke-virtual {v0, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    const-wide/16 v1, 0x258

    .line 1989
    invoke-virtual {v0, v1, v2}, Landroid/view/animation/AnimationSet;->setDuration(J)V

    .line 1990
    invoke-virtual {v0, v3}, Landroid/view/animation/AnimationSet;->setFillAfter(Z)V

    .line 1991
    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/animation/AnimationSet;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 1992
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->startAnimation(Landroid/view/animation/Animation;)V

    .line 1993
    new-instance p1, Lcom/amap/api/maps/AMap$2$1;

    invoke-direct {p1, p0, p2}, Lcom/amap/api/maps/AMap$2$1;-><init>(Lcom/amap/api/maps/AMap$2;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/view/animation/AnimationSet;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method


# virtual methods
.method final a(Landroid/view/ViewGroup;Landroid/graphics/Bitmap;)V
    .locals 9

    .line 2013
    new-instance v0, Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 2014
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2015
    sget-object p2, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 2016
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {p2, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 2019
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 2020
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 2023
    new-instance p2, Landroid/view/animation/ScaleAnimation;

    const v0, 0x3e4ccccd    # 0.2f

    invoke-direct {p2, v0, v0, v0, v0}, Landroid/view/animation/ScaleAnimation;-><init>(FFFF)V

    .line 2024
    new-instance v0, Landroid/view/animation/TranslateAnimation;

    .line 2025
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    int-to-double v1, v1

    const-wide v3, 0x3fa999999999999aL    # 0.05

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v3

    double-to-float v1, v1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v2

    int-to-double v2, v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v2, v2, v4

    double-to-float v2, v2

    neg-float v2, v2

    .line 2026
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v3

    int-to-double v3, v3

    const-wide/high16 v5, 0x3fe8000000000000L    # 0.75

    invoke-static {v3, v4}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v3, v3, v5

    double-to-float v3, v3

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v4

    int-to-double v7, v4

    invoke-static {v7, v8}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v7, v7, v5

    double-to-float v4, v7

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 2028
    new-instance v1, Landroid/view/animation/AnimationSet;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/view/animation/AnimationSet;-><init>(Z)V

    .line 2029
    invoke-virtual {v1, p2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    .line 2030
    invoke-virtual {v1, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    const-wide/16 v3, 0x5dc

    .line 2031
    invoke-virtual {v1, v3, v4}, Landroid/view/animation/AnimationSet;->setStartOffset(J)V

    const-wide/16 v3, 0xc8

    .line 2032
    invoke-virtual {v1, v3, v4}, Landroid/view/animation/AnimationSet;->setDuration(J)V

    .line 2033
    invoke-virtual {v1, v2}, Landroid/view/animation/AnimationSet;->setFillBefore(Z)V

    .line 2034
    invoke-virtual {v1, v2}, Landroid/view/animation/AnimationSet;->setFillAfter(Z)V

    .line 2035
    new-instance p2, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v1, p2}, Landroid/view/animation/AnimationSet;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 2036
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->startAnimation(Landroid/view/animation/Animation;)V

    .line 2037
    new-instance p2, Lcom/amap/api/maps/AMap$2$2;

    invoke-direct {p2, p0, p1}, Lcom/amap/api/maps/AMap$2$2;-><init>(Lcom/amap/api/maps/AMap$2;Landroid/view/ViewGroup;)V

    invoke-virtual {v1, p2}, Landroid/view/animation/AnimationSet;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public final run()V
    .locals 2

    .line 2062
    invoke-direct {p0}, Lcom/amap/api/maps/AMap$2;->a()Landroid/view/ViewGroup;

    move-result-object v0

    .line 2063
    new-instance v1, Lcom/amap/api/maps/AMap$2$3;

    invoke-direct {v1, p0, v0}, Lcom/amap/api/maps/AMap$2$3;-><init>(Lcom/amap/api/maps/AMap$2;Landroid/view/ViewGroup;)V

    invoke-direct {p0, v0, v1}, Lcom/amap/api/maps/AMap$2;->a(Landroid/view/ViewGroup;Ljava/lang/Runnable;)V

    return-void
.end method

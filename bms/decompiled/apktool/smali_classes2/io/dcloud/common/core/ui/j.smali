.class public Lio/dcloud/common/core/ui/j;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/common/core/ui/j$c;
    }
.end annotation


# static fields
.field private static final a:Landroid/view/animation/Interpolator;


# instance fields
.field private A:I

.field private b:I

.field private c:I

.field private d:I

.field private e:[F

.field private f:[F

.field private g:[F

.field private h:[F

.field private i:[I

.field private j:[I

.field private k:[I

.field private l:I

.field private m:Landroid/view/VelocityTracker;

.field private n:F

.field private o:F

.field private p:I

.field private q:I

.field private r:Lcom/dcloud/android/v4/widget/ScrollerCompat;

.field private final s:Lio/dcloud/common/core/ui/j$c;

.field private t:Landroid/view/View;

.field private u:Z

.field private final v:Landroid/view/ViewGroup;

.field private w:I

.field private x:Lio/dcloud/common/core/ui/b;

.field private y:Lio/dcloud/common/core/ui/a;

.field private final z:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lio/dcloud/common/core/ui/j$a;

    invoke-direct {v0}, Lio/dcloud/common/core/ui/j$a;-><init>()V

    sput-object v0, Lio/dcloud/common/core/ui/j;->a:Landroid/view/animation/Interpolator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/ViewGroup;Lio/dcloud/common/core/ui/j$c;Lio/dcloud/common/core/ui/a;)V
    .locals 1

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lio/dcloud/common/core/ui/j;->d:I

    const/16 v0, 0xaa

    iput v0, p0, Lio/dcloud/common/core/ui/j;->w:I

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/common/core/ui/j;->y:Lio/dcloud/common/core/ui/a;

    .line 266
    new-instance v0, Lio/dcloud/common/core/ui/j$b;

    invoke-direct {v0, p0}, Lio/dcloud/common/core/ui/j$b;-><init>(Lio/dcloud/common/core/ui/j;)V

    iput-object v0, p0, Lio/dcloud/common/core/ui/j;->z:Ljava/lang/Runnable;

    const/4 v0, 0x0

    iput v0, p0, Lio/dcloud/common/core/ui/j;->A:I

    if-eqz p2, :cond_1

    if-eqz p3, :cond_0

    iput-object p4, p0, Lio/dcloud/common/core/ui/j;->y:Lio/dcloud/common/core/ui/a;

    iput-object p2, p0, Lio/dcloud/common/core/ui/j;->v:Landroid/view/ViewGroup;

    iput-object p3, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 888
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    .line 889
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    invoke-virtual {p3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p3

    iget p3, p3, Landroid/util/DisplayMetrics;->density:F

    const/high16 p4, 0x41a00000    # 20.0f

    mul-float p3, p3, p4

    const/high16 p4, 0x3f000000    # 0.5f

    add-float/2addr p3, p4

    float-to-int p3, p3

    iput p3, p0, Lio/dcloud/common/core/ui/j;->p:I

    .line 892
    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p3

    iput p3, p0, Lio/dcloud/common/core/ui/j;->c:I

    .line 893
    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result p3

    int-to-float p3, p3

    iput p3, p0, Lio/dcloud/common/core/ui/j;->n:F

    .line 894
    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p2

    int-to-float p2, p2

    iput p2, p0, Lio/dcloud/common/core/ui/j;->o:F

    sget-object p2, Lio/dcloud/common/core/ui/j;->a:Landroid/view/animation/Interpolator;

    .line 895
    invoke-static {p1, p2}, Lcom/dcloud/android/v4/widget/ScrollerCompat;->create(Landroid/content/Context;Landroid/view/animation/Interpolator;)Lcom/dcloud/android/v4/widget/ScrollerCompat;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/common/core/ui/j;->r:Lcom/dcloud/android/v4/widget/ScrollerCompat;

    return-void

    .line 896
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Callback may not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 897
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Parent view may not be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public constructor <init>(Landroid/view/ViewGroup;Lio/dcloud/common/core/ui/j$c;Lio/dcloud/common/core/ui/a;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0, p1, p2, p3}, Lio/dcloud/common/core/ui/j;-><init>(Landroid/content/Context;Landroid/view/ViewGroup;Lio/dcloud/common/core/ui/j$c;Lio/dcloud/common/core/ui/a;)V

    return-void
.end method

.method private a(F)F
    .locals 4

    const/high16 v0, 0x3f000000    # 0.5f

    sub-float/2addr p1, v0

    float-to-double v0, p1

    const-wide v2, 0x3fde28c7460698c7L    # 0.4712389167638204

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v0, v0, v2

    double-to-float p1, v0

    float-to-double v0, p1

    .line 35
    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    double-to-float p1, v0

    return p1
.end method

.method private a(FFF)F
    .locals 2

    .line 34
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/4 v1, 0x0

    cmpg-float p2, v0, p2

    if-gez p2, :cond_0

    return v1

    :cond_0
    cmpl-float p2, v0, p3

    if-lez p2, :cond_2

    cmpl-float p1, p1, v1

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    neg-float p3, p3

    :goto_0
    return p3

    :cond_2
    return p1
.end method

.method private a(III)I
    .locals 1

    .line 33
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-ge v0, p2, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    if-le v0, p3, :cond_2

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    neg-int p3, p3

    :goto_0
    return p3

    :cond_2
    return p1
.end method

.method private a(Landroid/view/View;IIII)I
    .locals 6

    iget v0, p0, Lio/dcloud/common/core/ui/j;->o:F

    float-to-int v0, v0

    iget v1, p0, Lio/dcloud/common/core/ui/j;->n:F

    float-to-int v1, v1

    .line 17
    invoke-direct {p0, p4, v0, v1}, Lio/dcloud/common/core/ui/j;->a(III)I

    move-result p4

    iget v0, p0, Lio/dcloud/common/core/ui/j;->o:F

    float-to-int v0, v0

    iget v1, p0, Lio/dcloud/common/core/ui/j;->n:F

    float-to-int v1, v1

    .line 18
    invoke-direct {p0, p5, v0, v1}, Lio/dcloud/common/core/ui/j;->a(III)I

    move-result p5

    .line 19
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v0

    .line 20
    invoke-static {p3}, Ljava/lang/Math;->abs(I)I

    move-result v1

    .line 21
    invoke-static {p4}, Ljava/lang/Math;->abs(I)I

    move-result v2

    .line 22
    invoke-static {p5}, Ljava/lang/Math;->abs(I)I

    move-result v3

    add-int v4, v2, v3

    add-int v5, v0, v1

    if-eqz p4, :cond_0

    int-to-float v0, v2

    int-to-float v2, v4

    goto :goto_0

    :cond_0
    int-to-float v0, v0

    int-to-float v2, v5

    :goto_0
    div-float/2addr v0, v2

    if-eqz p5, :cond_1

    int-to-float v1, v3

    int-to-float v2, v4

    goto :goto_1

    :cond_1
    int-to-float v1, v1

    int-to-float v2, v5

    :goto_1
    div-float/2addr v1, v2

    iget-object v2, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 31
    invoke-virtual {v2, p1}, Lio/dcloud/common/core/ui/j$c;->a(Landroid/view/View;)I

    move-result v2

    invoke-direct {p0, p2, p4, v2}, Lio/dcloud/common/core/ui/j;->b(III)I

    move-result p2

    iget-object p4, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 32
    invoke-virtual {p4, p1}, Lio/dcloud/common/core/ui/j$c;->b(Landroid/view/View;)I

    move-result p1

    invoke-direct {p0, p3, p5, p1}, Lio/dcloud/common/core/ui/j;->b(III)I

    move-result p1

    int-to-float p2, p2

    mul-float p2, p2, v0

    int-to-float p1, p1

    mul-float p1, p1, v1

    add-float/2addr p2, p1

    float-to-int p1, p2

    return p1
.end method

.method private a(FF)V
    .locals 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/common/core/ui/j;->u:Z

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    iget-object v2, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    .line 69
    invoke-virtual {v1, v2, p1, p2}, Lio/dcloud/common/core/ui/j$c;->a(Landroid/view/View;FF)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lio/dcloud/common/core/ui/j;->u:Z

    iget p2, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-ne p2, v0, :cond_0

    .line 75
    invoke-virtual {p0, p1}, Lio/dcloud/common/core/ui/j;->d(I)V

    :cond_0
    return-void
.end method

.method private a(FFI)V
    .locals 2

    const/4 v0, 0x1

    .line 438
    invoke-direct {p0, p1, p2, p3, v0}, Lio/dcloud/common/core/ui/j;->a(FFII)Z

    move-result v0

    const/4 v1, 0x4

    .line 441
    invoke-direct {p0, p2, p1, p3, v1}, Lio/dcloud/common/core/ui/j;->a(FFII)Z

    move-result v1

    if-eqz v1, :cond_0

    or-int/lit8 v0, v0, 0x4

    :cond_0
    const/4 v1, 0x2

    .line 444
    invoke-direct {p0, p1, p2, p3, v1}, Lio/dcloud/common/core/ui/j;->a(FFII)Z

    move-result v1

    if-eqz v1, :cond_1

    or-int/lit8 v0, v0, 0x2

    :cond_1
    const/16 v1, 0x8

    .line 447
    invoke-direct {p0, p2, p1, p3, v1}, Lio/dcloud/common/core/ui/j;->a(FFII)Z

    move-result p1

    if-eqz p1, :cond_2

    or-int/lit8 v0, v0, 0x8

    :cond_2
    if-eqz v0, :cond_3

    iget-object p1, p0, Lio/dcloud/common/core/ui/j;->j:[I

    .line 452
    aget p2, p1, p3

    or-int/2addr p2, v0

    aput p2, p1, p3

    iget-object p1, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 453
    invoke-virtual {p1, v0, p3}, Lio/dcloud/common/core/ui/j$c;->a(II)V

    :cond_3
    return-void
.end method

.method private a(I)V
    .locals 2

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->e:[F

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 79
    aput v1, v0, p1

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->f:[F

    .line 80
    aput v1, v0, p1

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->g:[F

    .line 81
    aput v1, v0, p1

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->h:[F

    .line 82
    aput v1, v0, p1

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->i:[I

    const/4 v1, 0x0

    .line 83
    aput v1, v0, p1

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->j:[I

    .line 84
    aput v1, v0, p1

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->k:[I

    .line 85
    aput v1, v0, p1

    iget v0, p0, Lio/dcloud/common/core/ui/j;->l:I

    const/4 v1, 0x1

    shl-int p1, v1, p1

    xor-int/lit8 p1, p1, -0x1

    and-int/2addr p1, v0

    iput p1, p0, Lio/dcloud/common/core/ui/j;->l:I

    return-void
.end method

.method private a(IIII)V
    .locals 10

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    .line 477
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v0

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    .line 478
    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v1

    if-eqz p3, :cond_0

    iget-object v2, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    iget-object v3, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    .line 480
    invoke-virtual {v2, v3, p1, p3}, Lio/dcloud/common/core/ui/j$c;->a(Landroid/view/View;II)I

    move-result p1

    iget-object v2, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    sub-int v3, p1, v0

    .line 481
    invoke-virtual {v2, v3}, Landroid/view/View;->offsetLeftAndRight(I)V

    :cond_0
    move v6, p1

    if-nez p3, :cond_1

    if-eqz p4, :cond_2

    :cond_1
    sub-int v8, v6, v0

    sub-int v9, p2, v1

    iget-object v4, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    iget-object v5, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    move v7, p2

    .line 487
    invoke-virtual/range {v4 .. v9}, Lio/dcloud/common/core/ui/j$c;->a(Landroid/view/View;IIII)V

    :cond_2
    return-void
.end method

.method private a(FFII)Z
    .locals 3

    .line 454
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 455
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->i:[I

    .line 457
    aget v0, v0, p3

    and-int/2addr v0, p4

    const/4 v1, 0x0

    if-ne v0, p4, :cond_2

    iget v0, p0, Lio/dcloud/common/core/ui/j;->q:I

    and-int/2addr v0, p4

    if-eqz v0, :cond_2

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->k:[I

    aget v0, v0, p3

    and-int/2addr v0, p4

    if-eq v0, p4, :cond_2

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->j:[I

    aget v0, v0, p3

    and-int/2addr v0, p4

    if-eq v0, p4, :cond_2

    iget v0, p0, Lio/dcloud/common/core/ui/j;->c:I

    int-to-float v0, v0

    cmpg-float v2, p1, v0

    if-gtz v2, :cond_0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f000000    # 0.5f

    mul-float p2, p2, v0

    cmpg-float p2, p1, p2

    if-gez p2, :cond_1

    iget-object p2, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 463
    invoke-virtual {p2, p4}, Lio/dcloud/common/core/ui/j$c;->b(I)Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p1, p0, Lio/dcloud/common/core/ui/j;->k:[I

    .line 464
    aget p2, p1, p3

    or-int/2addr p2, p4

    aput p2, p1, p3

    return v1

    :cond_1
    iget-object p2, p0, Lio/dcloud/common/core/ui/j;->j:[I

    .line 467
    aget p2, p2, p3

    and-int/2addr p2, p4

    if-nez p2, :cond_2

    iget p2, p0, Lio/dcloud/common/core/ui/j;->c:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_2

    const/4 v1, 0x1

    :cond_2
    :goto_0
    return v1
.end method

.method private a(Landroid/view/View;FF)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 468
    invoke-virtual {v1, p1}, Lio/dcloud/common/core/ui/j$c;->a(Landroid/view/View;)I

    move-result v1

    const/4 v2, 0x1

    if-lez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iget-object v3, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 469
    invoke-virtual {v3, p1}, Lio/dcloud/common/core/ui/j$c;->b(Landroid/view/View;)I

    move-result p1

    if-lez p1, :cond_2

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    const/4 p1, 0x0

    :goto_1
    if-eqz v1, :cond_4

    if-eqz p1, :cond_4

    mul-float p2, p2, p2

    mul-float p3, p3, p3

    add-float/2addr p2, p3

    iget p1, p0, Lio/dcloud/common/core/ui/j;->c:I

    mul-int p1, p1, p1

    int-to-float p1, p1

    cmpl-float p1, p2, p1

    if-lez p1, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0

    :cond_4
    if-eqz v1, :cond_6

    .line 474
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p2, p0, Lio/dcloud/common/core/ui/j;->c:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_5

    const/4 v0, 0x1

    :cond_5
    return v0

    :cond_6
    if-eqz p1, :cond_7

    .line 476
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget p2, p0, Lio/dcloud/common/core/ui/j;->c:I

    int-to-float p2, p2

    cmpl-float p1, p1, p2

    if-lez p1, :cond_7

    const/4 v0, 0x1

    :cond_7
    return v0
.end method

.method private b(II)I
    .locals 3

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->v:Landroid/view/ViewGroup;

    .line 91
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getLeft()I

    move-result v0

    iget v1, p0, Lio/dcloud/common/core/ui/j;->p:I

    add-int/2addr v0, v1

    if-ge p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->v:Landroid/view/ViewGroup;

    .line 93
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getTop()I

    move-result v1

    iget v2, p0, Lio/dcloud/common/core/ui/j;->p:I

    add-int/2addr v1, v2

    if-ge p2, v1, :cond_1

    or-int/lit8 v0, v0, 0x4

    :cond_1
    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->v:Landroid/view/ViewGroup;

    .line 95
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getRight()I

    move-result v1

    iget v2, p0, Lio/dcloud/common/core/ui/j;->p:I

    sub-int/2addr v1, v2

    if-le p1, v1, :cond_2

    or-int/lit8 v0, v0, 0x2

    :cond_2
    iget-object p1, p0, Lio/dcloud/common/core/ui/j;->v:Landroid/view/ViewGroup;

    .line 97
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getBottom()I

    move-result p1

    iget v1, p0, Lio/dcloud/common/core/ui/j;->p:I

    sub-int/2addr p1, v1

    if-le p2, p1, :cond_3

    or-int/lit8 v0, v0, 0x8

    :cond_3
    return v0
.end method

.method private b(III)I
    .locals 3

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->v:Landroid/view/ViewGroup;

    .line 19
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getWidth()I

    move-result v0

    .line 20
    div-int/lit8 v1, v0, 0x2

    .line 21
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    int-to-float v0, v0

    div-float/2addr v2, v0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    int-to-float v1, v1

    .line 23
    invoke-direct {p0, v2}, Lio/dcloud/common/core/ui/j;->a(F)F

    move-result v2

    mul-float v2, v2, v1

    add-float/2addr v1, v2

    .line 26
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    if-lez p2, :cond_1

    int-to-float p1, p2

    div-float/2addr v1, p1

    .line 28
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    const/high16 p2, 0x447a0000    # 1000.0f

    mul-float p1, p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    mul-int/lit8 p1, p1, 0x4

    goto :goto_0

    .line 30
    :cond_1
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    int-to-float p1, p1

    int-to-float p2, p3

    div-float/2addr p1, p2

    add-float/2addr p1, v0

    const/high16 p2, 0x43800000    # 256.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    :goto_0
    const/16 p2, 0x258

    .line 33
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    return p1
.end method

.method private b()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->e:[F

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 37
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->f:[F

    .line 38
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->g:[F

    .line 39
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->h:[F

    .line 40
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([FF)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->i:[I

    const/4 v1, 0x0

    .line 41
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->j:[I

    .line 42
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->k:[I

    .line 43
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    iput v1, p0, Lio/dcloud/common/core/ui/j;->l:I

    return-void
.end method

.method private b(FFI)V
    .locals 2

    .line 71
    invoke-direct {p0, p3}, Lio/dcloud/common/core/ui/j;->b(I)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->e:[F

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->g:[F

    .line 72
    aput p1, v1, p3

    aput p1, v0, p3

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->f:[F

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->h:[F

    .line 73
    aput p2, v1, p3

    aput p2, v0, p3

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->i:[I

    float-to-int p1, p1

    float-to-int p2, p2

    .line 74
    invoke-direct {p0, p1, p2}, Lio/dcloud/common/core/ui/j;->b(II)I

    move-result p1

    aput p1, v0, p3

    iget p1, p0, Lio/dcloud/common/core/ui/j;->l:I

    const/4 p2, 0x1

    shl-int/2addr p2, p3

    or-int/2addr p1, p2

    iput p1, p0, Lio/dcloud/common/core/ui/j;->l:I

    iget-object p1, p0, Lio/dcloud/common/core/ui/j;->y:Lio/dcloud/common/core/ui/a;

    .line 76
    invoke-virtual {p1}, Lio/dcloud/common/core/ui/a;->i()Lio/dcloud/common/core/ui/b;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/common/core/ui/j;->x:Lio/dcloud/common/core/ui/b;

    return-void
.end method

.method private b(I)V
    .locals 9

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->e:[F

    if-eqz v0, :cond_0

    .line 45
    array-length v1, v0

    if-gt v1, p1, :cond_2

    :cond_0
    add-int/lit8 p1, p1, 0x1

    .line 46
    new-array v1, p1, [F

    .line 47
    new-array v2, p1, [F

    .line 48
    new-array v3, p1, [F

    .line 49
    new-array v4, p1, [F

    .line 50
    new-array v5, p1, [I

    .line 51
    new-array v6, p1, [I

    .line 52
    new-array p1, p1, [I

    if-eqz v0, :cond_1

    .line 55
    array-length v7, v0

    const/4 v8, 0x0

    invoke-static {v0, v8, v1, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->f:[F

    .line 56
    array-length v7, v0

    invoke-static {v0, v8, v2, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->g:[F

    .line 57
    array-length v7, v0

    invoke-static {v0, v8, v3, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->h:[F

    .line 58
    array-length v7, v0

    invoke-static {v0, v8, v4, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->i:[I

    .line 59
    array-length v7, v0

    invoke-static {v0, v8, v5, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->j:[I

    .line 60
    array-length v7, v0

    invoke-static {v0, v8, v6, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->k:[I

    .line 61
    array-length v7, v0

    invoke-static {v0, v8, p1, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1
    iput-object v1, p0, Lio/dcloud/common/core/ui/j;->e:[F

    iput-object v2, p0, Lio/dcloud/common/core/ui/j;->f:[F

    iput-object v3, p0, Lio/dcloud/common/core/ui/j;->g:[F

    iput-object v4, p0, Lio/dcloud/common/core/ui/j;->h:[F

    iput-object v5, p0, Lio/dcloud/common/core/ui/j;->i:[I

    iput-object v6, p0, Lio/dcloud/common/core/ui/j;->j:[I

    iput-object p1, p0, Lio/dcloud/common/core/ui/j;->k:[I

    :cond_2
    return-void
.end method

.method private b(Landroid/view/MotionEvent;)V
    .locals 6

    .line 77
    invoke-static {p1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerCount(Landroid/view/MotionEvent;)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 79
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v2

    .line 80
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result v3

    .line 81
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getY(Landroid/view/MotionEvent;I)F

    move-result v4

    iget-object v5, p0, Lio/dcloud/common/core/ui/j;->g:[F

    .line 82
    aput v3, v5, v2

    iget-object v3, p0, Lio/dcloud/common/core/ui/j;->h:[F

    .line 83
    aput v4, v3, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private b(IIII)Z
    .locals 10

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    .line 2
    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v2

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    .line 4
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v3

    sub-int/2addr p1, v2

    sub-int/2addr p2, v3

    if-nez p1, :cond_0

    if-nez p2, :cond_0

    iget-object p1, p0, Lio/dcloud/common/core/ui/j;->r:Lcom/dcloud/android/v4/widget/ScrollerCompat;

    .line 10
    invoke-virtual {p1}, Lcom/dcloud/android/v4/widget/ScrollerCompat;->abortAnimation()V

    const/4 p1, 0x0

    .line 11
    invoke-virtual {p0, p1}, Lio/dcloud/common/core/ui/j;->d(I)V

    return p1

    :cond_0
    iget-object v5, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    move-object v4, p0

    move v6, p1

    move v7, p2

    move v8, p3

    move v9, p4

    .line 15
    invoke-direct/range {v4 .. v9}, Lio/dcloud/common/core/ui/j;->a(Landroid/view/View;IIII)I

    move-result v6

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->r:Lcom/dcloud/android/v4/widget/ScrollerCompat;

    move v4, p1

    move v5, p2

    .line 16
    invoke-virtual/range {v1 .. v6}, Lcom/dcloud/android/v4/widget/ScrollerCompat;->startScroll(IIIII)V

    const/4 p1, 0x2

    .line 18
    invoke-virtual {p0, p1}, Lio/dcloud/common/core/ui/j;->d(I)V

    const/4 p1, 0x1

    return p1
.end method

.method private d()V
    .locals 4

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    iget v1, p0, Lio/dcloud/common/core/ui/j;->n:F

    const/16 v2, 0x3e8

    .line 7
    invoke-virtual {v0, v2, v1}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    iget v1, p0, Lio/dcloud/common/core/ui/j;->d:I

    .line 9
    invoke-static {v0, v1}, Landroidx/core/view/VelocityTrackerCompat;->getXVelocity(Landroid/view/VelocityTracker;I)F

    move-result v0

    iget v1, p0, Lio/dcloud/common/core/ui/j;->o:F

    iget v2, p0, Lio/dcloud/common/core/ui/j;->n:F

    .line 10
    invoke-direct {p0, v0, v1, v2}, Lio/dcloud/common/core/ui/j;->a(FFF)F

    move-result v0

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    iget v2, p0, Lio/dcloud/common/core/ui/j;->d:I

    .line 14
    invoke-static {v1, v2}, Landroidx/core/view/VelocityTrackerCompat;->getYVelocity(Landroid/view/VelocityTracker;I)F

    move-result v1

    iget v2, p0, Lio/dcloud/common/core/ui/j;->o:F

    iget v3, p0, Lio/dcloud/common/core/ui/j;->n:F

    .line 15
    invoke-direct {p0, v1, v2, v3}, Lio/dcloud/common/core/ui/j;->a(FFF)F

    move-result v1

    .line 18
    invoke-direct {p0, v0, v1}, Lio/dcloud/common/core/ui/j;->a(FF)V

    return-void
.end method


# virtual methods
.method public a(II)Landroid/view/View;
    .locals 3

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->x:Lio/dcloud/common/core/ui/b;

    if-eqz v0, :cond_0

    .line 490
    invoke-virtual {v0}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->obtainMainView()Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object p1, p0, Lio/dcloud/common/core/ui/j;->x:Lio/dcloud/common/core/ui/b;

    .line 491
    invoke-virtual {p1}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->obtainMainView()Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_0
    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->v:Landroid/view/ViewGroup;

    .line 493
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_2

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->v:Landroid/view/ViewGroup;

    iget-object v2, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 495
    invoke-virtual {v2, v0}, Lio/dcloud/common/core/ui/j$c;->a(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 496
    instance-of v2, v1, Lcom/dcloud/android/widget/AbsoluteLayout;

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v2

    if-lt p1, v2, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v2

    if-ge p1, v2, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v2

    if-lt p2, v2, :cond_1

    .line 497
    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v2

    if-ge p2, v2, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method public a()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lio/dcloud/common/core/ui/j;->d:I

    .line 12
    invoke-direct {p0}, Lio/dcloud/common/core/ui/j;->b()V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    .line 15
    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method public a(Landroid/view/MotionEvent;)V
    .locals 9

    .line 87
    invoke-static {p1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getActionMasked(Landroid/view/MotionEvent;)I

    move-result v0

    .line 88
    invoke-static {p1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getActionIndex(Landroid/view/MotionEvent;)I

    move-result v1

    if-nez v0, :cond_0

    .line 93
    invoke-virtual {p0}, Lio/dcloud/common/core/ui/j;->a()V

    :cond_0
    iget-object v2, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    if-nez v2, :cond_1

    .line 97
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v2

    iput-object v2, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    :cond_1
    iget-object v2, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    .line 99
    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    const/4 v2, 0x0

    if-eqz v0, :cond_14

    const/4 v3, 0x1

    if-eq v0, v3, :cond_12

    const/4 v4, 0x2

    if-eq v0, v4, :cond_b

    const/4 v4, 0x3

    if-eq v0, v4, :cond_9

    const/4 v4, 0x5

    if-eq v0, v4, :cond_7

    const/4 v4, 0x6

    if-eq v0, v4, :cond_2

    goto/16 :goto_6

    .line 197
    :cond_2
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v0

    iget v1, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-ne v1, v3, :cond_6

    iget v1, p0, Lio/dcloud/common/core/ui/j;->d:I

    if-ne v0, v1, :cond_6

    .line 202
    invoke-static {p1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerCount(Landroid/view/MotionEvent;)I

    move-result v1

    :goto_0
    if-ge v2, v1, :cond_5

    .line 204
    invoke-static {p1, v2}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v3

    iget v4, p0, Lio/dcloud/common/core/ui/j;->d:I

    if-ne v3, v4, :cond_3

    goto :goto_1

    .line 210
    :cond_3
    invoke-static {p1, v2}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result v4

    .line 211
    invoke-static {p1, v2}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getY(Landroid/view/MotionEvent;I)F

    move-result v5

    float-to-int v4, v4

    float-to-int v5, v5

    .line 212
    invoke-virtual {p0, v4, v5}, Lio/dcloud/common/core/ui/j;->a(II)Landroid/view/View;

    move-result-object v4

    iget-object v5, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    if-ne v4, v5, :cond_4

    .line 213
    invoke-virtual {p0, v5, v3}, Lio/dcloud/common/core/ui/j;->b(Landroid/view/View;I)Z

    move-result v3

    if-eqz v3, :cond_4

    iget p1, p0, Lio/dcloud/common/core/ui/j;->d:I

    const/4 v1, -0x1

    if-ne p1, v1, :cond_6

    goto :goto_2

    :cond_4
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 222
    :cond_5
    :goto_2
    invoke-direct {p0}, Lio/dcloud/common/core/ui/j;->d()V

    .line 225
    :cond_6
    invoke-direct {p0, v0}, Lio/dcloud/common/core/ui/j;->a(I)V

    goto/16 :goto_6

    .line 226
    :cond_7
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v0

    .line 227
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result v2

    .line 228
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getY(Landroid/view/MotionEvent;I)F

    move-result p1

    .line 230
    invoke-direct {p0, v2, p1, v0}, Lio/dcloud/common/core/ui/j;->b(FFI)V

    iget v1, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-nez v1, :cond_8

    float-to-int v1, v2

    float-to-int p1, p1

    .line 237
    invoke-virtual {p0, v1, p1}, Lio/dcloud/common/core/ui/j;->a(II)Landroid/view/View;

    move-result-object p1

    .line 238
    invoke-virtual {p0, p1, v0}, Lio/dcloud/common/core/ui/j;->b(Landroid/view/View;I)Z

    iget-object p1, p0, Lio/dcloud/common/core/ui/j;->i:[I

    .line 240
    aget p1, p1, v0

    iget v1, p0, Lio/dcloud/common/core/ui/j;->q:I

    and-int/2addr p1, v1

    if-eqz p1, :cond_15

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 242
    invoke-virtual {v1, p1, v0}, Lio/dcloud/common/core/ui/j$c;->b(II)V

    goto/16 :goto_6

    :cond_8
    float-to-int v1, v2

    float-to-int p1, p1

    .line 244
    invoke-virtual {p0, v1, p1}, Lio/dcloud/common/core/ui/j;->c(II)Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    .line 252
    invoke-virtual {p0, p1, v0}, Lio/dcloud/common/core/ui/j;->b(Landroid/view/View;I)Z

    goto/16 :goto_6

    :cond_9
    iget p1, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-ne p1, v3, :cond_a

    const/4 p1, 0x0

    .line 341
    invoke-direct {p0, p1, p1}, Lio/dcloud/common/core/ui/j;->a(FF)V

    .line 343
    :cond_a
    invoke-virtual {p0}, Lio/dcloud/common/core/ui/j;->a()V

    goto/16 :goto_6

    :cond_b
    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->x:Lio/dcloud/common/core/ui/b;

    if-eqz v0, :cond_11

    .line 344
    invoke-virtual {v0}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->obtainMainView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_c

    goto/16 :goto_5

    :cond_c
    iget v0, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-ne v0, v3, :cond_d

    iget v0, p0, Lio/dcloud/common/core/ui/j;->d:I

    .line 348
    invoke-static {p1, v0}, Lcom/dcloud/android/v4/view/MotionEventCompat;->findPointerIndex(Landroid/view/MotionEvent;I)I

    move-result v0

    .line 349
    invoke-static {p1, v0}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result v1

    .line 350
    invoke-static {p1, v0}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getY(Landroid/view/MotionEvent;I)F

    move-result v0

    iget-object v2, p0, Lio/dcloud/common/core/ui/j;->g:[F

    iget v3, p0, Lio/dcloud/common/core/ui/j;->d:I

    .line 351
    aget v2, v2, v3

    sub-float/2addr v1, v2

    float-to-int v1, v1

    iget-object v2, p0, Lio/dcloud/common/core/ui/j;->h:[F

    .line 352
    aget v2, v2, v3

    sub-float/2addr v0, v2

    float-to-int v0, v0

    iget-object v2, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    .line 354
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v2

    add-int/2addr v2, v1

    iget-object v3, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v3

    add-int/2addr v3, v0

    invoke-direct {p0, v2, v3, v1, v0}, Lio/dcloud/common/core/ui/j;->a(IIII)V

    .line 356
    invoke-direct {p0, p1}, Lio/dcloud/common/core/ui/j;->b(Landroid/view/MotionEvent;)V

    goto/16 :goto_6

    .line 359
    :cond_d
    invoke-static {p1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerCount(Landroid/view/MotionEvent;)I

    move-result v0

    :goto_3
    if-ge v2, v0, :cond_10

    .line 361
    invoke-static {p1, v2}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v1

    .line 362
    invoke-static {p1, v2}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result v4

    .line 363
    invoke-static {p1, v2}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getY(Landroid/view/MotionEvent;I)F

    move-result v5

    iget-object v6, p0, Lio/dcloud/common/core/ui/j;->e:[F

    .line 364
    aget v6, v6, v1

    sub-float v6, v4, v6

    iget-object v7, p0, Lio/dcloud/common/core/ui/j;->f:[F

    .line 365
    aget v7, v7, v1

    sub-float v7, v5, v7

    .line 367
    invoke-direct {p0, v6, v7, v1}, Lio/dcloud/common/core/ui/j;->a(FFI)V

    iget v8, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-ne v8, v3, :cond_e

    goto :goto_4

    :cond_e
    float-to-int v4, v4

    float-to-int v5, v5

    .line 373
    invoke-virtual {p0, v4, v5}, Lio/dcloud/common/core/ui/j;->a(II)Landroid/view/View;

    move-result-object v4

    .line 374
    invoke-direct {p0, v4, v6, v7}, Lio/dcloud/common/core/ui/j;->a(Landroid/view/View;FF)Z

    move-result v5

    if-eqz v5, :cond_f

    .line 375
    invoke-virtual {p0, v4, v1}, Lio/dcloud/common/core/ui/j;->b(Landroid/view/View;I)Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_4

    :cond_f
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 379
    :cond_10
    :goto_4
    invoke-direct {p0, p1}, Lio/dcloud/common/core/ui/j;->b(Landroid/view/MotionEvent;)V

    goto :goto_6

    :cond_11
    :goto_5
    return-void

    :cond_12
    iget p1, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-ne p1, v3, :cond_13

    .line 419
    invoke-direct {p0}, Lio/dcloud/common/core/ui/j;->d()V

    .line 421
    :cond_13
    invoke-virtual {p0}, Lio/dcloud/common/core/ui/j;->a()V

    goto :goto_6

    .line 422
    :cond_14
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 423
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 424
    invoke-static {p1, v2}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result p1

    float-to-int v2, v0

    float-to-int v3, v1

    .line 425
    invoke-virtual {p0, v2, v3}, Lio/dcloud/common/core/ui/j;->a(II)Landroid/view/View;

    move-result-object v2

    .line 427
    invoke-direct {p0, v0, v1, p1}, Lio/dcloud/common/core/ui/j;->b(FFI)V

    .line 433
    invoke-virtual {p0, v2, p1}, Lio/dcloud/common/core/ui/j;->b(Landroid/view/View;I)Z

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->i:[I

    .line 435
    aget v0, v0, p1

    iget v1, p0, Lio/dcloud/common/core/ui/j;->q:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_15

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 437
    invoke-virtual {v1, v0, p1}, Lio/dcloud/common/core/ui/j$c;->b(II)V

    :cond_15
    :goto_6
    return-void
.end method

.method public a(Landroid/view/View;I)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->v:Landroid/view/ViewGroup;

    if-ne v0, v1, :cond_0

    iput-object p1, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    iput p2, p0, Lio/dcloud/common/core/ui/j;->d:I

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 8
    invoke-virtual {v0, p1, p2}, Lio/dcloud/common/core/ui/j$c;->a(Landroid/view/View;I)V

    const/4 p1, 0x1

    .line 9
    invoke-virtual {p0, p1}, Lio/dcloud/common/core/ui/j;->d(I)V

    return-void

    .line 10
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "captureChildView: parameter must be a descendant of the SwipeBackHelper\'s tracked parent view ("

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->v:Landroid/view/ViewGroup;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public a(Landroid/view/View;II)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 488
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getLeft()I

    move-result v1

    if-lt p2, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getRight()I

    move-result v1

    if-ge p2, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p2

    if-lt p3, p2, :cond_1

    .line 489
    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    if-ge p3, p1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method public a(Z)Z
    .locals 11

    iget v0, p0, Lio/dcloud/common/core/ui/j;->b:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_5

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->r:Lcom/dcloud/android/v4/widget/ScrollerCompat;

    .line 37
    invoke-virtual {v0}, Lcom/dcloud/android/v4/widget/ScrollerCompat;->computeScrollOffset()Z

    move-result v0

    iget-object v3, p0, Lio/dcloud/common/core/ui/j;->r:Lcom/dcloud/android/v4/widget/ScrollerCompat;

    .line 38
    invoke-virtual {v3}, Lcom/dcloud/android/v4/widget/ScrollerCompat;->getCurrX()I

    move-result v3

    iget-object v4, p0, Lio/dcloud/common/core/ui/j;->r:Lcom/dcloud/android/v4/widget/ScrollerCompat;

    .line 39
    invoke-virtual {v4}, Lcom/dcloud/android/v4/widget/ScrollerCompat;->getCurrY()I

    move-result v10

    iget-object v4, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    .line 40
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v4

    sub-int v8, v3, v4

    iget-object v4, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    .line 41
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v4

    sub-int v9, v10, v4

    if-eqz v8, :cond_0

    iget-object v4, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    .line 44
    invoke-virtual {v4, v8}, Landroid/view/View;->offsetLeftAndRight(I)V

    :cond_0
    if-nez v8, :cond_1

    if-eqz v9, :cond_2

    :cond_1
    iget-object v4, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    iget-object v5, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    move v6, v3

    move v7, v10

    .line 47
    invoke-virtual/range {v4 .. v9}, Lio/dcloud/common/core/ui/j$c;->a(Landroid/view/View;IIII)V

    :cond_2
    if-eqz v0, :cond_3

    iget-object v4, p0, Lio/dcloud/common/core/ui/j;->r:Lcom/dcloud/android/v4/widget/ScrollerCompat;

    .line 50
    invoke-virtual {v4}, Lcom/dcloud/android/v4/widget/ScrollerCompat;->getFinalX()I

    move-result v4

    if-ne v3, v4, :cond_3

    iget-object v3, p0, Lio/dcloud/common/core/ui/j;->r:Lcom/dcloud/android/v4/widget/ScrollerCompat;

    invoke-virtual {v3}, Lcom/dcloud/android/v4/widget/ScrollerCompat;->getFinalY()I

    move-result v3

    if-ne v10, v3, :cond_3

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->r:Lcom/dcloud/android/v4/widget/ScrollerCompat;

    .line 54
    invoke-virtual {v0}, Lcom/dcloud/android/v4/widget/ScrollerCompat;->abortAnimation()V

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->r:Lcom/dcloud/android/v4/widget/ScrollerCompat;

    .line 55
    invoke-virtual {v0}, Lcom/dcloud/android/v4/widget/ScrollerCompat;->isFinished()Z

    move-result v0

    :cond_3
    if-nez v0, :cond_5

    if-eqz p1, :cond_4

    iget-object p1, p0, Lio/dcloud/common/core/ui/j;->v:Landroid/view/ViewGroup;

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->z:Ljava/lang/Runnable;

    .line 60
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 62
    :cond_4
    invoke-virtual {p0, v1}, Lio/dcloud/common/core/ui/j;->d(I)V

    :cond_5
    :goto_0
    iget p1, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-ne p1, v2, :cond_6

    const/4 v1, 0x1

    :cond_6
    return v1
.end method

.method public b(F)V
    .locals 0

    iput p1, p0, Lio/dcloud/common/core/ui/j;->o:F

    return-void
.end method

.method b(Landroid/view/View;I)Z
    .locals 2

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    iget v0, p0, Lio/dcloud/common/core/ui/j;->d:I

    if-ne v0, p2, :cond_0

    return v1

    :cond_0
    if-eqz p1, :cond_1

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 88
    invoke-virtual {v0, p1, p2}, Lio/dcloud/common/core/ui/j$c;->b(Landroid/view/View;I)Z

    move-result v0

    if-eqz v0, :cond_1

    iput p2, p0, Lio/dcloud/common/core/ui/j;->d:I

    .line 90
    invoke-virtual {p0, p1, p2}, Lio/dcloud/common/core/ui/j;->a(Landroid/view/View;I)V

    return v1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public c()I
    .locals 1

    iget v0, p0, Lio/dcloud/common/core/ui/j;->b:I

    return v0
.end method

.method public c(I)Z
    .locals 2

    iget v0, p0, Lio/dcloud/common/core/ui/j;->l:I

    const/4 v1, 0x1

    shl-int p1, v1, p1

    and-int/2addr p1, v0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public c(II)Z
    .locals 1

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    .line 281
    invoke-virtual {p0, v0, p1, p2}, Lio/dcloud/common/core/ui/j;->a(Landroid/view/View;II)Z

    move-result p1

    return p1
.end method

.method public c(Landroid/view/MotionEvent;)Z
    .locals 11

    .line 3
    invoke-static {p1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getActionMasked(Landroid/view/MotionEvent;)I

    move-result v0

    .line 4
    invoke-static {p1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getActionIndex(Landroid/view/MotionEvent;)I

    move-result v1

    if-nez v0, :cond_0

    .line 9
    invoke-virtual {p0}, Lio/dcloud/common/core/ui/j;->a()V

    :cond_0
    iget-object v2, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    if-nez v2, :cond_1

    .line 13
    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v2

    iput-object v2, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    :cond_1
    iget-object v2, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    .line 15
    invoke-virtual {v2, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v0, :cond_10

    if-eq v0, v3, :cond_f

    const/4 v5, 0x6

    if-eq v0, v2, :cond_5

    const/4 v6, 0x3

    if-eq v0, v6, :cond_f

    const/4 v6, 0x5

    if-eq v0, v6, :cond_3

    if-eq v0, v5, :cond_2

    goto/16 :goto_3

    :cond_2
    iput v5, p0, Lio/dcloud/common/core/ui/j;->A:I

    .line 105
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result p1

    .line 106
    invoke-direct {p0, p1}, Lio/dcloud/common/core/ui/j;->a(I)V

    goto/16 :goto_3

    :cond_3
    iput v4, p0, Lio/dcloud/common/core/ui/j;->A:I

    .line 108
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v0

    .line 109
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result v5

    .line 110
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getY(Landroid/view/MotionEvent;I)F

    move-result p1

    .line 111
    invoke-direct {p0, v5, p1, v0}, Lio/dcloud/common/core/ui/j;->b(FFI)V

    iget v1, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-nez v1, :cond_4

    iget-object p1, p0, Lio/dcloud/common/core/ui/j;->i:[I

    .line 115
    aget p1, p1, v0

    iget v1, p0, Lio/dcloud/common/core/ui/j;->q:I

    and-int/2addr p1, v1

    if-eqz p1, :cond_12

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 117
    invoke-virtual {v1, p1, v0}, Lio/dcloud/common/core/ui/j$c;->b(II)V

    goto/16 :goto_3

    :cond_4
    if-ne v1, v2, :cond_12

    float-to-int v1, v5

    float-to-int p1, p1

    .line 121
    invoke-virtual {p0, v1, p1}, Lio/dcloud/common/core/ui/j;->a(II)Landroid/view/View;

    move-result-object p1

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    if-ne p1, v1, :cond_12

    .line 123
    invoke-virtual {p0, p1, v0}, Lio/dcloud/common/core/ui/j;->b(Landroid/view/View;I)Z

    goto/16 :goto_3

    .line 130
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lio/dcloud/common/core/ui/j;->w:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_e

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->x:Lio/dcloud/common/core/ui/b;

    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lio/dcloud/common/adapter/ui/AdaFrameItem;->obtainMainView()Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_6

    goto :goto_2

    :cond_6
    iget v0, p0, Lio/dcloud/common/core/ui/j;->A:I

    if-eqz v0, :cond_7

    if-ne v0, v5, :cond_8

    :cond_7
    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->x:Lio/dcloud/common/core/ui/b;

    .line 134
    invoke-virtual {v0, v1}, Lio/dcloud/common/core/ui/j$c;->a(Lio/dcloud/common/core/ui/b;)Z

    move-result v0

    if-nez v0, :cond_8

    return v4

    :cond_8
    iput v2, p0, Lio/dcloud/common/core/ui/j;->A:I

    .line 141
    invoke-static {p1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerCount(Landroid/view/MotionEvent;)I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_d

    .line 143
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result v2

    .line 144
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getX(Landroid/view/MotionEvent;I)F

    move-result v5

    .line 145
    invoke-static {p1, v1}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getY(Landroid/view/MotionEvent;I)F

    move-result v6

    iget-object v7, p0, Lio/dcloud/common/core/ui/j;->e:[F

    .line 146
    aget v7, v7, v2

    sub-float v7, v5, v7

    iget-object v8, p0, Lio/dcloud/common/core/ui/j;->f:[F

    .line 147
    aget v8, v8, v2

    sub-float v8, v6, v8

    .line 148
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v9

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpg-float v9, v9, v10

    if-gez v9, :cond_9

    return v4

    :cond_9
    const/4 v9, 0x0

    cmpg-float v9, v7, v9

    if-gez v9, :cond_a

    return v4

    .line 155
    :cond_a
    invoke-direct {p0, v7, v8, v2}, Lio/dcloud/common/core/ui/j;->a(FFI)V

    iget v9, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-ne v9, v3, :cond_b

    goto :goto_1

    :cond_b
    float-to-int v5, v5

    float-to-int v6, v6

    .line 160
    invoke-virtual {p0, v5, v6}, Lio/dcloud/common/core/ui/j;->a(II)Landroid/view/View;

    move-result-object v5

    if-eqz v5, :cond_c

    .line 161
    invoke-direct {p0, v5, v7, v8}, Lio/dcloud/common/core/ui/j;->a(Landroid/view/View;FF)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 162
    invoke-virtual {p0, v5, v2}, Lio/dcloud/common/core/ui/j;->b(Landroid/view/View;I)Z

    move-result v2

    if-eqz v2, :cond_c

    goto :goto_1

    :cond_c
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 166
    :cond_d
    :goto_1
    invoke-direct {p0, p1}, Lio/dcloud/common/core/ui/j;->b(Landroid/view/MotionEvent;)V

    goto :goto_3

    :cond_e
    :goto_2
    return v4

    :cond_f
    iput v3, p0, Lio/dcloud/common/core/ui/j;->A:I

    .line 180
    invoke-virtual {p0}, Lio/dcloud/common/core/ui/j;->a()V

    goto :goto_3

    :cond_10
    iput v4, p0, Lio/dcloud/common/core/ui/j;->A:I

    .line 182
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 183
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 184
    invoke-static {p1, v4}, Lcom/dcloud/android/v4/view/MotionEventCompat;->getPointerId(Landroid/view/MotionEvent;I)I

    move-result p1

    .line 185
    invoke-direct {p0, v0, v1, p1}, Lio/dcloud/common/core/ui/j;->b(FFI)V

    float-to-int v0, v0

    float-to-int v1, v1

    .line 187
    invoke-virtual {p0, v0, v1}, Lio/dcloud/common/core/ui/j;->a(II)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    if-ne v0, v1, :cond_11

    iget v1, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-ne v1, v2, :cond_11

    .line 191
    invoke-virtual {p0, v0, p1}, Lio/dcloud/common/core/ui/j;->b(Landroid/view/View;I)Z

    :cond_11
    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->i:[I

    .line 194
    aget v0, v0, p1

    iget v1, p0, Lio/dcloud/common/core/ui/j;->q:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_12

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 196
    invoke-virtual {v1, v0, p1}, Lio/dcloud/common/core/ui/j$c;->b(II)V

    :cond_12
    :goto_3
    iget p1, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-ne p1, v3, :cond_13

    goto :goto_4

    :cond_13
    const/4 v3, 0x0

    :goto_4
    return v3
.end method

.method d(I)V
    .locals 1

    iget v0, p0, Lio/dcloud/common/core/ui/j;->b:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lio/dcloud/common/core/ui/j;->b:I

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->s:Lio/dcloud/common/core/ui/j$c;

    .line 3
    invoke-virtual {v0, p1}, Lio/dcloud/common/core/ui/j$c;->c(I)V

    if-nez p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lio/dcloud/common/core/ui/j;->t:Landroid/view/View;

    :cond_0
    return-void
.end method

.method public d(II)Z
    .locals 1

    .line 6
    invoke-virtual {p0, p2}, Lio/dcloud/common/core/ui/j;->c(I)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->i:[I

    aget p2, v0, p2

    and-int/2addr p1, p2

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public e(I)V
    .locals 0

    iput p1, p0, Lio/dcloud/common/core/ui/j;->p:I

    return-void
.end method

.method public e(II)Z
    .locals 3

    iget-boolean v0, p0, Lio/dcloud/common/core/ui/j;->u:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    iget v1, p0, Lio/dcloud/common/core/ui/j;->d:I

    .line 8
    invoke-static {v0, v1}, Landroidx/core/view/VelocityTrackerCompat;->getXVelocity(Landroid/view/VelocityTracker;I)F

    move-result v0

    float-to-int v0, v0

    iget-object v1, p0, Lio/dcloud/common/core/ui/j;->m:Landroid/view/VelocityTracker;

    iget v2, p0, Lio/dcloud/common/core/ui/j;->d:I

    .line 9
    invoke-static {v1, v2}, Landroidx/core/view/VelocityTrackerCompat;->getYVelocity(Landroid/view/VelocityTracker;I)F

    move-result v1

    float-to-int v1, v1

    .line 10
    invoke-direct {p0, p1, p2, v0, v1}, Lio/dcloud/common/core/ui/j;->b(IIII)Z

    move-result p1

    return p1

    .line 11
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Cannot settleCapturedViewAt outside of a call to Callback#onViewReleased"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public f(I)V
    .locals 0

    iput p1, p0, Lio/dcloud/common/core/ui/j;->q:I

    return-void
.end method

.class public Lcom/amap/api/col/3sl/as;
.super Ljava/lang/Object;
.source "ScaleGestureDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/as$a;
    }
.end annotation


# instance fields
.field private A:I

.field private final a:Landroid/content/Context;

.field private final b:Lcom/amap/api/col/3sl/as$a;

.field private c:Z

.field private d:Landroid/view/MotionEvent;

.field private e:Landroid/view/MotionEvent;

.field private f:F

.field private g:F

.field private h:F

.field private i:F

.field private j:F

.field private k:F

.field private l:F

.field private m:F

.field private n:F

.field private o:F

.field private p:F

.field private q:J

.field private final r:F

.field private s:F

.field private t:F

.field private u:Z

.field private v:Z

.field private w:I

.field private x:I

.field private y:Z

.field private z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3sl/as$a;)V
    .locals 1

    .line 188
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/amap/api/col/3sl/as;->z:I

    iput v0, p0, Lcom/amap/api/col/3sl/as;->A:I

    .line 189
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    iput-object p1, p0, Lcom/amap/api/col/3sl/as;->a:Landroid/content/Context;

    iput-object p2, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 192
    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledEdgeSlop()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/amap/api/col/3sl/as;->r:F

    return-void
.end method

.method private static a(Landroid/view/MotionEvent;I)F
    .locals 2

    if-gez p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-nez p1, :cond_1

    .line 590
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    move-result p0

    return p0

    .line 592
    :cond_1
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    .line 593
    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getX(I)F

    move-result p0

    add-float/2addr p0, v0

    return p0
.end method

.method private a(Landroid/view/MotionEvent;II)I
    .locals 8

    .line 555
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 558
    invoke-virtual {p1, p2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    if-eq v1, p3, :cond_0

    if-eq v1, p2, :cond_0

    iget v2, p0, Lcom/amap/api/col/3sl/as;->r:F

    iget v3, p0, Lcom/amap/api/col/3sl/as;->s:F

    iget v4, p0, Lcom/amap/api/col/3sl/as;->t:F

    .line 568
    invoke-static {p1, v1}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;I)F

    move-result v5

    .line 569
    invoke-static {p1, v1}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;I)F

    move-result v6

    cmpl-float v7, v5, v2

    if-ltz v7, :cond_0

    cmpl-float v2, v6, v2

    if-ltz v2, :cond_0

    cmpg-float v2, v5, v3

    if-gtz v2, :cond_0

    cmpg-float v2, v6, v4

    if-gtz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, -0x1

    :goto_1
    return v1
.end method

.method private static b(Landroid/view/MotionEvent;I)F
    .locals 2

    if-gez p1, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    if-nez p1, :cond_1

    .line 605
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F

    move-result p0

    return p0

    .line 607
    :cond_1
    invoke-virtual {p0}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    invoke-virtual {p0}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    sub-float/2addr v0, v1

    .line 608
    invoke-virtual {p0, p1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p0

    add-float/2addr p0, v0

    return p0
.end method

.method private b(Landroid/view/MotionEvent;)V
    .locals 13

    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->e:Landroid/view/MotionEvent;

    if-eqz v0, :cond_0

    .line 613
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 615
    :cond_0
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/as;->e:Landroid/view/MotionEvent;

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/amap/api/col/3sl/as;->l:F

    iput v0, p0, Lcom/amap/api/col/3sl/as;->m:F

    iput v0, p0, Lcom/amap/api/col/3sl/as;->n:F

    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->d:Landroid/view/MotionEvent;

    iget v1, p0, Lcom/amap/api/col/3sl/as;->w:I

    .line 623
    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    iget v2, p0, Lcom/amap/api/col/3sl/as;->x:I

    .line 624
    invoke-virtual {v0, v2}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v2

    iget v3, p0, Lcom/amap/api/col/3sl/as;->w:I

    .line 625
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v3

    iget v4, p0, Lcom/amap/api/col/3sl/as;->x:I

    .line 626
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v4

    if-ltz v1, :cond_2

    if-ltz v2, :cond_2

    if-ltz v3, :cond_2

    if-gez v4, :cond_1

    goto :goto_0

    .line 637
    :cond_1
    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v5

    .line 638
    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result v6

    .line 639
    invoke-virtual {v0, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v7

    .line 640
    invoke-virtual {v0, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result v8

    .line 641
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v9

    .line 642
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v10

    .line 643
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getX(I)F

    move-result v11

    .line 644
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v12

    sub-float/2addr v7, v5

    sub-float/2addr v8, v6

    sub-float/2addr v11, v9

    sub-float/2addr v12, v10

    iput v7, p0, Lcom/amap/api/col/3sl/as;->h:F

    iput v8, p0, Lcom/amap/api/col/3sl/as;->i:F

    iput v11, p0, Lcom/amap/api/col/3sl/as;->j:F

    iput v12, p0, Lcom/amap/api/col/3sl/as;->k:F

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v11, v11, v5

    add-float/2addr v9, v11

    iput v9, p0, Lcom/amap/api/col/3sl/as;->f:F

    mul-float v12, v12, v5

    add-float/2addr v10, v12

    iput v10, p0, Lcom/amap/api/col/3sl/as;->g:F

    .line 657
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v5

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v7

    sub-long/2addr v5, v7

    iput-wide v5, p0, Lcom/amap/api/col/3sl/as;->q:J

    .line 658
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPressure(I)F

    move-result v3

    .line 659
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getPressure(I)F

    move-result p1

    add-float/2addr v3, p1

    iput v3, p0, Lcom/amap/api/col/3sl/as;->o:F

    .line 660
    invoke-virtual {v0, v1}, Landroid/view/MotionEvent;->getPressure(I)F

    move-result p1

    .line 661
    invoke-virtual {v0, v2}, Landroid/view/MotionEvent;->getPressure(I)F

    move-result v0

    add-float/2addr p1, v0

    iput p1, p0, Lcom/amap/api/col/3sl/as;->p:F

    return-void

    :cond_2
    :goto_0
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/as;->v:Z

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/as;->c:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 632
    invoke-interface {p1, p0}, Lcom/amap/api/col/3sl/as$a;->c(Lcom/amap/api/col/3sl/as;)V

    :cond_3
    return-void
.end method

.method private j()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->d:Landroid/view/MotionEvent;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 666
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/as;->d:Landroid/view/MotionEvent;

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->e:Landroid/view/MotionEvent;

    if-eqz v0, :cond_1

    .line 670
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    iput-object v1, p0, Lcom/amap/api/col/3sl/as;->e:Landroid/view/MotionEvent;

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/as;->u:Z

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/as;->c:Z

    const/4 v1, -0x1

    iput v1, p0, Lcom/amap/api/col/3sl/as;->w:I

    iput v1, p0, Lcom/amap/api/col/3sl/as;->x:I

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/as;->v:Z

    return-void
.end method

.method private k()F
    .locals 2

    iget v0, p0, Lcom/amap/api/col/3sl/as;->l:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/amap/api/col/3sl/as;->j:F

    iget v1, p0, Lcom/amap/api/col/3sl/as;->k:F

    mul-float v0, v0, v0

    mul-float v1, v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    .line 728
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/amap/api/col/3sl/as;->l:F

    :cond_0
    iget v0, p0, Lcom/amap/api/col/3sl/as;->l:F

    return v0
.end method

.method private l()F
    .locals 2

    iget v0, p0, Lcom/amap/api/col/3sl/as;->m:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lcom/amap/api/col/3sl/as;->h:F

    iget v1, p0, Lcom/amap/api/col/3sl/as;->i:F

    mul-float v0, v0, v0

    mul-float v1, v1, v1

    add-float/2addr v0, v1

    float-to-double v0, v0

    .line 763
    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lcom/amap/api/col/3sl/as;->m:F

    :cond_0
    iget v0, p0, Lcom/amap/api/col/3sl/as;->m:F

    return v0
.end method


# virtual methods
.method public final a()Landroid/view/MotionEvent;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->e:Landroid/view/MotionEvent;

    return-object v0
.end method

.method public final a(II)V
    .locals 0

    iput p1, p0, Lcom/amap/api/col/3sl/as;->z:I

    iput p2, p0, Lcom/amap/api/col/3sl/as;->A:I

    return-void
.end method

.method public final a(Landroid/view/MotionEvent;)Z
    .locals 13

    .line 203
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    if-nez v0, :cond_0

    .line 206
    invoke-direct {p0}, Lcom/amap/api/col/3sl/as;->j()V

    :cond_0
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/as;->v:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    goto/16 :goto_f

    :cond_1
    iget-boolean v1, p0, Lcom/amap/api/col/3sl/as;->c:Z

    const/4 v3, 0x6

    const/4 v4, 0x5

    const/4 v5, -0x1

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-nez v1, :cond_22

    if-eqz v0, :cond_21

    if-eq v0, v7, :cond_20

    const/high16 v1, -0x40800000    # -1.0f

    if-eq v0, v6, :cond_16

    if-eq v0, v4, :cond_8

    if-eq v0, v3, :cond_2

    goto/16 :goto_e

    :cond_2
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/as;->u:Z

    if-eqz v0, :cond_31

    .line 370
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 373
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    .line 376
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    if-le v0, v6, :cond_4

    iget v0, p0, Lcom/amap/api/col/3sl/as;->w:I

    if-ne v3, v0, :cond_3

    iget v0, p0, Lcom/amap/api/col/3sl/as;->x:I

    .line 380
    invoke-direct {p0, p1, v0, v1}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;II)I

    move-result v0

    if-ltz v0, :cond_31

    .line 383
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/as;->w:I

    goto/16 :goto_e

    :cond_3
    iget v2, p0, Lcom/amap/api/col/3sl/as;->x:I

    if-ne v3, v2, :cond_31

    .line 386
    invoke-direct {p0, p1, v0, v1}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;II)I

    move-result v0

    if-ltz v0, :cond_31

    .line 389
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/as;->x:I

    goto/16 :goto_e

    :cond_4
    iget v0, p0, Lcom/amap/api/col/3sl/as;->w:I

    if-ne v3, v0, :cond_5

    iget v0, p0, Lcom/amap/api/col/3sl/as;->x:I

    .line 395
    :cond_5
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-gez v0, :cond_7

    iput-boolean v7, p0, Lcom/amap/api/col/3sl/as;->v:Z

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/as;->c:Z

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 401
    invoke-interface {p1, p0}, Lcom/amap/api/col/3sl/as$a;->c(Lcom/amap/api/col/3sl/as;)V

    :cond_6
    return v2

    .line 406
    :cond_7
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3sl/as;->w:I

    iput-boolean v7, p0, Lcom/amap/api/col/3sl/as;->y:Z

    iput v5, p0, Lcom/amap/api/col/3sl/as;->x:I

    .line 410
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3sl/as;->f:F

    .line 411
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/as;->g:F

    goto/16 :goto_e

    :cond_8
    iget v0, p0, Lcom/amap/api/col/3sl/as;->z:I

    if-eqz v0, :cond_a

    iget v3, p0, Lcom/amap/api/col/3sl/as;->A:I

    if-nez v3, :cond_9

    goto :goto_0

    :cond_9
    int-to-float v0, v0

    iget v4, p0, Lcom/amap/api/col/3sl/as;->r:F

    sub-float/2addr v0, v4

    iput v0, p0, Lcom/amap/api/col/3sl/as;->s:F

    int-to-float v0, v3

    sub-float/2addr v0, v4

    iput v0, p0, Lcom/amap/api/col/3sl/as;->t:F

    goto :goto_1

    :cond_a
    :goto_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->a:Landroid/content/Context;

    .line 229
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 230
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 232
    iget v3, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    iget v4, p0, Lcom/amap/api/col/3sl/as;->r:F

    sub-float/2addr v3, v4

    iput v3, p0, Lcom/amap/api/col/3sl/as;->s:F

    .line 233
    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    iget v3, p0, Lcom/amap/api/col/3sl/as;->r:F

    sub-float/2addr v0, v3

    iput v0, p0, Lcom/amap/api/col/3sl/as;->t:F

    :goto_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->d:Landroid/view/MotionEvent;

    if-eqz v0, :cond_b

    .line 240
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 242
    :cond_b
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/as;->d:Landroid/view/MotionEvent;

    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/amap/api/col/3sl/as;->q:J

    .line 248
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    iget v3, p0, Lcom/amap/api/col/3sl/as;->w:I

    .line 249
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v3

    .line 250
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    iput v4, p0, Lcom/amap/api/col/3sl/as;->x:I

    if-ltz v3, :cond_c

    if-ne v3, v0, :cond_e

    :cond_c
    if-ne v3, v0, :cond_d

    goto :goto_2

    :cond_d
    move v5, v4

    .line 253
    :goto_2
    invoke-direct {p0, p1, v5, v3}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;II)I

    move-result v3

    .line 255
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    iput v4, p0, Lcom/amap/api/col/3sl/as;->w:I

    :cond_e
    iput-boolean v2, p0, Lcom/amap/api/col/3sl/as;->y:Z

    .line 268
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;)V

    iget v4, p0, Lcom/amap/api/col/3sl/as;->r:F

    iget v5, p0, Lcom/amap/api/col/3sl/as;->s:F

    iget v6, p0, Lcom/amap/api/col/3sl/as;->t:F

    .line 277
    invoke-static {p1, v3}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;I)F

    move-result v8

    .line 278
    invoke-static {p1, v3}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;I)F

    move-result v9

    .line 279
    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;I)F

    move-result v10

    .line 280
    invoke-static {p1, v0}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;I)F

    move-result v11

    cmpg-float v12, v8, v4

    if-ltz v12, :cond_10

    cmpg-float v12, v9, v4

    if-ltz v12, :cond_10

    cmpl-float v8, v8, v5

    if-gtz v8, :cond_10

    cmpl-float v8, v9, v6

    if-lez v8, :cond_f

    goto :goto_3

    :cond_f
    const/4 v8, 0x0

    goto :goto_4

    :cond_10
    :goto_3
    const/4 v8, 0x1

    :goto_4
    cmpg-float v9, v10, v4

    if-ltz v9, :cond_12

    cmpg-float v4, v11, v4

    if-ltz v4, :cond_12

    cmpl-float v4, v10, v5

    if-gtz v4, :cond_12

    cmpl-float v4, v11, v6

    if-lez v4, :cond_11

    goto :goto_5

    :cond_11
    const/4 v4, 0x0

    goto :goto_6

    :cond_12
    :goto_5
    const/4 v4, 0x1

    :goto_6
    if-eqz v8, :cond_13

    if-eqz v4, :cond_13

    iput v1, p0, Lcom/amap/api/col/3sl/as;->f:F

    iput v1, p0, Lcom/amap/api/col/3sl/as;->g:F

    iput-boolean v7, p0, Lcom/amap/api/col/3sl/as;->u:Z

    goto/16 :goto_e

    :cond_13
    if-eqz v8, :cond_14

    .line 292
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v1

    iput v1, p0, Lcom/amap/api/col/3sl/as;->f:F

    .line 293
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/as;->g:F

    iput-boolean v7, p0, Lcom/amap/api/col/3sl/as;->u:Z

    goto/16 :goto_e

    :cond_14
    if-eqz v4, :cond_15

    .line 296
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/as;->f:F

    .line 297
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/as;->g:F

    iput-boolean v7, p0, Lcom/amap/api/col/3sl/as;->u:Z

    goto/16 :goto_e

    :cond_15
    iput-boolean v2, p0, Lcom/amap/api/col/3sl/as;->u:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 301
    invoke-interface {p1, p0}, Lcom/amap/api/col/3sl/as$a;->b(Lcom/amap/api/col/3sl/as;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/as;->c:Z

    goto/16 :goto_e

    :cond_16
    iget-boolean v0, p0, Lcom/amap/api/col/3sl/as;->u:Z

    if-eqz v0, :cond_31

    iget v0, p0, Lcom/amap/api/col/3sl/as;->r:F

    iget v3, p0, Lcom/amap/api/col/3sl/as;->s:F

    iget v4, p0, Lcom/amap/api/col/3sl/as;->t:F

    iget v5, p0, Lcom/amap/api/col/3sl/as;->w:I

    .line 313
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v5

    iget v6, p0, Lcom/amap/api/col/3sl/as;->x:I

    .line 314
    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v6

    .line 316
    invoke-static {p1, v5}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;I)F

    move-result v8

    .line 317
    invoke-static {p1, v5}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;I)F

    move-result v9

    .line 318
    invoke-static {p1, v6}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;I)F

    move-result v10

    .line 319
    invoke-static {p1, v6}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;I)F

    move-result v11

    cmpg-float v12, v8, v0

    if-ltz v12, :cond_18

    cmpg-float v12, v9, v0

    if-ltz v12, :cond_18

    cmpl-float v8, v8, v3

    if-gtz v8, :cond_18

    cmpl-float v8, v9, v4

    if-lez v8, :cond_17

    goto :goto_7

    :cond_17
    const/4 v8, 0x0

    goto :goto_8

    :cond_18
    :goto_7
    const/4 v8, 0x1

    :goto_8
    cmpg-float v9, v10, v0

    if-ltz v9, :cond_1a

    cmpg-float v0, v11, v0

    if-ltz v0, :cond_1a

    cmpl-float v0, v10, v3

    if-gtz v0, :cond_1a

    cmpl-float v0, v11, v4

    if-lez v0, :cond_19

    goto :goto_9

    :cond_19
    const/4 v0, 0x0

    goto :goto_a

    :cond_1a
    :goto_9
    const/4 v0, 0x1

    :goto_a
    if-eqz v8, :cond_1b

    iget v3, p0, Lcom/amap/api/col/3sl/as;->x:I

    .line 328
    invoke-direct {p0, p1, v3, v5}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;II)I

    move-result v3

    if-ltz v3, :cond_1b

    .line 332
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v4

    iput v4, p0, Lcom/amap/api/col/3sl/as;->w:I

    .line 333
    invoke-static {p1, v3}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;I)F

    .line 334
    invoke-static {p1, v3}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;I)F

    move v5, v3

    const/4 v8, 0x0

    :cond_1b
    if-eqz v0, :cond_1c

    iget v3, p0, Lcom/amap/api/col/3sl/as;->w:I

    .line 341
    invoke-direct {p0, p1, v3, v6}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;II)I

    move-result v3

    if-ltz v3, :cond_1c

    .line 345
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/as;->x:I

    .line 346
    invoke-static {p1, v3}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;I)F

    .line 347
    invoke-static {p1, v3}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;I)F

    move v6, v3

    const/4 v0, 0x0

    :cond_1c
    if-eqz v8, :cond_1d

    if-eqz v0, :cond_1d

    iput v1, p0, Lcom/amap/api/col/3sl/as;->f:F

    iput v1, p0, Lcom/amap/api/col/3sl/as;->g:F

    goto/16 :goto_e

    :cond_1d
    if-eqz v8, :cond_1e

    .line 356
    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/as;->f:F

    .line 357
    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/as;->g:F

    goto/16 :goto_e

    :cond_1e
    if-eqz v0, :cond_1f

    .line 359
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/as;->f:F

    .line 360
    invoke-virtual {p1, v5}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/as;->g:F

    goto/16 :goto_e

    :cond_1f
    iput-boolean v2, p0, Lcom/amap/api/col/3sl/as;->u:Z

    iget-object p1, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 363
    invoke-interface {p1, p0}, Lcom/amap/api/col/3sl/as$a;->b(Lcom/amap/api/col/3sl/as;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/as;->c:Z

    goto/16 :goto_e

    .line 221
    :cond_20
    invoke-direct {p0}, Lcom/amap/api/col/3sl/as;->j()V

    goto/16 :goto_e

    .line 215
    :cond_21
    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/as;->w:I

    iput-boolean v7, p0, Lcom/amap/api/col/3sl/as;->y:Z

    goto/16 :goto_e

    :cond_22
    if-eq v0, v7, :cond_30

    if-eq v0, v6, :cond_2f

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2e

    if-eq v0, v4, :cond_29

    if-eq v0, v3, :cond_23

    goto/16 :goto_e

    .line 457
    :cond_23
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 460
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    .line 463
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v3

    if-le v0, v6, :cond_27

    iget v0, p0, Lcom/amap/api/col/3sl/as;->w:I

    if-ne v3, v0, :cond_25

    iget v0, p0, Lcom/amap/api/col/3sl/as;->x:I

    .line 468
    invoke-direct {p0, p1, v0, v1}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;II)I

    move-result v0

    if-ltz v0, :cond_24

    iget-object v1, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 471
    invoke-interface {v1, p0}, Lcom/amap/api/col/3sl/as$a;->c(Lcom/amap/api/col/3sl/as;)V

    .line 472
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/as;->w:I

    iput-boolean v7, p0, Lcom/amap/api/col/3sl/as;->y:Z

    .line 474
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/as;->d:Landroid/view/MotionEvent;

    .line 475
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 476
    invoke-interface {v0, p0}, Lcom/amap/api/col/3sl/as$a;->b(Lcom/amap/api/col/3sl/as;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/as;->c:Z

    goto :goto_b

    :cond_24
    const/4 v2, 0x1

    goto :goto_b

    :cond_25
    iget v4, p0, Lcom/amap/api/col/3sl/as;->x:I

    if-ne v3, v4, :cond_26

    .line 481
    invoke-direct {p0, p1, v0, v1}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;II)I

    move-result v0

    if-ltz v0, :cond_24

    iget-object v1, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 484
    invoke-interface {v1, p0}, Lcom/amap/api/col/3sl/as$a;->c(Lcom/amap/api/col/3sl/as;)V

    .line 485
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/as;->x:I

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/as;->y:Z

    .line 487
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/as;->d:Landroid/view/MotionEvent;

    .line 488
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 489
    invoke-interface {v0, p0}, Lcom/amap/api/col/3sl/as$a;->b(Lcom/amap/api/col/3sl/as;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/as;->c:Z

    :cond_26
    :goto_b
    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->d:Landroid/view/MotionEvent;

    .line 494
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 495
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/as;->d:Landroid/view/MotionEvent;

    .line 496
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;)V

    if-eqz v2, :cond_31

    .line 503
    :cond_27
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;)V

    iget v0, p0, Lcom/amap/api/col/3sl/as;->w:I

    if-ne v3, v0, :cond_28

    iget v0, p0, Lcom/amap/api/col/3sl/as;->x:I

    .line 508
    :cond_28
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    .line 509
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    iput v2, p0, Lcom/amap/api/col/3sl/as;->f:F

    .line 510
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/amap/api/col/3sl/as;->g:F

    iget-object p1, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 512
    invoke-interface {p1, p0}, Lcom/amap/api/col/3sl/as$a;->c(Lcom/amap/api/col/3sl/as;)V

    .line 513
    invoke-direct {p0}, Lcom/amap/api/col/3sl/as;->j()V

    iput v0, p0, Lcom/amap/api/col/3sl/as;->w:I

    iput-boolean v7, p0, Lcom/amap/api/col/3sl/as;->y:Z

    goto/16 :goto_e

    :cond_29
    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 424
    invoke-interface {v0, p0}, Lcom/amap/api/col/3sl/as$a;->c(Lcom/amap/api/col/3sl/as;)V

    iget v0, p0, Lcom/amap/api/col/3sl/as;->w:I

    iget v1, p0, Lcom/amap/api/col/3sl/as;->x:I

    .line 427
    invoke-direct {p0}, Lcom/amap/api/col/3sl/as;->j()V

    .line 429
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v3

    iput-object v3, p0, Lcom/amap/api/col/3sl/as;->d:Landroid/view/MotionEvent;

    iget-boolean v3, p0, Lcom/amap/api/col/3sl/as;->y:Z

    if-eqz v3, :cond_2a

    goto :goto_c

    :cond_2a
    move v0, v1

    :goto_c
    iput v0, p0, Lcom/amap/api/col/3sl/as;->w:I

    .line 432
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/as;->x:I

    iput-boolean v2, p0, Lcom/amap/api/col/3sl/as;->y:Z

    iget v0, p0, Lcom/amap/api/col/3sl/as;->w:I

    .line 438
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-ltz v0, :cond_2b

    iget v1, p0, Lcom/amap/api/col/3sl/as;->w:I

    iget v2, p0, Lcom/amap/api/col/3sl/as;->x:I

    if-ne v1, v2, :cond_2d

    :cond_2b
    iget v1, p0, Lcom/amap/api/col/3sl/as;->w:I

    iget v2, p0, Lcom/amap/api/col/3sl/as;->x:I

    if-ne v1, v2, :cond_2c

    goto :goto_d

    :cond_2c
    move v5, v2

    .line 445
    :goto_d
    invoke-direct {p0, p1, v5, v0}, Lcom/amap/api/col/3sl/as;->a(Landroid/view/MotionEvent;II)I

    move-result v0

    .line 447
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/amap/api/col/3sl/as;->w:I

    .line 450
    :cond_2d
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 452
    invoke-interface {p1, p0}, Lcom/amap/api/col/3sl/as$a;->b(Lcom/amap/api/col/3sl/as;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/as;->c:Z

    goto :goto_e

    :cond_2e
    iget-object p1, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 521
    invoke-interface {p1, p0}, Lcom/amap/api/col/3sl/as$a;->c(Lcom/amap/api/col/3sl/as;)V

    .line 522
    invoke-direct {p0}, Lcom/amap/api/col/3sl/as;->j()V

    goto :goto_e

    .line 530
    :cond_2f
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/as;->b(Landroid/view/MotionEvent;)V

    iget v0, p0, Lcom/amap/api/col/3sl/as;->o:F

    iget v1, p0, Lcom/amap/api/col/3sl/as;->p:F

    div-float/2addr v0, v1

    const v1, 0x3f2b851f    # 0.67f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_31

    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->b:Lcom/amap/api/col/3sl/as$a;

    .line 536
    invoke-interface {v0, p0}, Lcom/amap/api/col/3sl/as$a;->a(Lcom/amap/api/col/3sl/as;)Z

    move-result v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/amap/api/col/3sl/as;->d:Landroid/view/MotionEvent;

    .line 539
    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    .line 540
    invoke-static {p1}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/as;->d:Landroid/view/MotionEvent;

    goto :goto_e

    .line 526
    :cond_30
    invoke-direct {p0}, Lcom/amap/api/col/3sl/as;->j()V

    :cond_31
    :goto_e
    const/4 v2, 0x1

    :goto_f
    return v2
.end method

.method public final b()F
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/as;->f:F

    return v0
.end method

.method public final c()F
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/as;->g:F

    return v0
.end method

.method public final d()F
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/as;->j:F

    return v0
.end method

.method public final e()F
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/as;->k:F

    return v0
.end method

.method public final f()F
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/as;->h:F

    return v0
.end method

.method public final g()F
    .locals 1

    iget v0, p0, Lcom/amap/api/col/3sl/as;->i:F

    return v0
.end method

.method public final h()F
    .locals 2

    iget v0, p0, Lcom/amap/api/col/3sl/as;->n:F

    const/high16 v1, -0x40800000    # -1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    .line 797
    invoke-direct {p0}, Lcom/amap/api/col/3sl/as;->k()F

    move-result v0

    invoke-direct {p0}, Lcom/amap/api/col/3sl/as;->l()F

    move-result v1

    div-float/2addr v0, v1

    iput v0, p0, Lcom/amap/api/col/3sl/as;->n:F

    :cond_0
    iget v0, p0, Lcom/amap/api/col/3sl/as;->n:F

    return v0
.end method

.method public final i()J
    .locals 2

    iget-wide v0, p0, Lcom/amap/api/col/3sl/as;->q:J

    return-wide v0
.end method

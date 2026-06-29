.class public Lio/dcloud/feature/gallery/imageedit/c/g/b;
.super Ljava/lang/Object;

# interfaces
.implements Lio/dcloud/feature/gallery/imageedit/c/g/a;


# instance fields
.field e:Landroid/graphics/RectF;

.field f:Landroid/graphics/RectF;

.field g:Landroid/graphics/RectF;

.field h:Landroid/graphics/RectF;

.field i:Landroid/graphics/RectF;

.field j:[F

.field k:[F

.field l:[[F

.field private m:Z

.field private n:Z

.field o:Z

.field private p:Z

.field q:Landroid/graphics/Matrix;

.field r:Landroid/graphics/Path;

.field s:Landroid/graphics/Paint;

.field public t:I

.field private u:[F

.field private v:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    .line 4
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->f:Landroid/graphics/RectF;

    .line 6
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->g:Landroid/graphics/RectF;

    .line 11
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->h:Landroid/graphics/RectF;

    .line 13
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->i:Landroid/graphics/RectF;

    const/16 v0, 0x10

    new-array v0, v0, [F

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->j:[F

    const/16 v0, 0x20

    new-array v0, v0, [F

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->k:[F

    const/4 v0, 0x4

    const/4 v1, 0x2

    filled-new-array {v1, v0}, [I

    move-result-object v0

    .line 19
    sget-object v2, Ljava/lang/Float;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[F

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->l:[[F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->m:Z

    const/4 v2, 0x1

    iput-boolean v2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->n:Z

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->o:Z

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->p:Z

    .line 32
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    iput-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->q:Landroid/graphics/Matrix;

    .line 34
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    iput-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->r:Landroid/graphics/Path;

    .line 36
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->s:Landroid/graphics/Paint;

    .line 47
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->s:Landroid/graphics/Paint;

    .line 48
    sget-object v3, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iput v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->t:I

    new-array v1, v1, [F

    fill-array-data v1, :array_0

    iput-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->u:[F

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->v:Z

    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public a()Landroid/graphics/RectF;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->g:Landroid/graphics/RectF;

    return-object v0
.end method

.method public a(FF)Lio/dcloud/feature/gallery/imageedit/c/g/a$a;
    .locals 7

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    const/high16 v1, -0x3dc00000    # -48.0f

    .line 47
    invoke-static {v0, v1, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/g/a$a;->a(Landroid/graphics/RectF;FFF)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    const/high16 v1, 0x42400000    # 48.0f

    .line 48
    invoke-static {v0, v1, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/g/a$a;->a(Landroid/graphics/RectF;FFF)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    const/4 v2, 0x0

    .line 50
    invoke-static {v0, v2, v2}, Lio/dcloud/feature/gallery/imageedit/c/g/a$a;->a(Landroid/graphics/RectF;FF)[F

    move-result-object v0

    const/4 v2, 0x2

    new-array v2, v2, [F

    const/4 v3, 0x0

    aput p1, v2, v3

    const/4 p1, 0x1

    aput p2, v2, p1

    const/4 p2, 0x0

    const/4 v4, 0x0

    .line 52
    :goto_0
    array-length v5, v0

    if-ge p2, v5, :cond_1

    .line 53
    aget v5, v0, p2

    shr-int/lit8 v6, p2, 0x1

    aget v6, v2, v6

    sub-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v5, v5, v1

    if-gez v5, :cond_0

    shl-int v5, p1, p2

    or-int/2addr v4, v5

    :cond_0
    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 58
    :cond_1
    invoke-static {v4}, Lio/dcloud/feature/gallery/imageedit/c/g/a$a;->a(I)Lio/dcloud/feature/gallery/imageedit/c/g/a$a;

    move-result-object p1

    if-eqz p1, :cond_2

    iput-boolean v3, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->p:Z

    :cond_2
    return-object p1

    :cond_3
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(F)V
    .locals 7

    iget-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->p:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->f:Landroid/graphics/RectF;

    .line 6
    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->g:Landroid/graphics/RectF;

    iget v4, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v4, v2

    mul-float v4, v4, p1

    add-float/2addr v2, v4

    iget v4, v1, Landroid/graphics/RectF;->top:F

    iget v5, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v5, v4

    mul-float v5, v5, p1

    add-float/2addr v4, v5

    iget v5, v1, Landroid/graphics/RectF;->right:F

    iget v6, v3, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v5

    mul-float v6, v6, p1

    add-float/2addr v5, v6

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v1

    mul-float v3, v3, p1

    add-float/2addr v1, v3

    invoke-virtual {v0, v2, v4, v5, v1}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_0
    return-void
.end method

.method public a(I)V
    .locals 0

    iput p1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->t:I

    return-void
.end method

.method public a(Landroid/graphics/Canvas;)V
    .locals 9

    iget-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->n:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    new-array v1, v0, [F

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    .line 16
    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/4 v4, 0x1

    aput v2, v1, v4

    const/4 v2, 0x0

    :goto_0
    iget-object v5, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->l:[[F

    .line 17
    array-length v5, v5

    if-ge v2, v5, :cond_2

    const/4 v5, 0x0

    :goto_1
    iget-object v6, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->l:[[F

    .line 18
    aget-object v6, v6, v2

    array-length v7, v6

    if-ge v5, v7, :cond_1

    .line 19
    aget v7, v1, v2

    sget-object v8, Lio/dcloud/feature/gallery/imageedit/c/g/a;->a:[F

    aget v8, v8, v5

    mul-float v7, v7, v8

    aput v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->j:[F

    .line 23
    array-length v5, v2

    if-ge v1, v5, :cond_3

    iget-object v5, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->l:[[F

    and-int/lit8 v6, v1, 0x1

    .line 24
    aget-object v5, v5, v6

    shl-int/lit8 v6, v1, 0x1

    const v7, 0x7362dc98

    ushr-int v6, v7, v6

    and-int/lit8 v6, v6, 0x3

    aget v5, v5, v6

    aput v5, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    :goto_3
    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->k:[F

    .line 27
    array-length v2, v1

    if-ge v3, v2, :cond_4

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->l:[[F

    and-int/lit8 v5, v3, 0x1

    .line 28
    aget-object v2, v2, v5

    const v5, 0xaaff550

    ushr-int/2addr v5, v3

    and-int/2addr v5, v4

    aget v2, v2, v5

    sget-object v5, Lio/dcloud/feature/gallery/imageedit/c/g/a;->c:[F

    sget-object v6, Lio/dcloud/feature/gallery/imageedit/c/g/a;->d:[B

    aget-byte v7, v6, v3

    and-int/lit8 v7, v7, 0x3

    aget v5, v5, v7

    add-float/2addr v2, v5

    sget-object v5, Lio/dcloud/feature/gallery/imageedit/c/g/a;->b:[F

    aget-byte v6, v6, v3

    shr-int/2addr v6, v0

    aget v5, v5, v6

    add-float/2addr v2, v5

    aput v2, v1, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_4
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    .line 32
    iget v1, v0, Landroid/graphics/RectF;->left:F

    iget v0, v0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->s:Landroid/graphics/Paint;

    .line 33
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->s:Landroid/graphics/Paint;

    const v1, -0x7f000001

    .line 34
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->s:Landroid/graphics/Paint;

    const/high16 v1, 0x40400000    # 3.0f

    .line 35
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->j:[F

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->s:Landroid/graphics/Paint;

    .line 36
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawLines([FLandroid/graphics/Paint;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    .line 38
    iget v1, v0, Landroid/graphics/RectF;->left:F

    neg-float v1, v1

    iget v0, v0, Landroid/graphics/RectF;->top:F

    neg-float v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->s:Landroid/graphics/Paint;

    const/4 v1, -0x1

    .line 39
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->s:Landroid/graphics/Paint;

    const/high16 v2, 0x40800000    # 4.0f

    .line 40
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->s:Landroid/graphics/Paint;

    .line 41
    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    .line 43
    iget v2, v0, Landroid/graphics/RectF;->left:F

    iget v0, v0, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->s:Landroid/graphics/Paint;

    .line 44
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->s:Landroid/graphics/Paint;

    const/high16 v1, 0x41200000    # 10.0f

    .line 45
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->k:[F

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->s:Landroid/graphics/Paint;

    .line 46
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawLines([FLandroid/graphics/Paint;)V

    return-void
.end method

.method public a(Landroid/graphics/RectF;F)V
    .locals 4

    .line 1
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->q:Landroid/graphics/Matrix;

    .line 2
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {v1, p2, v2, v3}, Landroid/graphics/Matrix;->setRotate(FFF)V

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->q:Landroid/graphics/Matrix;

    .line 3
    invoke-virtual {p2, v0, p1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 4
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result p1

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result p2

    invoke-virtual {p0, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->c(FF)V

    return-void
.end method

.method public a(Lio/dcloud/feature/gallery/imageedit/c/g/a$a;FF)V
    .locals 7

    iget-boolean v6, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->v:Z

    if-eqz v6, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->g:Landroid/graphics/RectF;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->h:Landroid/graphics/RectF;

    :goto_0
    move-object v1, v0

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    iget-object v5, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->u:[F

    move-object v0, p1

    move v3, p2

    move v4, p3

    .line 61
    invoke-virtual/range {v0 .. v6}, Lio/dcloud/feature/gallery/imageedit/c/g/a$a;->a(Landroid/graphics/RectF;Landroid/graphics/RectF;FF[FZ)V

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->m:Z

    return-void
.end method

.method public b(FF)Landroid/graphics/RectF;
    .locals 2

    .line 6
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 7
    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->offset(FF)V

    return-object v0
.end method

.method public b(Z)V
    .locals 0

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->p:Z

    return-void
.end method

.method public b()Z
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->f:Landroid/graphics/RectF;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    .line 1
    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->g:Landroid/graphics/RectF;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    .line 2
    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->h:Landroid/graphics/RectF;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->g:Landroid/graphics/RectF;

    const/high16 v2, 0x42700000    # 60.0f

    .line 3
    invoke-static {v0, v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/k/b;->a(Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->g:Landroid/graphics/RectF;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->f:Landroid/graphics/RectF;

    .line 4
    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->p:Z

    return v0
.end method

.method c(FF)V
    .locals 4

    const/4 v0, 0x1

    .line 1
    invoke-virtual {p0, v0}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->c(Z)V

    iget-boolean v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->v:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->u:[F

    const/4 v2, 0x0

    .line 3
    aget v2, v1, v2

    div-float v3, p1, v2

    aget v0, v1, v0

    mul-float v3, v3, v0

    cmpl-float v1, v3, p2

    if-lez v1, :cond_0

    div-float p1, p2, v0

    mul-float p1, p1, v2

    goto :goto_0

    :cond_0
    div-float p2, p1, v2

    mul-float p2, p2, v0

    :cond_1
    :goto_0
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    const/4 v1, 0x0

    .line 9
    invoke-virtual {v0, v1, v1, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->h:Landroid/graphics/RectF;

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    const/high16 v0, 0x42700000    # 60.0f

    .line 10
    invoke-static {p1, p2, v0}, Lio/dcloud/feature/gallery/imageedit/c/k/b;->a(Landroid/graphics/RectF;Landroid/graphics/RectF;F)V

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->g:Landroid/graphics/RectF;

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    .line 11
    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    return-void
.end method

.method public c(Z)V
    .locals 0

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->n:Z

    return-void
.end method

.method public c()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->m:Z

    return v0
.end method

.method public d(FF)V
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->i:Landroid/graphics/RectF;

    const/4 v1, 0x0

    .line 1
    invoke-virtual {v0, v1, v1, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->h:Landroid/graphics/RectF;

    iget v2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->t:I

    int-to-float v2, v2

    const v3, 0x3f59999a    # 0.85f

    mul-float p2, p2, v3

    .line 2
    invoke-virtual {v0, v1, v2, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    .line 4
    invoke-virtual {p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->h:Landroid/graphics/RectF;

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    .line 5
    invoke-static {p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/k/b;->a(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->g:Landroid/graphics/RectF;

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e:Landroid/graphics/RectF;

    .line 6
    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    :cond_0
    return-void
.end method

.method public d(Z)V
    .locals 0

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->o:Z

    return-void
.end method

.method public d()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->p:Z

    return v0
.end method

.method public e(FF)V
    .locals 2

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-lez v1, :cond_0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_0

    const/4 v0, 0x2

    new-array v0, v0, [F

    const/4 v1, 0x0

    aput p1, v0, v1

    const/4 p1, 0x1

    aput p2, v0, p1

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->u:[F

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->v:Z

    :cond_0
    return-void
.end method

.method public e()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->v:Z

    return v0
.end method

.method public f()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/g/b;->n:Z

    return v0
.end method

.class public Lio/dcloud/feature/gallery/imageedit/c/a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/feature/gallery/imageedit/c/a$c;,
        Lio/dcloud/feature/gallery/imageedit/c/a$b;
    }
.end annotation


# static fields
.field private static final a:Landroid/graphics/Bitmap;


# instance fields
.field private A:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/dcloud/feature/gallery/imageedit/c/c;",
            ">;"
        }
    .end annotation
.end field

.field private B:Landroid/graphics/Paint;

.field private C:Landroid/graphics/Paint;

.field private D:Landroid/graphics/Paint;

.field private E:Landroid/graphics/Matrix;

.field private F:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/dcloud/feature/gallery/imageedit/c/a$c;",
            ">;"
        }
    .end annotation
.end field

.field private b:Landroid/graphics/Bitmap;

.field private c:Landroid/graphics/Bitmap;

.field private d:Lio/dcloud/feature/gallery/imageedit/c/a$b;

.field private e:Landroid/graphics/RectF;

.field private f:Landroid/graphics/RectF;

.field private g:Landroid/graphics/RectF;

.field private h:Landroid/graphics/RectF;

.field private i:F

.field private j:F

.field private k:F

.field private l:Z

.field private m:Z

.field private n:Lio/dcloud/feature/gallery/imageedit/c/g/a$a;

.field private o:Z

.field private p:Landroid/graphics/Path;

.field private q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

.field private r:Z

.field private s:Lio/dcloud/feature/gallery/imageedit/c/b;

.field private t:Z

.field private u:Landroid/graphics/RectF;

.field private v:Z

.field private w:Z

.field private x:Lio/dcloud/feature/gallery/imageedit/c/j/a;

.field private y:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/dcloud/feature/gallery/imageedit/c/j/a;",
            ">;"
        }
    .end annotation
.end field

.field private z:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lio/dcloud/feature/gallery/imageedit/c/c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/16 v1, 0x64

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sput-object v0, Lio/dcloud/feature/gallery/imageedit/c/a;->a:Landroid/graphics/Bitmap;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 7
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 9
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->g:Landroid/graphics/RectF;

    .line 14
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->h:Landroid/graphics/RectF;

    const/4 v0, 0x0

    iput v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->i:F

    iput v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->j:F

    iput v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->k:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->l:Z

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->m:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->o:Z

    .line 31
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->p:Landroid/graphics/Path;

    .line 36
    new-instance v2, Lio/dcloud/feature/gallery/imageedit/c/g/b;

    invoke-direct {v2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;-><init>()V

    iput-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->r:Z

    .line 43
    sget-object v2, Lio/dcloud/feature/gallery/imageedit/c/b;->a:Lio/dcloud/feature/gallery/imageedit/c/b;

    iput-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 45
    sget-object v3, Lio/dcloud/feature/gallery/imageedit/c/b;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    iput-boolean v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->t:Z

    .line 50
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->u:Landroid/graphics/RectF;

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->v:Z

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->w:Z

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->y:Ljava/util/List;

    .line 75
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->z:Ljava/util/List;

    .line 80
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->A:Ljava/util/List;

    .line 88
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->p:Landroid/graphics/Path;

    .line 101
    sget-object v2, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 104
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->B:Landroid/graphics/Paint;

    .line 105
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->B:Landroid/graphics/Paint;

    const/high16 v1, 0x41600000    # 14.0f

    .line 106
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->B:Landroid/graphics/Paint;

    const/high16 v2, -0x10000

    .line 107
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->B:Landroid/graphics/Paint;

    .line 108
    new-instance v2, Landroid/graphics/CornerPathEffect;

    invoke-direct {v2, v1}, Landroid/graphics/CornerPathEffect;-><init>(F)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->B:Landroid/graphics/Paint;

    .line 109
    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->B:Landroid/graphics/Paint;

    .line 110
    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 462
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->F:Ljava/util/List;

    sget-object v0, Lio/dcloud/feature/gallery/imageedit/c/a;->a:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->b:Landroid/graphics/Bitmap;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v0, v3, :cond_1

    .line 466
    invoke-direct {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->g()V

    :cond_1
    return-void
.end method

.method private a()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->F:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 82
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/gallery/imageedit/c/a$c;

    if-eqz v1, :cond_0

    .line 84
    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/a$c;->a()V

    goto :goto_0

    :cond_1
    return-void
.end method

.method private b(F)V
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 1
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/graphics/Matrix;->setRotate(FFF)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->y:Ljava/util/List;

    .line 2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/gallery/imageedit/c/j/a;

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 3
    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/j/e;->getFrame()Landroid/graphics/RectF;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 4
    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/e;->getRotation()F

    move-result v2

    add-float/2addr v2, p1

    invoke-interface {v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/e;->setRotation(F)V

    .line 5
    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/j/e;->getFrame()Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/e;->getPivotX()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-interface {v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/e;->setX(F)V

    .line 6
    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/j/e;->getFrame()Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/e;->getPivotY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-interface {v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/e;->setY(F)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private b(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    .line 53
    :cond_0
    invoke-interface {p1}, Lio/dcloud/feature/gallery/imageedit/c/j/e;->b()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->y:Ljava/util/List;

    .line 55
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->y:Ljava/util/List;

    .line 56
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->x:Lio/dcloud/feature/gallery/imageedit/c/j/a;

    if-ne v0, p1, :cond_3

    const/4 p1, 0x0

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->x:Lio/dcloud/feature/gallery/imageedit/c/j/a;

    goto :goto_0

    .line 62
    :cond_2
    invoke-interface {p1}, Lio/dcloud/feature/gallery/imageedit/c/j/e;->dismiss()Z

    :cond_3
    :goto_0
    return-void
.end method

.method private c(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->x:Lio/dcloud/feature/gallery/imageedit/c/j/a;

    .line 3
    invoke-direct {p0, v0}, Lio/dcloud/feature/gallery/imageedit/c/a;->b(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V

    .line 5
    invoke-interface {p1}, Lio/dcloud/feature/gallery/imageedit/c/j/e;->b()Z

    move-result v0

    if-eqz v0, :cond_1

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->x:Lio/dcloud/feature/gallery/imageedit/c/j/a;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->y:Ljava/util/List;

    .line 8
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_0

    .line 9
    :cond_1
    invoke-interface {p1}, Lio/dcloud/feature/gallery/imageedit/c/j/e;->a()Z

    :goto_0
    return-void
.end method

.method private c(Z)V
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->t:Z

    if-eq p1, v0, :cond_1

    if-eqz p1, :cond_0

    .line 23
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->d()F

    move-result v0

    neg-float v0, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->f()F

    move-result v0

    :goto_0
    invoke-direct {p0, v0}, Lio/dcloud/feature/gallery/imageedit/c/a;->b(F)V

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->t:Z

    :cond_1
    return-void
.end method

.method private d(FF)V
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->b:Landroid/graphics/Bitmap;

    .line 2
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 3
    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 4
    invoke-virtual {v0, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->d(FF)V

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 6
    invoke-virtual {p1}, Landroid/graphics/RectF;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 10
    :cond_0
    invoke-direct {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->v()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->v:Z

    .line 13
    invoke-direct {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->o()V

    return-void
.end method

.method private g()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->D:Landroid/graphics/Paint;

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->D:Landroid/graphics/Paint;

    const/high16 v1, -0x34000000    # -3.3554432E7f

    .line 3
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->D:Landroid/graphics/Paint;

    .line 4
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :cond_0
    return-void
.end method

.method private l()V
    .locals 6

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->c:Landroid/graphics/Bitmap;

    if-nez v0, :cond_2

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->b:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 5
    sget-object v2, Lio/dcloud/feature/gallery/imageedit/c/b;->c:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v1, v2, :cond_2

    .line 7
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x42800000    # 64.0f

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->b:Landroid/graphics/Bitmap;

    .line 8
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v2, 0x8

    .line 10
    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 11
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->C:Landroid/graphics/Paint;

    const/4 v3, 0x0

    if-nez v2, :cond_1

    .line 15
    new-instance v2, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->C:Landroid/graphics/Paint;

    .line 16
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->C:Landroid/graphics/Paint;

    .line 17
    new-instance v4, Landroid/graphics/PorterDuffXfermode;

    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v4, v5}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    :cond_1
    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->b:Landroid/graphics/Bitmap;

    .line 20
    invoke-static {v2, v0, v1, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->c:Landroid/graphics/Bitmap;

    :cond_2
    :goto_0
    return-void
.end method

.method private n()V
    .locals 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->v:Z

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->u:Landroid/graphics/RectF;

    .line 2
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->u:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {p0, v0, v1}, Lio/dcloud/feature/gallery/imageedit/c/a;->h(FF)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 4
    sget-object v1, Lio/dcloud/feature/gallery/imageedit/c/b;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 5
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->f()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a(Landroid/graphics/RectF;F)V

    :cond_0
    return-void
.end method

.method private o()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 1
    sget-object v1, Lio/dcloud/feature/gallery/imageedit/c/b;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 2
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->f()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a(Landroid/graphics/RectF;F)V

    :cond_0
    return-void
.end method

.method private v()V
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 1
    invoke-virtual {v0}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->u:Landroid/graphics/RectF;

    .line 7
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->u:Landroid/graphics/RectF;

    .line 8
    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v1, v2

    .line 9
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 15
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {v1, v0, v0, v2, v3}, Landroid/graphics/Matrix;->setScale(FFFF)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->u:Landroid/graphics/RectF;

    .line 16
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sub-float/2addr v1, v2

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->u:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 17
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 18
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    return-void
.end method


# virtual methods
.method public a(FF)Lio/dcloud/feature/gallery/imageedit/c/i/a;
    .locals 5

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 49
    invoke-virtual {v0, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->b(FF)Landroid/graphics/RectF;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 51
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->d()F

    move-result v2

    neg-float v2, v2

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/graphics/Matrix;->setRotate(FFF)V

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 52
    invoke-virtual {v1, v2, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 54
    new-instance v1, Lio/dcloud/feature/gallery/imageedit/c/i/a;

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 55
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sub-float/2addr v2, v3

    add-float/2addr p1, v2

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 56
    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    sub-float/2addr v2, v0

    add-float/2addr p2, v2

    .line 57
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e()F

    move-result v0

    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->d()F

    move-result v2

    invoke-direct {v1, p1, p2, v0, v2}, Lio/dcloud/feature/gallery/imageedit/c/i/a;-><init>(FFFF)V

    return-object v1
.end method

.method public a(FFFF)Lio/dcloud/feature/gallery/imageedit/c/i/a;
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 98
    sget-object v1, Lio/dcloud/feature/gallery/imageedit/c/b;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    const/4 v1, 0x0

    .line 99
    invoke-virtual {v0, v1}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->d(Z)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->n:Lio/dcloud/feature/gallery/imageedit/c/g/a$a;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 101
    invoke-virtual {v1, v0, p3, p4}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a(Lio/dcloud/feature/gallery/imageedit/c/g/a$a;FF)V

    .line 103
    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iget-object p4, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 104
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->d()F

    move-result v0

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {p4, v0, v1, v2}, Landroid/graphics/Matrix;->setRotate(FFF)V

    iget-object p4, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 105
    invoke-virtual {p4, p3, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    iget-object p4, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 107
    invoke-virtual {p4, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->b(FF)Landroid/graphics/RectF;

    move-result-object p4

    .line 108
    new-instance v0, Lio/dcloud/feature/gallery/imageedit/c/i/a;

    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e()F

    move-result v1

    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->f()F

    move-result v2

    invoke-direct {v0, p1, p2, v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/i/a;-><init>(FFFF)V

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 109
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    invoke-static {p4, p3, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/k/b;->a(Landroid/graphics/RectF;Landroid/graphics/RectF;FF)Lio/dcloud/feature/gallery/imageedit/c/i/a;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/dcloud/feature/gallery/imageedit/c/i/a;->a(Lio/dcloud/feature/gallery/imageedit/c/i/a;)V

    return-object v0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(F)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 137
    invoke-virtual {v0, p1}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a(F)V

    return-void
.end method

.method public a(FFF)V
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v1, p1, v0

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 115
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const v2, 0x461c4000    # 10000.0f

    cmpl-float v1, v1, v2

    if-gez v1, :cond_1

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 116
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x43fa0000    # 500.0f

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_2

    :cond_1
    sub-float/2addr v0, p1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    add-float/2addr p1, v0

    :cond_2
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 120
    invoke-virtual {v0, p1, p1, p2, p3}, Landroid/graphics/Matrix;->setScale(FFFF)V

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object p3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 121
    invoke-virtual {p2, p3}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object p3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 122
    invoke-virtual {p2, p3}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    iget-object p3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 125
    invoke-virtual {p2, p3}, Landroid/graphics/RectF;->contains(Landroid/graphics/RectF;)Z

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->y:Ljava/util/List;

    .line 130
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lio/dcloud/feature/gallery/imageedit/c/j/a;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 131
    invoke-interface {p3}, Lio/dcloud/feature/gallery/imageedit/c/j/e;->getFrame()Landroid/graphics/RectF;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    .line 132
    invoke-interface {p3}, Lio/dcloud/feature/gallery/imageedit/c/e;->getX()F

    move-result v0

    invoke-interface {p3}, Lio/dcloud/feature/gallery/imageedit/c/e;->getPivotX()F

    move-result v1

    add-float/2addr v0, v1

    .line 133
    invoke-interface {p3}, Lio/dcloud/feature/gallery/imageedit/c/e;->getY()F

    move-result v1

    invoke-interface {p3}, Lio/dcloud/feature/gallery/imageedit/c/e;->getPivotY()F

    move-result v2

    add-float/2addr v1, v2

    .line 134
    invoke-interface {p3, p1}, Lio/dcloud/feature/gallery/imageedit/c/e;->a(F)V

    .line 135
    invoke-interface {p3}, Lio/dcloud/feature/gallery/imageedit/c/e;->getX()F

    move-result v2

    invoke-interface {p3}, Lio/dcloud/feature/gallery/imageedit/c/j/e;->getFrame()Landroid/graphics/RectF;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    add-float/2addr v2, v3

    sub-float/2addr v2, v0

    invoke-interface {p3, v2}, Lio/dcloud/feature/gallery/imageedit/c/e;->setX(F)V

    .line 136
    invoke-interface {p3}, Lio/dcloud/feature/gallery/imageedit/c/e;->getY()F

    move-result v0

    invoke-interface {p3}, Lio/dcloud/feature/gallery/imageedit/c/j/e;->getFrame()Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    add-float/2addr v0, v2

    sub-float/2addr v0, v1

    invoke-interface {p3, v0}, Lio/dcloud/feature/gallery/imageedit/c/e;->setY(F)V

    goto :goto_0

    :cond_3
    return-void
.end method

.method public a(I)V
    .locals 2

    iget v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->j:F

    int-to-float p1, p1

    add-float/2addr v0, p1

    const/high16 p1, 0x42b40000    # 90.0f

    div-float/2addr v0, p1

    .line 110
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    mul-int/lit8 p1, p1, 0x5a

    int-to-float p1, p1

    iput p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->k:F

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 111
    invoke-virtual {p1}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 112
    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 114
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->f()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a(Landroid/graphics/RectF;F)V

    return-void
.end method

.method public a(II)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    if-eqz v0, :cond_0

    int-to-float p1, p1

    int-to-float p2, p2

    .line 155
    invoke-virtual {v0, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->e(FF)V

    :cond_0
    return-void
.end method

.method public a(Landroid/graphics/Bitmap;)V
    .locals 1

    if-eqz p1, :cond_2

    .line 1
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->b:Landroid/graphics/Bitmap;

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->c:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_1

    .line 9
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_1
    const/4 p1, 0x0

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->c:Landroid/graphics/Bitmap;

    .line 13
    invoke-direct {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->l()V

    .line 15
    invoke-direct {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->n()V

    :cond_2
    :goto_0
    return-void
.end method

.method public a(Landroid/graphics/Canvas;)V
    .locals 3

    .line 87
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->h()Z

    move-result v0

    if-nez v0, :cond_1

    .line 88
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 89
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e()F

    move-result v0

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 90
    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 91
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->z:Ljava/util/List;

    .line 92
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/gallery/imageedit/c/c;

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->B:Landroid/graphics/Paint;

    .line 93
    invoke-virtual {v1, p1, v2}, Lio/dcloud/feature/gallery/imageedit/c/c;->a(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 95
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_1
    return-void
.end method

.method public a(Landroid/graphics/Canvas;FF)V
    .locals 0

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 96
    sget-object p3, Lio/dcloud/feature/gallery/imageedit/c/b;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne p2, p3, :cond_0

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 97
    invoke-virtual {p2, p1}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method public a(Landroid/graphics/Canvas;I)V
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->c:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->C:Landroid/graphics/Paint;

    const/4 v3, 0x0

    .line 85
    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 86
    invoke-virtual {p1, p2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public a(Lio/dcloud/feature/gallery/imageedit/c/a$b;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->d:Lio/dcloud/feature/gallery/imageedit/c/a$b;

    return-void
.end method

.method public a(Lio/dcloud/feature/gallery/imageedit/c/a$c;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->F:Ljava/util/List;

    if-nez v0, :cond_0

    .line 78
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->F:Ljava/util/List;

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->F:Ljava/util/List;

    .line 80
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public a(Lio/dcloud/feature/gallery/imageedit/c/b;)V
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->x:Lio/dcloud/feature/gallery/imageedit/c/j/a;

    .line 18
    invoke-direct {p0, v0}, Lio/dcloud/feature/gallery/imageedit/c/a;->b(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V

    .line 20
    sget-object v0, Lio/dcloud/feature/gallery/imageedit/c/b;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne p1, v0, :cond_1

    const/4 v1, 0x1

    .line 21
    invoke-direct {p0, v1}, Lio/dcloud/feature/gallery/imageedit/c/a;->c(Z)V

    :cond_1
    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne p1, v0, :cond_2

    .line 29
    invoke-direct {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->g()V

    .line 32
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->d()F

    move-result p1

    iput p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->i:F

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->h:Landroid/graphics/RectF;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 33
    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 35
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e()F

    move-result p1

    const/high16 v0, 0x3f800000    # 1.0f

    div-float/2addr v0, p1

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 36
    iget v2, v1, Landroid/graphics/RectF;->left:F

    neg-float v2, v2

    iget v1, v1, Landroid/graphics/RectF;->top:F

    neg-float v1, v1

    invoke-virtual {p1, v2, v1}, Landroid/graphics/Matrix;->setTranslate(FF)V

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 37
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Matrix;->postScale(FF)Z

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->h:Landroid/graphics/RectF;

    .line 38
    invoke-virtual {p1, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 41
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->f()F

    move-result v1

    invoke-virtual {p1, v0, v1}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a(Landroid/graphics/RectF;F)V

    goto :goto_0

    .line 44
    :cond_2
    sget-object v0, Lio/dcloud/feature/gallery/imageedit/c/b;->c:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne p1, v0, :cond_3

    .line 45
    invoke-direct {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->l()V

    :cond_3
    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    const/4 v0, 0x0

    .line 48
    invoke-virtual {p1, v0}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a(Z)V

    :goto_0
    return-void
.end method

.method public a(Lio/dcloud/feature/gallery/imageedit/c/c;FF)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    .line 59
    :cond_0
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    div-float/2addr v1, v0

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 61
    invoke-virtual {v0, p2, p3}, Landroid/graphics/Matrix;->setTranslate(FF)V

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 62
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->d()F

    move-result p3

    neg-float p3, p3

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {p2, p3, v0, v2}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object p3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 63
    iget v0, p3, Landroid/graphics/RectF;->left:F

    neg-float v0, v0

    iget p3, p3, Landroid/graphics/RectF;->top:F

    neg-float p3, p3

    invoke-virtual {p2, v0, p3}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 64
    invoke-virtual {p2, v1, v1}, Landroid/graphics/Matrix;->postScale(FF)Z

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 65
    invoke-virtual {p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/c;->a(Landroid/graphics/Matrix;)V

    .line 67
    sget-object p2, Lio/dcloud/feature/gallery/imageedit/c/a$a;->a:[I

    invoke-virtual {p1}, Lio/dcloud/feature/gallery/imageedit/c/c;->b()Lio/dcloud/feature/gallery/imageedit/c/b;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Enum;->ordinal()I

    move-result p3

    aget p2, p2, p3

    const/4 p3, 0x1

    if-eq p2, p3, :cond_2

    const/4 p3, 0x2

    if-eq p2, p3, :cond_1

    goto :goto_0

    .line 73
    :cond_1
    invoke-virtual {p1}, Lio/dcloud/feature/gallery/imageedit/c/c;->d()F

    move-result p2

    mul-float p2, p2, v1

    invoke-virtual {p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/c;->a(F)V

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->A:Ljava/util/List;

    .line 74
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 75
    :cond_2
    invoke-virtual {p1}, Lio/dcloud/feature/gallery/imageedit/c/c;->d()F

    move-result p2

    mul-float p2, p2, v1

    invoke-virtual {p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/c;->a(F)V

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->z:Ljava/util/List;

    .line 76
    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public a(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<S::",
            "Lio/dcloud/feature/gallery/imageedit/c/j/a;",
            ">(TS;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 58
    invoke-direct {p0, p1}, Lio/dcloud/feature/gallery/imageedit/c/a;->c(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V

    :cond_0
    return-void
.end method

.method public a(Z)V
    .locals 1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->m:Z

    const-string p1, "IMGImage"

    const-string v0, "Homing cancel"

    .line 153
    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public a(FFZ)Z
    .locals 1

    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->r:Z

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 139
    sget-object p3, Lio/dcloud/feature/gallery/imageedit/c/b;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    const/4 v0, 0x0

    if-ne p2, p3, :cond_0

    iget-boolean p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->m:Z

    xor-int/2addr p2, p1

    iget-object p3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 144
    invoke-virtual {p3, v0}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->b(Z)V

    iget-object p3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 145
    invoke-virtual {p3, p1}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a(Z)V

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 146
    invoke-virtual {p1, v0}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->c(Z)V

    return p2

    :cond_0
    iget-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->t:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->m:Z

    if-nez p1, :cond_1

    .line 151
    invoke-direct {p0, v0}, Lio/dcloud/feature/gallery/imageedit/c/a;->c(Z)V

    :cond_1
    return v0
.end method

.method public b()Landroid/graphics/RectF;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    return-object v0
.end method

.method public b(FF)Lio/dcloud/feature/gallery/imageedit/c/i/a;
    .locals 7

    .line 8
    new-instance v0, Lio/dcloud/feature/gallery/imageedit/c/i/a;

    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e()F

    move-result v1

    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->f()F

    move-result v2

    invoke-direct {v0, p1, p2, v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/i/a;-><init>(FFFF)V

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 10
    sget-object v2, Lio/dcloud/feature/gallery/imageedit/c/b;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v1, v2, :cond_2

    .line 11
    new-instance v1, Landroid/graphics/RectF;

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    invoke-virtual {v2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a()Landroid/graphics/RectF;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 12
    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->offset(FF)V

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 13
    invoke-virtual {v2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->f()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 15
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 16
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->f()F

    move-result v2

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {p2, v2, v3, v4}, Landroid/graphics/Matrix;->setRotate(FFF)V

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 17
    invoke-virtual {p2, p1, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 19
    invoke-static {v1, p1}, Lio/dcloud/feature/gallery/imageedit/c/k/b;->b(Landroid/graphics/RectF;Landroid/graphics/RectF;)Lio/dcloud/feature/gallery/imageedit/c/i/a;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/dcloud/feature/gallery/imageedit/c/i/a;->a(Lio/dcloud/feature/gallery/imageedit/c/i/a;)V

    goto/16 :goto_0

    .line 21
    :cond_0
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 24
    invoke-virtual {v3}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->d()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 31
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->f()F

    move-result v4

    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->d()F

    move-result v5

    sub-float/2addr v4, v5

    iget-object v5, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    iget-object v6, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    invoke-virtual {v3, v4, v5, v6}, Landroid/graphics/Matrix;->setRotate(FFF)V

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v4, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 32
    invoke-virtual {v4, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->b(FF)Landroid/graphics/RectF;

    move-result-object p1

    invoke-virtual {v3, v2, p1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 34
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    invoke-static {v1, v2, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/k/b;->b(Landroid/graphics/RectF;Landroid/graphics/RectF;FF)Lio/dcloud/feature/gallery/imageedit/c/i/a;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/dcloud/feature/gallery/imageedit/c/i/a;->a(Lio/dcloud/feature/gallery/imageedit/c/i/a;)V

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 38
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->f()F

    move-result p2

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {p1, p2, v3, v4}, Landroid/graphics/Matrix;->setRotate(FFF)V

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 39
    invoke-virtual {p1, v2, p2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 40
    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    invoke-static {v1, v2, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/k/b;->a(Landroid/graphics/RectF;Landroid/graphics/RectF;FF)Lio/dcloud/feature/gallery/imageedit/c/i/a;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/dcloud/feature/gallery/imageedit/c/i/a;->a(Lio/dcloud/feature/gallery/imageedit/c/i/a;)V

    goto :goto_0

    .line 45
    :cond_2
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 46
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->f()F

    move-result v3

    iget-object v4, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget-object v5, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual {v2, v3, v4, v5}, Landroid/graphics/Matrix;->setRotate(FFF)V

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 47
    invoke-virtual {v2, v1, v3}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 49
    new-instance v2, Landroid/graphics/RectF;

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->u:Landroid/graphics/RectF;

    invoke-direct {v2, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 50
    invoke-virtual {v2, p1, p2}, Landroid/graphics/RectF;->offset(FF)V

    iget-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->l:Z

    .line 51
    invoke-static {v2, v1, p1}, Lio/dcloud/feature/gallery/imageedit/c/k/b;->a(Landroid/graphics/RectF;Landroid/graphics/RectF;Z)Lio/dcloud/feature/gallery/imageedit/c/i/a;

    move-result-object p1

    invoke-virtual {v0, p1}, Lio/dcloud/feature/gallery/imageedit/c/i/a;->a(Lio/dcloud/feature/gallery/imageedit/c/i/a;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->l:Z

    :goto_0
    return-object v0
.end method

.method public b(FFF)V
    .locals 1

    .line 76
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e()F

    move-result v0

    div-float/2addr p1, v0

    invoke-virtual {p0, p1, p2, p3}, Lio/dcloud/feature/gallery/imageedit/c/a;->a(FFF)V

    return-void
.end method

.method public b(I)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 79
    invoke-virtual {v0, p1}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a(I)V

    return-void
.end method

.method public b(Landroid/graphics/Canvas;)V
    .locals 3

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 65
    invoke-virtual {v0}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->c()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    :goto_0
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->b:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    const/4 v2, 0x0

    .line 75
    invoke-virtual {p1, v0, v2, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public b(Lio/dcloud/feature/gallery/imageedit/c/a$c;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->F:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 64
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public b(Z)V
    .locals 0

    const/4 p1, 0x0

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->m:Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->r:Z

    return-void
.end method

.method public c(Landroid/graphics/Canvas;)I
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    const/4 v1, 0x0

    const/16 v2, 0x1f

    .line 10
    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->saveLayer(Landroid/graphics/RectF;Landroid/graphics/Paint;I)I

    move-result v0

    .line 12
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->k()Z

    move-result v1

    if-nez v1, :cond_1

    .line 13
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 14
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e()F

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 15
    iget v3, v2, Landroid/graphics/RectF;->left:F

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v3, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 16
    invoke-virtual {p1, v1, v1}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->A:Ljava/util/List;

    .line 17
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lio/dcloud/feature/gallery/imageedit/c/c;

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->B:Landroid/graphics/Paint;

    .line 18
    invoke-virtual {v2, p1, v3}, Lio/dcloud/feature/gallery/imageedit/c/c;->b(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 20
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_1
    return v0
.end method

.method public c()Lio/dcloud/feature/gallery/imageedit/c/b;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    return-object v0
.end method

.method public c(FF)Lio/dcloud/feature/gallery/imageedit/c/i/a;
    .locals 3

    .line 2
    new-instance v0, Lio/dcloud/feature/gallery/imageedit/c/i/a;

    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e()F

    move-result v1

    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->d()F

    move-result v2

    invoke-direct {v0, p1, p2, v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/i/a;-><init>(FFFF)V

    return-object v0
.end method

.method public c(F)V
    .locals 0

    iput p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->j:F

    return-void
.end method

.method public d()F
    .locals 1

    iget v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->j:F

    return v0
.end method

.method public d(F)V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 22
    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    invoke-virtual {p0, p1, v0, v1}, Lio/dcloud/feature/gallery/imageedit/c/a;->b(FFF)V

    return-void
.end method

.method public d(Landroid/graphics/Canvas;)V
    .locals 7

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 14
    sget-object v1, Lio/dcloud/feature/gallery/imageedit/c/b;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v0, v1, :cond_0

    iget-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->o:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->p:Landroid/graphics/Path;

    .line 15
    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->p:Landroid/graphics/Path;

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 16
    iget v2, v0, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x40000000    # 2.0f

    sub-float/2addr v2, v3

    iget v4, v0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v3

    iget v5, v0, Landroid/graphics/RectF;->right:F

    add-float/2addr v5, v3

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    add-float/2addr v0, v3

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    move v3, v4

    move v4, v5

    move v5, v0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->p:Landroid/graphics/Path;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 17
    sget-object v2, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->p:Landroid/graphics/Path;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->D:Landroid/graphics/Paint;

    .line 20
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method public d(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lio/dcloud/feature/gallery/imageedit/c/a;->b(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V

    return-void
.end method

.method public e()F
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 12
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v0, v0, v1

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    return v0
.end method

.method public e(F)V
    .locals 0

    iput p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->k:F

    return-void
.end method

.method public e(FF)V
    .locals 0

    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->o:Z

    .line 9
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->m()Z

    iget-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 10
    invoke-virtual {p2, p1}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->d(Z)V

    return-void
.end method

.method public e(Landroid/graphics/Canvas;)V
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 5
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->d()F

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/graphics/Matrix;->setRotate(FFF)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->g:Landroid/graphics/RectF;

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 6
    invoke-virtual {v2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->c()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->g:Landroid/graphics/RectF;

    .line 7
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    return-void
.end method

.method public e(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->x:Lio/dcloud/feature/gallery/imageedit/c/j/a;

    if-ne v0, p1, :cond_0

    const/4 p1, 0x0

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->x:Lio/dcloud/feature/gallery/imageedit/c/j/a;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->y:Ljava/util/List;

    .line 4
    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :goto_0
    return-void
.end method

.method public f()F
    .locals 1

    iget v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->k:F

    return v0
.end method

.method public f(FF)V
    .locals 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->o:Z

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->x:Lio/dcloud/feature/gallery/imageedit/c/j/a;

    .line 22
    invoke-direct {p0, v1}, Lio/dcloud/feature/gallery/imageedit/c/a;->b(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 23
    sget-object v2, Lio/dcloud/feature/gallery/imageedit/c/b;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 24
    invoke-virtual {v1, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a(FF)Lio/dcloud/feature/gallery/imageedit/c/g/a$a;

    move-result-object p1

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->n:Lio/dcloud/feature/gallery/imageedit/c/g/a$a;

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 25
    invoke-virtual {p1, v0}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->d(Z)V

    goto :goto_0

    .line 26
    :cond_0
    sget-object p1, Lio/dcloud/feature/gallery/imageedit/c/b;->b:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-eq v1, p1, :cond_1

    sget-object p1, Lio/dcloud/feature/gallery/imageedit/c/b;->c:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v1, p1, :cond_2

    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->d:Lio/dcloud/feature/gallery/imageedit/c/a$b;

    if-eqz p1, :cond_2

    .line 28
    invoke-interface {p1}, Lio/dcloud/feature/gallery/imageedit/c/a$b;->b()V

    :cond_2
    :goto_0
    return-void
.end method

.method public f(Landroid/graphics/Canvas;)V
    .locals 7

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->y:Ljava/util/List;

    .line 3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 4
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->y:Ljava/util/List;

    .line 5
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lio/dcloud/feature/gallery/imageedit/c/j/a;

    .line 6
    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/j/e;->b()Z

    move-result v2

    if-nez v2, :cond_1

    .line 7
    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/e;->getX()F

    move-result v2

    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/e;->getPivotX()F

    move-result v3

    add-float/2addr v2, v3

    .line 8
    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/e;->getY()F

    move-result v3

    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/e;->getPivotY()F

    move-result v4

    add-float/2addr v3, v4

    .line 10
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    iget-object v4, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 11
    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/e;->getX()F

    move-result v5

    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/e;->getY()F

    move-result v6

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Matrix;->setTranslate(FF)V

    iget-object v4, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 12
    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/e;->getScale()F

    move-result v5

    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/e;->getScale()F

    move-result v6

    invoke-virtual {v4, v5, v6, v2, v3}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    iget-object v4, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 13
    invoke-interface {v1}, Lio/dcloud/feature/gallery/imageedit/c/e;->getRotation()F

    move-result v5

    invoke-virtual {v4, v5, v2, v3}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 15
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    .line 16
    invoke-interface {v1, p1}, Lio/dcloud/feature/gallery/imageedit/c/j/e;->a(Landroid/graphics/Canvas;)V

    .line 17
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_0

    .line 20
    :cond_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public f(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->x:Lio/dcloud/feature/gallery/imageedit/c/j/a;

    if-eq v0, p1, :cond_0

    .line 2
    invoke-direct {p0, p1}, Lio/dcloud/feature/gallery/imageedit/c/a;->c(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V

    :cond_0
    return-void
.end method

.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    sget-object v0, Lio/dcloud/feature/gallery/imageedit/c/a;->a:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    return-void
.end method

.method public g(FF)V
    .locals 0

    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->s:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 5
    sget-object p2, Lio/dcloud/feature/gallery/imageedit/c/b;->b:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-eq p1, p2, :cond_0

    sget-object p2, Lio/dcloud/feature/gallery/imageedit/c/b;->c:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne p1, p2, :cond_1

    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->d:Lio/dcloud/feature/gallery/imageedit/c/a$b;

    if-eqz p1, :cond_1

    .line 7
    invoke-interface {p1}, Lio/dcloud/feature/gallery/imageedit/c/a$b;->a()V

    :cond_1
    iget-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->n:Lio/dcloud/feature/gallery/imageedit/c/g/a$a;

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->n:Lio/dcloud/feature/gallery/imageedit/c/g/a$a;

    :cond_2
    return-void
.end method

.method public h(FF)V
    .locals 4

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-eqz v1, :cond_2

    cmpl-float v1, p2, v0

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->u:Landroid/graphics/RectF;

    .line 2
    invoke-virtual {v1, v0, v0, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    iget-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->v:Z

    if-nez v0, :cond_1

    .line 5
    invoke-direct {p0, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/a;->d(FF)V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->u:Landroid/graphics/RectF;

    .line 9
    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sub-float/2addr v1, v2

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->u:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v3, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setTranslate(FF)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 10
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 11
    invoke-virtual {v0, v1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    :goto_0
    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 14
    invoke-virtual {v0, p1, p2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->d(FF)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->w:Z

    .line 17
    invoke-direct {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->a()V

    :cond_2
    :goto_1
    return-void
.end method

.method public h()Z
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->z:Ljava/util/List;

    .line 1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public i()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->t:Z

    return v0
.end method

.method public j()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->w:Z

    return v0
.end method

.method public k()Z
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->A:Ljava/util/List;

    .line 1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public m()Z
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    .line 1
    invoke-virtual {v0}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->b()Z

    move-result v0

    return v0
.end method

.method public p()V
    .locals 0

    return-void
.end method

.method public q()V
    .locals 0

    return-void
.end method

.method public r()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->b:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 1
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->b:Landroid/graphics/Bitmap;

    .line 2
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_0
    return-void
.end method

.method public s()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->d()F

    move-result v0

    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->d()F

    move-result v1

    const/high16 v2, 0x43b40000    # 360.0f

    rem-float/2addr v1, v2

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e(F)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 2
    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->q:Lio/dcloud/feature/gallery/imageedit/c/g/b;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    .line 3
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->f()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lio/dcloud/feature/gallery/imageedit/c/g/b;->a(Landroid/graphics/RectF;F)V

    return-void
.end method

.method public t()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->x:Lio/dcloud/feature/gallery/imageedit/c/j/a;

    .line 1
    invoke-direct {p0, v0}, Lio/dcloud/feature/gallery/imageedit/c/a;->b(Lio/dcloud/feature/gallery/imageedit/c/j/a;)V

    return-void
.end method

.method public u()V
    .locals 4

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    .line 1
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e()F

    move-result v1

    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->e:Landroid/graphics/RectF;

    .line 2
    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->E:Landroid/graphics/Matrix;

    iget-object v1, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->f:Landroid/graphics/RectF;

    iget-object v2, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->h:Landroid/graphics/RectF;

    .line 3
    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    .line 4
    invoke-virtual {p0}, Lio/dcloud/feature/gallery/imageedit/c/a;->d()F

    move-result v0

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr v0, v1

    .line 5
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x43340000    # 180.0f

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_0

    .line 6
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    sub-float v0, v1, v0

    .line 8
    :cond_0
    invoke-virtual {p0, v0}, Lio/dcloud/feature/gallery/imageedit/c/a;->c(F)V

    iget v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->i:F

    .line 9
    invoke-virtual {p0, v0}, Lio/dcloud/feature/gallery/imageedit/c/a;->e(F)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->l:Z

    return-void
.end method

.method public w()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->z:Ljava/util/List;

    .line 1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->z:Ljava/util/List;

    .line 2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public x()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->A:Ljava/util/List;

    .line 1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/a;->A:Ljava/util/List;

    .line 2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_0
    return-void
.end method

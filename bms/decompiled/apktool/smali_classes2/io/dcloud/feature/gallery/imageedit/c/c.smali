.class public Lio/dcloud/feature/gallery/imageedit/c/c;
.super Ljava/lang/Object;


# instance fields
.field protected a:Landroid/graphics/Path;

.field private b:I

.field private c:F

.field private d:Lio/dcloud/feature/gallery/imageedit/c/b;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    invoke-direct {p0, v0}, Lio/dcloud/feature/gallery/imageedit/c/c;-><init>(Landroid/graphics/Path;)V

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Path;)V
    .locals 1

    .line 2
    sget-object v0, Lio/dcloud/feature/gallery/imageedit/c/b;->b:Lio/dcloud/feature/gallery/imageedit/c/b;

    invoke-direct {p0, p1, v0}, Lio/dcloud/feature/gallery/imageedit/c/c;-><init>(Landroid/graphics/Path;Lio/dcloud/feature/gallery/imageedit/c/b;)V

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Path;Lio/dcloud/feature/gallery/imageedit/c/b;)V
    .locals 1

    const/high16 v0, -0x10000

    .line 3
    invoke-direct {p0, p1, p2, v0}, Lio/dcloud/feature/gallery/imageedit/c/c;-><init>(Landroid/graphics/Path;Lio/dcloud/feature/gallery/imageedit/c/b;I)V

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Path;Lio/dcloud/feature/gallery/imageedit/c/b;I)V
    .locals 1

    const/high16 v0, 0x42900000    # 72.0f

    .line 4
    invoke-direct {p0, p1, p2, p3, v0}, Lio/dcloud/feature/gallery/imageedit/c/c;-><init>(Landroid/graphics/Path;Lio/dcloud/feature/gallery/imageedit/c/b;IF)V

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Path;Lio/dcloud/feature/gallery/imageedit/c/b;IF)V
    .locals 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, -0x10000

    iput v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->b:I

    const/high16 v0, 0x42900000    # 72.0f

    iput v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->c:F

    .line 10
    sget-object v0, Lio/dcloud/feature/gallery/imageedit/c/b;->b:Lio/dcloud/feature/gallery/imageedit/c/b;

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->a:Landroid/graphics/Path;

    iput-object p2, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    iput p3, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->b:I

    iput p4, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->c:F

    .line 37
    sget-object p3, Lio/dcloud/feature/gallery/imageedit/c/b;->c:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne p2, p3, :cond_0

    .line 38
    sget-object p2, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {p1, p2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    iget v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->b:I

    return v0
.end method

.method public a(F)V
    .locals 0

    iput p1, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->c:F

    return-void
.end method

.method public a(I)V
    .locals 0

    iput p1, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->b:I

    return-void
.end method

.method public a(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 5
    sget-object v1, Lio/dcloud/feature/gallery/imageedit/c/b;->b:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v0, v1, :cond_0

    iget v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->b:I

    .line 6
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->c:F

    .line 7
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->a:Landroid/graphics/Path;

    .line 9
    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method public a(Landroid/graphics/Matrix;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->a:Landroid/graphics/Path;

    .line 10
    invoke-virtual {v0, p1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    return-void
.end method

.method public a(Lio/dcloud/feature/gallery/imageedit/c/b;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    return-void
.end method

.method public b()Lio/dcloud/feature/gallery/imageedit/c/b;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    return-object v0
.end method

.method public b(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .locals 2

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->d:Lio/dcloud/feature/gallery/imageedit/c/b;

    .line 2
    sget-object v1, Lio/dcloud/feature/gallery/imageedit/c/b;->c:Lio/dcloud/feature/gallery/imageedit/c/b;

    if-ne v0, v1, :cond_0

    iget v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->c:F

    .line 3
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->a:Landroid/graphics/Path;

    .line 4
    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method public c()Landroid/graphics/Path;
    .locals 1

    iget-object v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->a:Landroid/graphics/Path;

    return-object v0
.end method

.method public d()F
    .locals 1

    iget v0, p0, Lio/dcloud/feature/gallery/imageedit/c/c;->c:F

    return v0
.end method

.class final Lcom/amap/api/col/3sl/eg$2;
.super Landroid/graphics/drawable/Drawable;
.source "IndoorFloorSwitchView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/eg;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/eg;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/eg;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/eg$2;->a:Lcom/amap/api/col/3sl/eg;

    .line 351
    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    return-void
.end method

.method private a(Landroid/graphics/Canvas;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/eg$2;->a:Lcom/amap/api/col/3sl/eg;

    .line 365
    invoke-static {v0}, Lcom/amap/api/col/3sl/eg;->g(Lcom/amap/api/col/3sl/eg;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    return-void
.end method

.method private b(Landroid/graphics/Canvas;)V
    .locals 5

    .line 372
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 374
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 376
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    const/4 v3, 0x0

    .line 378
    iput v3, v1, Landroid/graphics/Rect;->left:I

    .line 379
    iput v3, v1, Landroid/graphics/Rect;->top:I

    iget-object v4, p0, Lcom/amap/api/col/3sl/eg$2;->a:Lcom/amap/api/col/3sl/eg;

    .line 380
    invoke-static {v4}, Lcom/amap/api/col/3sl/eg;->h(Lcom/amap/api/col/3sl/eg;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    iput v4, v1, Landroid/graphics/Rect;->right:I

    iget-object v4, p0, Lcom/amap/api/col/3sl/eg$2;->a:Lcom/amap/api/col/3sl/eg;

    .line 381
    invoke-static {v4}, Lcom/amap/api/col/3sl/eg;->h(Lcom/amap/api/col/3sl/eg;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    iput v4, v1, Landroid/graphics/Rect;->bottom:I

    .line 383
    iput v3, v2, Landroid/graphics/Rect;->left:I

    iget-object v4, p0, Lcom/amap/api/col/3sl/eg$2;->a:Lcom/amap/api/col/3sl/eg;

    .line 384
    invoke-static {v4}, Lcom/amap/api/col/3sl/eg;->i(Lcom/amap/api/col/3sl/eg;)[I

    move-result-object v4

    aget v3, v4, v3

    iput v3, v2, Landroid/graphics/Rect;->top:I

    iget-object v3, p0, Lcom/amap/api/col/3sl/eg$2;->a:Lcom/amap/api/col/3sl/eg;

    .line 385
    invoke-static {v3}, Lcom/amap/api/col/3sl/eg;->j(Lcom/amap/api/col/3sl/eg;)I

    move-result v3

    iput v3, v2, Landroid/graphics/Rect;->right:I

    iget-object v3, p0, Lcom/amap/api/col/3sl/eg$2;->a:Lcom/amap/api/col/3sl/eg;

    .line 386
    invoke-static {v3}, Lcom/amap/api/col/3sl/eg;->i(Lcom/amap/api/col/3sl/eg;)[I

    move-result-object v3

    const/4 v4, 0x1

    aget v3, v3, v4

    iput v3, v2, Landroid/graphics/Rect;->bottom:I

    iget-object v3, p0, Lcom/amap/api/col/3sl/eg$2;->a:Lcom/amap/api/col/3sl/eg;

    .line 388
    invoke-static {v3}, Lcom/amap/api/col/3sl/eg;->h(Lcom/amap/api/col/3sl/eg;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {p1, v3, v1, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method private c(Landroid/graphics/Canvas;)V
    .locals 3

    .line 396
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    .line 397
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getClipBounds()Landroid/graphics/Rect;

    move-result-object v1

    iget-object v2, p0, Lcom/amap/api/col/3sl/eg$2;->a:Lcom/amap/api/col/3sl/eg;

    .line 398
    invoke-static {v2}, Lcom/amap/api/col/3sl/eg;->k(Lcom/amap/api/col/3sl/eg;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 399
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v2, p0, Lcom/amap/api/col/3sl/eg$2;->a:Lcom/amap/api/col/3sl/eg;

    .line 400
    invoke-static {v2}, Lcom/amap/api/col/3sl/eg;->l(Lcom/amap/api/col/3sl/eg;)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 401
    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 356
    :try_start_0
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/eg$2;->a(Landroid/graphics/Canvas;)V

    .line 357
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/eg$2;->b(Landroid/graphics/Canvas;)V

    .line 358
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/eg$2;->c(Landroid/graphics/Canvas;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method public final getOpacity()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final setAlpha(I)V
    .locals 0

    return-void
.end method

.method public final setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method

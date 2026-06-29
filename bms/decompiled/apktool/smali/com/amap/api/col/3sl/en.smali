.class final Lcom/amap/api/col/3sl/en;
.super Landroid/widget/LinearLayout;
.source "ZoomControllerView.java"


# instance fields
.field private a:Landroid/graphics/Bitmap;

.field private b:Landroid/graphics/Bitmap;

.field private c:Landroid/graphics/Bitmap;

.field private d:Landroid/graphics/Bitmap;

.field private e:Landroid/graphics/Bitmap;

.field private f:Landroid/graphics/Bitmap;

.field private g:Landroid/graphics/Bitmap;

.field private h:Landroid/graphics/Bitmap;

.field private i:Landroid/graphics/Bitmap;

.field private j:Landroid/graphics/Bitmap;

.field private k:Landroid/graphics/Bitmap;

.field private l:Landroid/graphics/Bitmap;

.field private m:Landroid/widget/ImageView;

.field private n:Landroid/widget/ImageView;

.field private o:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V
    .locals 3

    .line 92
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->o:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    :try_start_0
    const-string p2, "zoomin_selected.png"

    .line 97
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/dy;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->g:Landroid/graphics/Bitmap;

    .line 98
    sget v0, Lcom/amap/api/col/3sl/x;->a:F

    invoke-static {p2, v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->a:Landroid/graphics/Bitmap;

    const-string p2, "zoomin_unselected.png"

    .line 99
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/dy;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->h:Landroid/graphics/Bitmap;

    .line 100
    sget v0, Lcom/amap/api/col/3sl/x;->a:F

    .line 101
    invoke-static {p2, v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->b:Landroid/graphics/Bitmap;

    const-string p2, "zoomout_selected.png"

    .line 102
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/dy;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->i:Landroid/graphics/Bitmap;

    .line 103
    sget v0, Lcom/amap/api/col/3sl/x;->a:F

    invoke-static {p2, v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->c:Landroid/graphics/Bitmap;

    const-string p2, "zoomout_unselected.png"

    .line 105
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/dy;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->j:Landroid/graphics/Bitmap;

    .line 106
    sget v0, Lcom/amap/api/col/3sl/x;->a:F

    invoke-static {p2, v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->d:Landroid/graphics/Bitmap;

    const-string p2, "zoomin_pressed.png"

    .line 108
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/dy;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->k:Landroid/graphics/Bitmap;

    .line 109
    sget v0, Lcom/amap/api/col/3sl/x;->a:F

    invoke-static {p2, v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->e:Landroid/graphics/Bitmap;

    const-string p2, "zoomout_pressed.png"

    .line 110
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/dy;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->l:Landroid/graphics/Bitmap;

    .line 111
    sget v0, Lcom/amap/api/col/3sl/x;->a:F

    .line 112
    invoke-static {p2, v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->f:Landroid/graphics/Bitmap;

    .line 114
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->m:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->a:Landroid/graphics/Bitmap;

    .line 115
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p2, p0, Lcom/amap/api/col/3sl/en;->m:Landroid/widget/ImageView;

    const/4 v0, 0x1

    .line 116
    invoke-virtual {p2, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 118
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/amap/api/col/3sl/en;->n:Landroid/widget/ImageView;

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->c:Landroid/graphics/Bitmap;

    .line 119
    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->n:Landroid/widget/ImageView;

    .line 120
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setClickable(Z)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->m:Landroid/widget/ImageView;

    .line 122
    new-instance p2, Lcom/amap/api/col/3sl/en$1;

    invoke-direct {p2, p0}, Lcom/amap/api/col/3sl/en$1;-><init>(Lcom/amap/api/col/3sl/en;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->n:Landroid/widget/ImageView;

    .line 147
    new-instance p2, Lcom/amap/api/col/3sl/en$2;

    invoke-direct {p2, p0}, Lcom/amap/api/col/3sl/en$2;-><init>(Lcom/amap/api/col/3sl/en;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->m:Landroid/widget/ImageView;

    const/4 p2, -0x2

    const/16 v1, 0x14

    const/4 v2, 0x0

    .line 170
    invoke-virtual {p1, v2, v2, v1, p2}, Landroid/widget/ImageView;->setPadding(IIII)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->n:Landroid/widget/ImageView;

    .line 171
    invoke-virtual {p1, v2, v2, v1, v1}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 172
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/en;->setOrientation(I)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->m:Landroid/widget/ImageView;

    .line 174
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/en;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->n:Landroid/widget/ImageView;

    .line 175
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/en;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ZoomControllerView"

    const-string v0, "create"

    .line 179
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 180
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/en;)Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/amap/api/col/3sl/en;->o:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    return-object p0
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/en;)Landroid/graphics/Bitmap;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/amap/api/col/3sl/en;->e:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/en;)Landroid/widget/ImageView;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/amap/api/col/3sl/en;->m:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic d(Lcom/amap/api/col/3sl/en;)Landroid/graphics/Bitmap;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/amap/api/col/3sl/en;->a:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic e(Lcom/amap/api/col/3sl/en;)Landroid/graphics/Bitmap;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/amap/api/col/3sl/en;->f:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic f(Lcom/amap/api/col/3sl/en;)Landroid/widget/ImageView;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/amap/api/col/3sl/en;->n:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic g(Lcom/amap/api/col/3sl/en;)Landroid/graphics/Bitmap;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/amap/api/col/3sl/en;->c:Landroid/graphics/Bitmap;

    return-object p0
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 32
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/en;->removeAllViews()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->a:Landroid/graphics/Bitmap;

    .line 33
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->b:Landroid/graphics/Bitmap;

    .line 34
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->c:Landroid/graphics/Bitmap;

    .line 35
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->d:Landroid/graphics/Bitmap;

    .line 36
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->e:Landroid/graphics/Bitmap;

    .line 37
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->f:Landroid/graphics/Bitmap;

    .line 38
    invoke-static {v0}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->a:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->b:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->c:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->d:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->e:Landroid/graphics/Bitmap;

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->f:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/amap/api/col/3sl/en;->g:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_0

    .line 48
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->g:Landroid/graphics/Bitmap;

    :cond_0
    iget-object v1, p0, Lcom/amap/api/col/3sl/en;->h:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_1

    .line 53
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->h:Landroid/graphics/Bitmap;

    :cond_1
    iget-object v1, p0, Lcom/amap/api/col/3sl/en;->i:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_2

    .line 58
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->i:Landroid/graphics/Bitmap;

    :cond_2
    iget-object v1, p0, Lcom/amap/api/col/3sl/en;->j:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_3

    .line 63
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->g:Landroid/graphics/Bitmap;

    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3sl/en;->k:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_4

    .line 68
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->k:Landroid/graphics/Bitmap;

    :cond_4
    iget-object v1, p0, Lcom/amap/api/col/3sl/en;->l:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_5

    .line 73
    invoke-static {v1}, Lcom/amap/api/col/3sl/dy;->a(Landroid/graphics/Bitmap;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->l:Landroid/graphics/Bitmap;

    :cond_5
    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->m:Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/amap/api/col/3sl/en;->n:Landroid/widget/ImageView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "ZoomControllerView"

    const-string v2, "destory"

    .line 81
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final a(F)V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->o:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 187
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMaxZoomLevel()F

    move-result v0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->o:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 188
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMinZoomLevel()F

    move-result v0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_0

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->m:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->a:Landroid/graphics/Bitmap;

    .line 189
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->n:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->c:Landroid/graphics/Bitmap;

    .line 190
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->o:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 191
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMinZoomLevel()F

    move-result v0

    cmpl-float v0, p1, v0

    if-nez v0, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->n:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->d:Landroid/graphics/Bitmap;

    .line 192
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->m:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->a:Landroid/graphics/Bitmap;

    .line 193
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->o:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    .line 194
    invoke-interface {v0}, Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;->getMaxZoomLevel()F

    move-result v0

    cmpl-float p1, p1, v0

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->m:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->b:Landroid/graphics/Bitmap;

    .line 195
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    iget-object p1, p0, Lcom/amap/api/col/3sl/en;->n:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/amap/api/col/3sl/en;->c:Landroid/graphics/Bitmap;

    .line 196
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ZoomControllerView"

    const-string v1, "setZoomBitmap"

    .line 199
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 200
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final a(I)V
    .locals 2

    .line 206
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/en;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Lcom/amap/api/col/3sl/ei$a;

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    const/16 p1, 0x10

    .line 208
    iput p1, v0, Lcom/amap/api/col/3sl/ei$a;->e:I

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne p1, v1, :cond_1

    const/16 p1, 0x50

    .line 210
    iput p1, v0, Lcom/amap/api/col/3sl/ei$a;->e:I

    .line 212
    :cond_1
    :goto_0
    invoke-virtual {p0, v0}, Lcom/amap/api/col/3sl/en;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "ZoomControllerView"

    const-string v1, "setZoomPosition"

    .line 214
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3sl/jx;->c(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final a(Z)V
    .locals 0

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    .line 221
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/en;->setVisibility(I)V

    return-void

    :cond_0
    const/16 p1, 0x8

    .line 223
    invoke-virtual {p0, p1}, Lcom/amap/api/col/3sl/en;->setVisibility(I)V

    return-void
.end method

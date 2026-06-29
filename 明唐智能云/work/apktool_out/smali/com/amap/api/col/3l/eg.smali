.class public final Lcom/amap/api/col/3l/eg;
.super Landroid/widget/LinearLayout;
.source "LocationView.java"


# instance fields
.field a:Landroid/graphics/Bitmap;

.field b:Landroid/graphics/Bitmap;

.field c:Landroid/graphics/Bitmap;

.field d:Landroid/graphics/Bitmap;

.field e:Landroid/graphics/Bitmap;

.field f:Landroid/graphics/Bitmap;

.field g:Landroid/widget/ImageView;

.field h:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

.field i:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;)V
    .locals 2

    .line 78
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 132
    iput-boolean v0, p0, Lcom/amap/api/col/3l/eg;->i:Z

    .line 79
    iput-object p2, p0, Lcom/amap/api/col/3l/eg;->h:Lcom/autonavi/base/amap/api/mapcore/IAMapDelegate;

    :try_start_0
    const-string p2, "location_selected.png"

    .line 81
    invoke-static {p1, p2}, Lcom/amap/api/col/3l/dx;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3l/eg;->d:Landroid/graphics/Bitmap;

    .line 82
    sget v1, Lcom/amap/api/col/3l/w;->a:F

    invoke-static {p2, v1}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3l/eg;->a:Landroid/graphics/Bitmap;

    const-string p2, "location_pressed.png"

    .line 84
    invoke-static {p1, p2}, Lcom/amap/api/col/3l/dx;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3l/eg;->e:Landroid/graphics/Bitmap;

    .line 85
    sget v1, Lcom/amap/api/col/3l/w;->a:F

    invoke-static {p2, v1}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3l/eg;->b:Landroid/graphics/Bitmap;

    const-string p2, "location_unselected.png"

    .line 88
    invoke-static {p1, p2}, Lcom/amap/api/col/3l/dx;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3l/eg;->f:Landroid/graphics/Bitmap;

    .line 89
    sget v1, Lcom/amap/api/col/3l/w;->a:F

    invoke-static {p2, v1}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/Bitmap;F)Landroid/graphics/Bitmap;

    move-result-object p2

    iput-object p2, p0, Lcom/amap/api/col/3l/eg;->c:Landroid/graphics/Bitmap;

    .line 92
    new-instance p2, Landroid/widget/ImageView;

    invoke-direct {p2, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/amap/api/col/3l/eg;->g:Landroid/widget/ImageView;

    .line 93
    iget-object p1, p0, Lcom/amap/api/col/3l/eg;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p2, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 94
    iget-object p1, p0, Lcom/amap/api/col/3l/eg;->g:Landroid/widget/ImageView;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setClickable(Z)V

    .line 95
    iget-object p1, p0, Lcom/amap/api/col/3l/eg;->g:Landroid/widget/ImageView;

    const/16 p2, 0x14

    invoke-virtual {p1, v0, p2, p2, v0}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 96
    iget-object p1, p0, Lcom/amap/api/col/3l/eg;->g:Landroid/widget/ImageView;

    new-instance p2, Lcom/amap/api/col/3l/eg$1;

    invoke-direct {p2, p0}, Lcom/amap/api/col/3l/eg$1;-><init>(Lcom/amap/api/col/3l/eg;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 125
    iget-object p1, p0, Lcom/amap/api/col/3l/eg;->g:Landroid/widget/ImageView;

    invoke-virtual {p0, p1}, Lcom/amap/api/col/3l/eg;->addView(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "LocationView"

    const-string v0, "create"

    .line 127
    invoke-static {p1, p2, v0}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 38
    :try_start_0
    invoke-virtual {p0}, Lcom/amap/api/col/3l/eg;->removeAllViews()V

    .line 39
    iget-object v0, p0, Lcom/amap/api/col/3l/eg;->a:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    .line 40
    iget-object v0, p0, Lcom/amap/api/col/3l/eg;->a:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/Bitmap;)V

    .line 42
    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3l/eg;->b:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1

    .line 43
    iget-object v0, p0, Lcom/amap/api/col/3l/eg;->b:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/Bitmap;)V

    .line 45
    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3l/eg;->b:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_2

    .line 46
    iget-object v0, p0, Lcom/amap/api/col/3l/eg;->c:Landroid/graphics/Bitmap;

    invoke-static {v0}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/Bitmap;)V

    :cond_2
    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lcom/amap/api/col/3l/eg;->a:Landroid/graphics/Bitmap;

    .line 49
    iput-object v0, p0, Lcom/amap/api/col/3l/eg;->b:Landroid/graphics/Bitmap;

    .line 50
    iput-object v0, p0, Lcom/amap/api/col/3l/eg;->c:Landroid/graphics/Bitmap;

    .line 52
    iget-object v1, p0, Lcom/amap/api/col/3l/eg;->d:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_3

    .line 53
    iget-object v1, p0, Lcom/amap/api/col/3l/eg;->d:Landroid/graphics/Bitmap;

    invoke-static {v1}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/Bitmap;)V

    .line 54
    iput-object v0, p0, Lcom/amap/api/col/3l/eg;->d:Landroid/graphics/Bitmap;

    .line 57
    :cond_3
    iget-object v1, p0, Lcom/amap/api/col/3l/eg;->e:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_4

    .line 58
    iget-object v1, p0, Lcom/amap/api/col/3l/eg;->e:Landroid/graphics/Bitmap;

    invoke-static {v1}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/Bitmap;)V

    .line 59
    iput-object v0, p0, Lcom/amap/api/col/3l/eg;->e:Landroid/graphics/Bitmap;

    .line 62
    :cond_4
    iget-object v1, p0, Lcom/amap/api/col/3l/eg;->f:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_5

    .line 63
    iget-object v1, p0, Lcom/amap/api/col/3l/eg;->f:Landroid/graphics/Bitmap;

    invoke-static {v1}, Lcom/amap/api/col/3l/dx;->a(Landroid/graphics/Bitmap;)V

    .line 64
    iput-object v0, p0, Lcom/amap/api/col/3l/eg;->f:Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_5
    return-void

    :catchall_0
    move-exception v0

    const-string v1, "LocationView"

    const-string v2, "destroy"

    .line 67
    invoke-static {v0, v1, v2}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public final a(Z)V
    .locals 2

    .line 139
    iput-boolean p1, p0, Lcom/amap/api/col/3l/eg;->i:Z

    if-eqz p1, :cond_0

    .line 142
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/eg;->g:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/amap/api/col/3l/eg;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    .line 144
    :cond_0
    iget-object p1, p0, Lcom/amap/api/col/3l/eg;->g:Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/amap/api/col/3l/eg;->c:Landroid/graphics/Bitmap;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 146
    :goto_0
    iget-object p1, p0, Lcom/amap/api/col/3l/eg;->g:Landroid/widget/ImageView;

    invoke-virtual {p1}, Landroid/widget/ImageView;->invalidate()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string v0, "LocationView"

    const-string v1, "showSelect"

    .line 148
    invoke-static {p1, v0, v1}, Lcom/amap/api/col/3l/gy;->b(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    .line 149
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

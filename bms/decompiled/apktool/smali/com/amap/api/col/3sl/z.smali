.class public Lcom/amap/api/col/3sl/z;
.super Landroid/view/TextureView;
.source "GLTextureView.java"

# interfaces
.implements Landroid/view/TextureView$SurfaceTextureListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/z$j;,
        Lcom/amap/api/col/3sl/z$l;,
        Lcom/amap/api/col/3sl/z$i;,
        Lcom/amap/api/col/3sl/z$h;,
        Lcom/amap/api/col/3sl/z$m;,
        Lcom/amap/api/col/3sl/z$b;,
        Lcom/amap/api/col/3sl/z$a;,
        Lcom/amap/api/col/3sl/z$e;,
        Lcom/amap/api/col/3sl/z$d;,
        Lcom/amap/api/col/3sl/z$g;,
        Lcom/amap/api/col/3sl/z$c;,
        Lcom/amap/api/col/3sl/z$f;,
        Lcom/amap/api/col/3sl/z$k;
    }
.end annotation


# static fields
.field private static final a:Lcom/amap/api/col/3sl/z$j;


# instance fields
.field private final b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/amap/api/col/3sl/z;",
            ">;"
        }
    .end annotation
.end field

.field private c:Lcom/amap/api/col/3sl/z$i;

.field private d:Landroid/opengl/GLSurfaceView$Renderer;

.field private e:Z

.field private f:Lcom/amap/api/col/3sl/z$e;

.field private g:Lcom/amap/api/col/3sl/z$f;

.field private h:Lcom/amap/api/col/3sl/z$g;

.field private i:Lcom/amap/api/col/3sl/z$k;

.field private j:I

.field private k:I

.field private l:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1956
    new-instance v0, Lcom/amap/api/col/3sl/z$j;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/z$j;-><init>(B)V

    sput-object v0, Lcom/amap/api/col/3sl/z;->a:Lcom/amap/api/col/3sl/z$j;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 240
    invoke-direct {p0, p1, v0}, Landroid/view/TextureView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 1958
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/z;->b:Ljava/lang/ref/WeakReference;

    .line 241
    invoke-direct {p0}, Lcom/amap/api/col/3sl/z;->a()V

    return-void
.end method

.method static synthetic a(Lcom/amap/api/col/3sl/z;)I
    .locals 0

    .line 177
    iget p0, p0, Lcom/amap/api/col/3sl/z;->k:I

    return p0
.end method

.method private a()V
    .locals 0

    .line 258
    invoke-virtual {p0, p0}, Lcom/amap/api/col/3sl/z;->setSurfaceTextureListener(Landroid/view/TextureView$SurfaceTextureListener;)V

    return-void
.end method

.method static synthetic b(Lcom/amap/api/col/3sl/z;)Lcom/amap/api/col/3sl/z$e;
    .locals 0

    .line 177
    iget-object p0, p0, Lcom/amap/api/col/3sl/z;->f:Lcom/amap/api/col/3sl/z$e;

    return-object p0
.end method

.method static synthetic c(Lcom/amap/api/col/3sl/z;)Lcom/amap/api/col/3sl/z$f;
    .locals 0

    .line 177
    iget-object p0, p0, Lcom/amap/api/col/3sl/z;->g:Lcom/amap/api/col/3sl/z$f;

    return-object p0
.end method

.method static synthetic d(Lcom/amap/api/col/3sl/z;)Lcom/amap/api/col/3sl/z$g;
    .locals 0

    .line 177
    iget-object p0, p0, Lcom/amap/api/col/3sl/z;->h:Lcom/amap/api/col/3sl/z$g;

    return-object p0
.end method

.method static synthetic d()Lcom/amap/api/col/3sl/z$j;
    .locals 1

    sget-object v0, Lcom/amap/api/col/3sl/z;->a:Lcom/amap/api/col/3sl/z$j;

    return-object v0
.end method

.method static synthetic e(Lcom/amap/api/col/3sl/z;)Lcom/amap/api/col/3sl/z$k;
    .locals 0

    .line 177
    iget-object p0, p0, Lcom/amap/api/col/3sl/z;->i:Lcom/amap/api/col/3sl/z$k;

    return-object p0
.end method

.method private e()V
    .locals 2

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    if-nez v0, :cond_0

    return-void

    .line 1837
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "setRenderer has already been called for this instance."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic f(Lcom/amap/api/col/3sl/z;)I
    .locals 0

    .line 177
    iget p0, p0, Lcom/amap/api/col/3sl/z;->j:I

    return p0
.end method

.method private static f()Z
    .locals 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic g(Lcom/amap/api/col/3sl/z;)Z
    .locals 0

    .line 177
    iget-boolean p0, p0, Lcom/amap/api/col/3sl/z;->l:Z

    return p0
.end method

.method static synthetic h(Lcom/amap/api/col/3sl/z;)Landroid/opengl/GLSurfaceView$Renderer;
    .locals 0

    .line 177
    iget-object p0, p0, Lcom/amap/api/col/3sl/z;->d:Landroid/opengl/GLSurfaceView$Renderer;

    return-object p0
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3sl/z$e;)V
    .locals 0

    .line 419
    invoke-direct {p0}, Lcom/amap/api/col/3sl/z;->e()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/z;->f:Lcom/amap/api/col/3sl/z$e;

    return-void
.end method

.method public final a(Lcom/amap/api/col/3sl/z$f;)V
    .locals 0

    .line 388
    invoke-direct {p0}, Lcom/amap/api/col/3sl/z;->e()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/z;->g:Lcom/amap/api/col/3sl/z$f;

    return-void
.end method

.method public b()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    .line 541
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/z$i;->e()V

    return-void
.end method

.method public c()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    .line 551
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/z$i;->f()V

    return-void
.end method

.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    if-eqz v0, :cond_0

    .line 250
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/z$i;->g()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 253
    :cond_0
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 254
    throw v0
.end method

.method public getRenderMode()I
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    .line 531
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/z$i;->a()I

    move-result v0

    return v0
.end method

.method protected onAttachedToWindow()V
    .locals 4

    .line 572
    invoke-super {p0}, Landroid/view/TextureView;->onAttachedToWindow()V

    iget-boolean v0, p0, Lcom/amap/api/col/3sl/z;->e:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->d:Landroid/opengl/GLSurfaceView$Renderer;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 579
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/z$i;->a()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 581
    :goto_0
    new-instance v2, Lcom/amap/api/col/3sl/z$i;

    iget-object v3, p0, Lcom/amap/api/col/3sl/z;->b:Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v3}, Lcom/amap/api/col/3sl/z$i;-><init>(Ljava/lang/ref/WeakReference;)V

    iput-object v2, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    if-eq v0, v1, :cond_1

    .line 583
    invoke-virtual {v2, v0}, Lcom/amap/api/col/3sl/z$i;->a(I)V

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    .line 585
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/z$i;->start()V

    :cond_2
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/z;->e:Z

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    if-eqz v0, :cond_0

    .line 601
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/z$i;->g()V

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/z;->e:Z

    .line 604
    invoke-super {p0}, Landroid/view/TextureView;->onDetachedFromWindow()V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 3

    .line 2014
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/z;->getSurfaceTexture()Landroid/graphics/SurfaceTexture;

    move-result-object v0

    sub-int v1, p4, p2

    sub-int v2, p5, p3

    invoke-virtual {p0, v0, v1, v2}, Lcom/amap/api/col/3sl/z;->onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V

    .line 2016
    invoke-super/range {p0 .. p5}, Landroid/view/TextureView;->onLayout(ZIIII)V

    return-void
.end method

.method public onSurfaceTextureAvailable(Landroid/graphics/SurfaceTexture;II)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    .line 1983
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/z$i;->c()V

    .line 1984
    invoke-static {}, Lcom/amap/api/col/3sl/z;->f()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-static {}, Lcom/amap/api/maps/MapsInitializer;->getTextureSizeChangedInvoked()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    .line 1986
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/z$i;->i()I

    move-result v0

    if-ne v0, p2, :cond_1

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    invoke-virtual {v0}, Lcom/amap/api/col/3sl/z$i;->j()I

    move-result v0

    if-eq v0, p3, :cond_2

    .line 1988
    :cond_1
    invoke-virtual {p0, p1, p2, p3}, Lcom/amap/api/col/3sl/z;->onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V

    :cond_2
    return-void

    .line 1985
    :cond_3
    :goto_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/amap/api/col/3sl/z;->onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V

    return-void
.end method

.method public onSurfaceTextureDestroyed(Landroid/graphics/SurfaceTexture;)Z
    .locals 0

    iget-object p1, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    .line 1996
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/z$i;->d()V

    const/4 p1, 0x1

    return p1
.end method

.method public onSurfaceTextureSizeChanged(Landroid/graphics/SurfaceTexture;II)V
    .locals 0

    iget-object p1, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    .line 2002
    invoke-virtual {p1, p2, p3}, Lcom/amap/api/col/3sl/z$i;->a(II)V

    return-void
.end method

.method public onSurfaceTextureUpdated(Landroid/graphics/SurfaceTexture;)V
    .locals 0

    return-void
.end method

.method public queueEvent(Ljava/lang/Runnable;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    .line 563
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/z$i;->a(Ljava/lang/Runnable;)V

    return-void
.end method

.method public requestRender()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    .line 519
    invoke-virtual {v0}, Lcom/amap/api/col/3sl/z$i;->b()V

    return-void
.end method

.method public setRenderMode(I)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    .line 515
    invoke-virtual {v0, p1}, Lcom/amap/api/col/3sl/z$i;->a(I)V

    return-void
.end method

.method public setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V
    .locals 2

    .line 363
    invoke-direct {p0}, Lcom/amap/api/col/3sl/z;->e()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->f:Lcom/amap/api/col/3sl/z$e;

    if-nez v0, :cond_0

    .line 365
    new-instance v0, Lcom/amap/api/col/3sl/z$m;

    invoke-direct {v0, p0}, Lcom/amap/api/col/3sl/z$m;-><init>(Lcom/amap/api/col/3sl/z;)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/z;->f:Lcom/amap/api/col/3sl/z$e;

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->g:Lcom/amap/api/col/3sl/z$f;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    .line 368
    new-instance v0, Lcom/amap/api/col/3sl/z$c;

    invoke-direct {v0, p0, v1}, Lcom/amap/api/col/3sl/z$c;-><init>(Lcom/amap/api/col/3sl/z;B)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/z;->g:Lcom/amap/api/col/3sl/z$f;

    :cond_1
    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->h:Lcom/amap/api/col/3sl/z$g;

    if-nez v0, :cond_2

    .line 371
    new-instance v0, Lcom/amap/api/col/3sl/z$d;

    invoke-direct {v0, v1}, Lcom/amap/api/col/3sl/z$d;-><init>(B)V

    iput-object v0, p0, Lcom/amap/api/col/3sl/z;->h:Lcom/amap/api/col/3sl/z$g;

    :cond_2
    iput-object p1, p0, Lcom/amap/api/col/3sl/z;->d:Landroid/opengl/GLSurfaceView$Renderer;

    .line 374
    new-instance p1, Lcom/amap/api/col/3sl/z$i;

    iget-object v0, p0, Lcom/amap/api/col/3sl/z;->b:Ljava/lang/ref/WeakReference;

    invoke-direct {p1, v0}, Lcom/amap/api/col/3sl/z$i;-><init>(Ljava/lang/ref/WeakReference;)V

    iput-object p1, p0, Lcom/amap/api/col/3sl/z;->c:Lcom/amap/api/col/3sl/z$i;

    .line 375
    invoke-virtual {p1}, Lcom/amap/api/col/3sl/z$i;->start()V

    return-void
.end method

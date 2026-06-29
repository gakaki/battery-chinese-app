.class public final Lcom/amap/api/col/3sl/aq;
.super Lcom/amap/api/col/3sl/ao;
.source "HoverGestureDetectorAbstract.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/aq$a;
    }
.end annotation


# static fields
.field private static final n:Landroid/graphics/PointF;


# instance fields
.field private final o:Lcom/amap/api/col/3sl/aq$a;

.field private p:Z

.field private q:Landroid/graphics/PointF;

.field private r:Landroid/graphics/PointF;

.field private s:Landroid/graphics/PointF;

.field private t:Landroid/graphics/PointF;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/aq;->n:Landroid/graphics/PointF;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/amap/api/col/3sl/aq$a;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1}, Lcom/amap/api/col/3sl/ao;-><init>(Landroid/content/Context;)V

    .line 47
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/aq;->s:Landroid/graphics/PointF;

    .line 48
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/aq;->t:Landroid/graphics/PointF;

    iput-object p2, p0, Lcom/amap/api/col/3sl/aq;->o:Lcom/amap/api/col/3sl/aq$a;

    return-void
.end method


# virtual methods
.method protected final a()V
    .locals 1

    .line 144
    invoke-super {p0}, Lcom/amap/api/col/3sl/ao;->a()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/amap/api/col/3sl/aq;->p:Z

    return-void
.end method

.method protected final a(ILandroid/view/MotionEvent;)V
    .locals 1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x6

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 106
    :cond_0
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3sl/aq;->a(Landroid/view/MotionEvent;)V

    iget-boolean p1, p0, Lcom/amap/api/col/3sl/aq;->p:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/amap/api/col/3sl/aq;->o:Lcom/amap/api/col/3sl/aq$a;

    .line 109
    invoke-interface {p1, p0}, Lcom/amap/api/col/3sl/aq$a;->c(Lcom/amap/api/col/3sl/aq;)V

    .line 112
    :cond_1
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/aq;->a()V

    return-void

    :cond_2
    iget-boolean p1, p0, Lcom/amap/api/col/3sl/aq;->p:Z

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/amap/api/col/3sl/aq;->o:Lcom/amap/api/col/3sl/aq$a;

    .line 117
    invoke-interface {p1, p0}, Lcom/amap/api/col/3sl/aq$a;->c(Lcom/amap/api/col/3sl/aq;)V

    .line 120
    :cond_3
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/aq;->a()V

    return-void

    .line 124
    :cond_4
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3sl/aq;->a(Landroid/view/MotionEvent;)V

    .line 129
    iget p1, p0, Lcom/amap/api/col/3sl/aq;->i:F

    iget v0, p0, Lcom/amap/api/col/3sl/aq;->j:F

    div-float/2addr p1, v0

    const v0, 0x3f2b851f    # 0.67f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_5

    iget-object p1, p0, Lcom/amap/api/col/3sl/aq;->o:Lcom/amap/api/col/3sl/aq$a;

    .line 130
    invoke-interface {p1, p0}, Lcom/amap/api/col/3sl/aq$a;->a(Lcom/amap/api/col/3sl/aq;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 132
    iget-object p1, p0, Lcom/amap/api/col/3sl/aq;->g:Landroid/view/MotionEvent;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->recycle()V

    .line 133
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/aq;->g:Landroid/view/MotionEvent;

    :cond_5
    :goto_0
    return-void
.end method

.method protected final a(ILandroid/view/MotionEvent;II)V
    .locals 2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 62
    :cond_0
    invoke-virtual {p0}, Lcom/amap/api/col/3sl/aq;->a()V

    .line 63
    invoke-static {p2}, Landroid/view/MotionEvent;->obtain(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object p1

    iput-object p1, p0, Lcom/amap/api/col/3sl/aq;->g:Landroid/view/MotionEvent;

    const-wide/16 v0, 0x0

    .line 64
    iput-wide v0, p0, Lcom/amap/api/col/3sl/aq;->k:J

    .line 66
    invoke-virtual {p0, p2}, Lcom/amap/api/col/3sl/aq;->a(Landroid/view/MotionEvent;)V

    .line 69
    invoke-virtual {p0, p2, p3, p4}, Lcom/amap/api/col/3sl/aq;->a(Landroid/view/MotionEvent;II)Z

    move-result p1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/aq;->p:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/aq;->o:Lcom/amap/api/col/3sl/aq$a;

    .line 72
    invoke-interface {p1, p0}, Lcom/amap/api/col/3sl/aq$a;->b(Lcom/amap/api/col/3sl/aq;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/aq;->f:Z

    return-void

    :cond_1
    iget-boolean p1, p0, Lcom/amap/api/col/3sl/aq;->p:Z

    if-eqz p1, :cond_2

    .line 82
    invoke-virtual {p0, p2, p3, p4}, Lcom/amap/api/col/3sl/aq;->a(Landroid/view/MotionEvent;II)Z

    move-result p1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/aq;->p:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lcom/amap/api/col/3sl/aq;->o:Lcom/amap/api/col/3sl/aq$a;

    .line 85
    invoke-interface {p1, p0}, Lcom/amap/api/col/3sl/aq$a;->b(Lcom/amap/api/col/3sl/aq;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/amap/api/col/3sl/aq;->f:Z

    :cond_2
    :goto_0
    return-void
.end method

.method protected final a(Landroid/view/MotionEvent;)V
    .locals 3

    .line 151
    invoke-super {p0, p1}, Lcom/amap/api/col/3sl/ao;->a(Landroid/view/MotionEvent;)V

    .line 153
    iget-object v0, p0, Lcom/amap/api/col/3sl/aq;->g:Landroid/view/MotionEvent;

    .line 156
    invoke-static {p1}, Lcom/amap/api/col/3sl/aq;->b(Landroid/view/MotionEvent;)Landroid/graphics/PointF;

    move-result-object v1

    iput-object v1, p0, Lcom/amap/api/col/3sl/aq;->q:Landroid/graphics/PointF;

    .line 157
    invoke-static {v0}, Lcom/amap/api/col/3sl/aq;->b(Landroid/view/MotionEvent;)Landroid/graphics/PointF;

    move-result-object v0

    iput-object v0, p0, Lcom/amap/api/col/3sl/aq;->r:Landroid/graphics/PointF;

    .line 161
    iget-object v0, p0, Lcom/amap/api/col/3sl/aq;->g:Landroid/view/MotionEvent;

    invoke-virtual {v0}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    .line 162
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result p1

    if-eq v0, p1, :cond_0

    sget-object p1, Lcom/amap/api/col/3sl/aq;->n:Landroid/graphics/PointF;

    goto :goto_0

    .line 163
    :cond_0
    new-instance p1, Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/amap/api/col/3sl/aq;->q:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/amap/api/col/3sl/aq;->r:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/amap/api/col/3sl/aq;->q:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget-object v2, p0, Lcom/amap/api/col/3sl/aq;->r:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    invoke-direct {p1, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    :goto_0
    iput-object p1, p0, Lcom/amap/api/col/3sl/aq;->t:Landroid/graphics/PointF;

    iget-object p1, p0, Lcom/amap/api/col/3sl/aq;->s:Landroid/graphics/PointF;

    .line 169
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/amap/api/col/3sl/aq;->t:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    add-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->x:F

    iget-object p1, p0, Lcom/amap/api/col/3sl/aq;->s:Landroid/graphics/PointF;

    .line 170
    iget v0, p1, Landroid/graphics/PointF;->y:F

    iget-object v1, p0, Lcom/amap/api/col/3sl/aq;->t:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    add-float/2addr v0, v1

    iput v0, p1, Landroid/graphics/PointF;->y:F

    return-void
.end method

.method public final d()Landroid/graphics/PointF;
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/aq;->t:Landroid/graphics/PointF;

    return-object v0
.end method

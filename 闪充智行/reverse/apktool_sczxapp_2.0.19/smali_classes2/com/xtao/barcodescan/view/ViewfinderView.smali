.class public final Lcom/xtao/barcodescan/view/ViewfinderView;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public OooO:Ljava/lang/String;

.field public final OooO00o:Landroid/graphics/Paint;

.field public final OooO0O0:Landroid/graphics/Paint;

.field public final OooO0OO:Landroid/graphics/Paint;

.field public final OooO0Oo:Landroid/graphics/Paint;

.field public OooO0o:I

.field public OooO0o0:I

.field public OooO0oO:Landroid/graphics/Rect;

.field public OooO0oo:Ljava/lang/String;

.field public OooOO0:I

.field public OooOO0O:I

.field public final OooOO0o:I

.field public final OooOOO:I

.field public OooOOO0:I

.field public final OooOOOO:I

.field public OooOOOo:I

.field public OooOOo:LOooO0o/OooO0O0;

.field public OooOOo0:I

.field public OooOOoo:LOooO0o/OooO0OO;

.field public final OooOo0:Z

.field public OooOo00:Landroid/animation/ValueAnimator;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 5

    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string p1, "#FFFFFF"

    iput-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO:Ljava/lang/String;

    const/16 p1, 0xd

    iput p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0:I

    const/4 p1, 0x0

    iput p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0O:I

    sget-object p1, LOooO0o/OooO0O0;->OooO00o:LOooO0o/OooO0O0;

    iput-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOo:LOooO0o/OooO0O0;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOo0:Z

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO00o:Landroid/graphics/Paint;

    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p1}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0O0:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, p1}, Landroid/graphics/Paint;-><init>(I)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0OO:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0Oo:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    sget v4, Lcom/xtao/barcodescan/R$color;->mn_scan_viewfinder_mask:I

    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    iput v4, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0o0:I

    sget v4, Lcom/xtao/barcodescan/R$color;->mn_scan_viewfinder_laser:I

    invoke-virtual {p1, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    iput p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0o:I

    const-string/jumbo p1, "\u626b\u4e8c\u7ef4\u7801/\u6761\u5f62\u7801"

    iput-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oo:Ljava/lang/String;

    const/4 p1, -0x1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget v4, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0:I

    int-to-float v4, v4

    .line 1
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float v4, v4, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr v4, p1

    float-to-int p1, v4

    int-to-float p1, p1

    .line 2
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget v0, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0o:I

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0o:I

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0o:I

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0o:I

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 3
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x40800000    # 4.0f

    invoke-static {p1, p2}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0o:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1, p2}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOO0:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p1, p2}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOO:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 p2, 0x41600000    # 14.0f

    invoke-static {p1, p2}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOOO:I

    const/16 p1, 0x18

    iput p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOOo:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 4
    :try_start_0
    const-string/jumbo p2, "window"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/WindowManager;

    new-instance p2, Landroid/util/DisplayMetrics;

    invoke-direct {p2}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public final OooO00o()V
    .locals 1

    iget-object v0, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOo00:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    iget-object v0, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOo00:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    iget-object v0, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOo00:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->end()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOo00:Landroid/animation/ValueAnimator;

    :cond_0
    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 23

    move-object/from16 v0, p0

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v7

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v8

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {v1, v2}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result v9

    int-to-float v4, v7

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOoo:LOooO0o/OooO0OO;

    .line 1
    iget v2, v1, LOooO0o/OooO0OO;->OooOOo0:F

    float-to-double v2, v2

    const-wide v5, 0x3feccccccccccccdL    # 0.9

    cmpl-double v10, v2, v5

    if-lez v10, :cond_0

    const v2, 0x3f666666    # 0.9f

    .line 2
    iput v2, v1, LOooO0o/OooO0OO;->OooOOo0:F

    :cond_0
    iget v2, v1, LOooO0o/OooO0OO;->OooOOo0:F

    float-to-double v2, v2

    const-wide/high16 v5, 0x3fe0000000000000L    # 0.5

    cmpg-double v10, v2, v5

    if-gez v10, :cond_1

    const/high16 v2, 0x3f000000    # 0.5f

    iput v2, v1, LOooO0o/OooO0OO;->OooOOo0:F

    :cond_1
    iget v2, v1, LOooO0o/OooO0OO;->OooOOo0:F

    mul-float v2, v2, v4

    float-to-int v2, v2

    if-eqz v1, :cond_2

    .line 3
    iget-boolean v1, v1, LOooO0o/OooO0OO;->OooOOOO:Z

    if-eqz v1, :cond_2

    mul-int/lit8 v1, v7, 0x9

    .line 4
    div-int/lit8 v2, v1, 0xa

    :cond_2
    sub-int v1, v7, v2

    const/4 v10, 0x2

    div-int/2addr v1, v10

    sub-int v3, v8, v2

    div-int/2addr v3, v10

    new-instance v5, Landroid/graphics/Rect;

    add-int v6, v1, v2

    add-int/2addr v2, v3

    invoke-direct {v5, v1, v3, v6, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v5, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v1, v5, Landroid/graphics/Rect;->right:I

    iget v2, v5, Landroid/graphics/Rect;->left:I

    sub-int v2, v1, v2

    sub-int v3, v8, v2

    div-int/2addr v3, v10

    iput v3, v5, Landroid/graphics/Rect;->top:I

    add-int/2addr v3, v2

    iput v3, v5, Landroid/graphics/Rect;->bottom:I

    sub-int v2, v7, v2

    div-int/2addr v2, v10

    iput v2, v5, Landroid/graphics/Rect;->left:I

    sub-int/2addr v1, v2

    add-int/2addr v1, v2

    iput v1, v5, Landroid/graphics/Rect;->right:I

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0OO:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    iget v11, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOOO:I

    iget v12, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOO:I

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOoo:LOooO0o/OooO0OO;

    const/4 v13, 0x0

    const/4 v14, 0x1

    if-eqz v1, :cond_3

    .line 5
    iget-boolean v1, v1, LOooO0o/OooO0OO;->OooOOOO:Z

    if-eqz v1, :cond_3

    .line 6
    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO00o:Landroid/graphics/Paint;

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v5, v8

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO00o:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v1, v2}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOO0:I

    move-object/from16 v1, p1

    goto/16 :goto_0

    :cond_3
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, LOooO0oo/OooO0O0;->OooO00o(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOO0:I

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO00o:Landroid/graphics/Paint;

    iget v2, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0o0:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->top:I

    int-to-float v5, v1

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO00o:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v15, v4

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v2

    iget v2, v1, Landroid/graphics/Rect;->left:I

    int-to-float v4, v2

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v14

    int-to-float v5, v1

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO00o:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->right:I

    add-int/2addr v2, v14

    int-to-float v2, v2

    iget v3, v1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v14

    int-to-float v5, v1

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO00o:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v4, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v14

    int-to-float v3, v1

    int-to-float v5, v8

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO00o:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    move v3, v2

    int-to-float v2, v3

    iget v1, v1, Landroid/graphics/Rect;->top:I

    move v4, v3

    int-to-float v3, v1

    add-int/2addr v4, v12

    int-to-float v4, v4

    add-int/2addr v1, v11

    int-to-float v5, v1

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0OO:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    move v3, v2

    int-to-float v2, v3

    iget v1, v1, Landroid/graphics/Rect;->top:I

    move v4, v3

    int-to-float v3, v1

    add-int/2addr v4, v11

    int-to-float v4, v4

    add-int/2addr v1, v12

    int-to-float v5, v1

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0OO:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->right:I

    sub-int v3, v2, v12

    int-to-float v3, v3

    iget v1, v1, Landroid/graphics/Rect;->top:I

    move v4, v2

    move v2, v3

    int-to-float v3, v1

    add-int/2addr v4, v14

    int-to-float v4, v4

    add-int/2addr v1, v11

    int-to-float v5, v1

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0OO:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->right:I

    sub-int v3, v2, v11

    int-to-float v3, v3

    iget v1, v1, Landroid/graphics/Rect;->top:I

    move v4, v2

    move v2, v3

    int-to-float v3, v1

    add-int/2addr v4, v14

    int-to-float v4, v4

    add-int/2addr v1, v12

    int-to-float v5, v1

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0OO:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    move v3, v2

    int-to-float v2, v3

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int v4, v1, v11

    int-to-float v4, v4

    add-int/2addr v3, v12

    int-to-float v3, v3

    add-int/2addr v1, v14

    int-to-float v5, v1

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0OO:Landroid/graphics/Paint;

    move v1, v4

    move v4, v3

    move v3, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->left:I

    move v3, v2

    int-to-float v2, v3

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int v4, v1, v12

    int-to-float v4, v4

    add-int/2addr v3, v11

    int-to-float v3, v3

    add-int/2addr v1, v14

    int-to-float v5, v1

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0OO:Landroid/graphics/Paint;

    move v1, v4

    move v4, v3

    move v3, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->right:I

    sub-int v3, v2, v12

    int-to-float v3, v3

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int v4, v1, v11

    int-to-float v4, v4

    add-int/2addr v2, v14

    int-to-float v2, v2

    add-int/2addr v1, v14

    int-to-float v5, v1

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0OO:Landroid/graphics/Paint;

    move v1, v4

    move v4, v2

    move v2, v3

    move v3, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->right:I

    sub-int v3, v2, v11

    int-to-float v3, v3

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    sub-int v4, v1, v12

    int-to-float v4, v4

    add-int/2addr v2, v14

    int-to-float v2, v2

    add-int/2addr v1, v14

    int-to-float v5, v1

    iget-object v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0OO:Landroid/graphics/Paint;

    move v1, v4

    move v4, v2

    move v2, v3

    move v3, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :goto_0
    iget-object v2, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oo:Ljava/lang/String;

    div-int/2addr v7, v10

    int-to-float v3, v7

    iget-object v4, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v4, v9

    iget-object v5, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0O0:Landroid/graphics/Paint;

    .line 7
    new-instance v6, Landroid/graphics/Rect;

    invoke-direct {v6}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v7

    invoke-virtual {v5, v2, v13, v7, v6}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v5

    add-int/2addr v5, v4

    int-to-float v4, v5

    .line 8
    iget-object v5, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0O0:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget v2, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0O:I

    if-gtz v2, :cond_4

    iget-object v2, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    iget v3, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0o:I

    add-int/2addr v2, v3

    iput v2, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0O:I

    :cond_4
    iget-object v2, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOo:LOooO0o/OooO0O0;

    sget-object v3, LOooO0o/OooO0O0;->OooO00o:LOooO0o/OooO0O0;

    const/4 v4, -0x1

    if-ne v2, v3, :cond_5

    iget-object v2, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    .line 9
    new-instance v15, Landroid/graphics/LinearGradient;

    iget v3, v2, Landroid/graphics/Rect;->left:I

    int-to-float v3, v3

    iget v5, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0O:I

    int-to-float v6, v5

    iget v7, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOO0:I

    add-int/2addr v5, v7

    int-to-float v5, v5

    iget v7, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0o:I

    .line 10
    invoke-static {v7}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "01"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x10

    invoke-static {v7, v8}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v20

    .line 11
    iget v7, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0o:I

    sget-object v22, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    move/from16 v18, v3

    move/from16 v16, v3

    move/from16 v19, v5

    move/from16 v17, v6

    move/from16 v21, v7

    invoke-direct/range {v15 .. v22}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    iget-object v3, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0OO:Landroid/graphics/Paint;

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    new-instance v3, Landroid/graphics/RectF;

    iget v5, v2, Landroid/graphics/Rect;->left:I

    iget v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0o:I

    add-int/2addr v5, v6

    int-to-float v5, v5

    iget v7, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0O:I

    int-to-float v8, v7

    iget v2, v2, Landroid/graphics/Rect;->right:I

    sub-int/2addr v2, v6

    int-to-float v2, v2

    iget v6, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOO0:I

    add-int/2addr v7, v6

    int-to-float v6, v7

    invoke-direct {v3, v5, v8, v2, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v2, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0Oo:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto/16 :goto_6

    .line 12
    :cond_5
    sget-object v3, LOooO0o/OooO0O0;->OooO0O0:LOooO0o/OooO0O0;

    if-ne v2, v3, :cond_b

    iget-object v2, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    .line 13
    iget v3, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOo0:I

    rem-int/lit8 v5, v3, 0x2

    add-int/2addr v3, v14

    iput v3, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOo0:I

    if-eqz v5, :cond_6

    goto :goto_6

    :cond_6
    iget v3, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOOo:I

    if-gtz v3, :cond_7

    const/16 v3, 0x1e

    iput v3, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOOo:I

    :cond_7
    iget v3, v2, Landroid/graphics/Rect;->right:I

    iget v5, v2, Landroid/graphics/Rect;->left:I

    sub-int/2addr v3, v5

    iget v5, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOOo:I

    div-int/2addr v3, v5

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v5, v14}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v6, Ljava/util/Random;

    invoke-direct {v6}, Ljava/util/Random;-><init>()V

    const/4 v7, 0x1

    :goto_1
    iget v8, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOOo:I

    add-int/2addr v8, v14

    if-ge v7, v8, :cond_b

    iget v8, v2, Landroid/graphics/Rect;->left:I

    mul-int v9, v3, v7

    add-int/2addr v9, v8

    const/4 v8, 0x1

    :goto_2
    iget v11, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOOo:I

    add-int/2addr v11, v14

    if-ge v8, v11, :cond_a

    iget v11, v2, Landroid/graphics/Rect;->top:I

    mul-int v12, v3, v8

    add-int/2addr v12, v11

    const/4 v11, 0x3

    invoke-virtual {v6, v11}, Ljava/util/Random;->nextInt(I)I

    move-result v11

    const/high16 v13, 0x40400000    # 3.0f

    if-nez v11, :cond_8

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    :goto_3
    int-to-float v11, v9

    int-to-float v12, v12

    invoke-virtual {v1, v11, v12, v13, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_5

    :cond_8
    if-ne v11, v14, :cond_9

    const v11, -0x777778

    goto :goto_4

    :cond_9
    const/high16 v11, -0x1000000

    :goto_4
    invoke-virtual {v5, v11}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_3

    :goto_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_a
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 14
    :cond_b
    :goto_6
    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOo00:Landroid/animation/ValueAnimator;

    if-eqz v1, :cond_c

    return-void

    :cond_c
    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oO:Landroid/graphics/Rect;

    iget v2, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v2, v10

    iget v1, v1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v1, v10

    filled-new-array {v2, v1}, [I

    move-result-object v1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOo00:Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOo00:Landroid/animation/ValueAnimator;

    invoke-virtual {v1, v14}, Landroid/animation/ValueAnimator;->setRepeatMode(I)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOo00:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x960

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOo00:Landroid/animation/ValueAnimator;

    new-instance v2, LOooO/OooO;

    invoke-direct {v2, v0}, LOooO/OooO;-><init>(Lcom/xtao/barcodescan/view/ViewfinderView;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    iget-object v1, v0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOo00:Landroid/animation/ValueAnimator;

    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public setGridScannerColumn(I)V
    .locals 0

    if-lez p1, :cond_0

    iput p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOOo:I

    :cond_0
    return-void
.end method

.method public setGridScannerHeight(I)V
    .locals 0

    return-void
.end method

.method public setLaserColor(I)V
    .locals 1

    iput p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0o:I

    iget-object v0, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0OO:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0Oo:Landroid/graphics/Paint;

    iget v0, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0o:I

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public setLaserStyle(LOooO0o/OooO0O0;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOo:LOooO0o/OooO0O0;

    return-void
.end method

.method public setMaskColor(I)V
    .locals 0

    iput p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0o0:I

    return-void
.end method

.method public setScanConfig(LOooO0o/OooO0OO;)V
    .locals 3

    iput-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOoo:LOooO0o/OooO0OO;

    .line 1
    iget-object v0, p1, LOooO0o/OooO0OO;->OooO0o:Ljava/lang/String;

    .line 2
    iget-object v1, p1, LOooO0o/OooO0OO;->OooO0oO:Ljava/lang/String;

    .line 3
    iget p1, p1, LOooO0o/OooO0OO;->OooO0oo:I

    .line 4
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    iput-object v0, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0oo:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iput-object v1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO:Ljava/lang/String;

    :cond_1
    if-lez p1, :cond_2

    iput p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0:I

    :cond_2
    iget-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0O0:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooO0O0:Landroid/graphics/Paint;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOO0:I

    int-to-float v1, v1

    .line 5
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float v1, v1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr v1, v0

    float-to-int v0, v1

    int-to-float v0, v0

    .line 6
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 7
    iget-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOoo:LOooO0o/OooO0OO;

    .line 8
    iget-object p1, p1, LOooO0o/OooO0OO;->OooO0Oo:Ljava/lang/String;

    .line 9
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOoo:LOooO0o/OooO0OO;

    .line 10
    iget-object p1, p1, LOooO0o/OooO0OO;->OooO0Oo:Ljava/lang/String;

    .line 11
    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/xtao/barcodescan/view/ViewfinderView;->setLaserColor(I)V

    :cond_3
    iget-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOoo:LOooO0o/OooO0OO;

    .line 12
    iget-object p1, p1, LOooO0o/OooO0OO;->OooO0o0:LOooO0o/OooO0O0;

    .line 13
    invoke-virtual {p0, p1}, Lcom/xtao/barcodescan/view/ViewfinderView;->setLaserStyle(LOooO0o/OooO0O0;)V

    iget-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOoo:LOooO0o/OooO0OO;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOoo:LOooO0o/OooO0OO;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/xtao/barcodescan/view/ViewfinderView;->setMaskColor(I)V

    :cond_4
    iget-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOoo:LOooO0o/OooO0OO;

    .line 14
    iget p1, p1, LOooO0o/OooO0OO;->OooOO0o:I

    .line 15
    invoke-virtual {p0, p1}, Lcom/xtao/barcodescan/view/ViewfinderView;->setGridScannerColumn(I)V

    iget-object p1, p0, Lcom/xtao/barcodescan/view/ViewfinderView;->OooOOoo:LOooO0o/OooO0OO;

    .line 16
    iget p1, p1, LOooO0o/OooO0OO;->OooOOO0:I

    .line 17
    invoke-virtual {p0, p1}, Lcom/xtao/barcodescan/view/ViewfinderView;->setGridScannerHeight(I)V

    return-void
.end method

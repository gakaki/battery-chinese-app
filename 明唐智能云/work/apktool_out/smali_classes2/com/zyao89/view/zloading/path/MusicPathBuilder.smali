.class public Lcom/zyao89/view/zloading/path/MusicPathBuilder;
.super Lcom/zyao89/view/zloading/base/BaseStateBuilder;
.source "MusicPathBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;
    }
.end annotation


# instance fields
.field private final MUSIC_LINE_COUNT:I

.field private mBounceInterpolator:Landroid/view/animation/BounceInterpolator;

.field private mDecelerateInterpolator:Landroid/view/animation/DecelerateInterpolator;

.field private mMusicDrawPaths:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation
.end field

.field private mMusicParams:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;",
            ">;"
        }
    .end annotation
.end field

.field private mMusicPaths:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation
.end field

.field private mOpenJump:Z

.field private mPaint:Landroid/graphics/Paint;

.field private mPathMeasure:Landroid/graphics/PathMeasure;

.field private mR:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Lcom/zyao89/view/zloading/base/BaseStateBuilder;-><init>()V

    const/4 v0, 0x5

    .line 26
    iput v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->MUSIC_LINE_COUNT:I

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mOpenJump:Z

    return-void
.end method

.method private drawMusic(Landroid/graphics/Canvas;)V
    .locals 11

    .line 225
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicParams:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;

    .line 227
    iget-object v2, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPaint:Landroid/graphics/Paint;

    const/high16 v3, 0x40800000    # 4.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 228
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 229
    invoke-virtual {v1}, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->getCircleRectF()Landroid/graphics/RectF;

    move-result-object v2

    .line 230
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3, v2}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 231
    invoke-virtual {v1}, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->getOffsetY()F

    move-result v4

    .line 232
    iget v5, v2, Landroid/graphics/RectF;->left:F

    iget v6, v2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v6, v4

    iget v7, v2, Landroid/graphics/RectF;->right:F

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v2, v4

    invoke-virtual {v3, v5, v6, v7, v2}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v2, 0x42960000    # 75.0f

    .line 233
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    invoke-virtual {p1, v2, v5, v6}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 234
    iget-object v2, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 235
    iget-object v2, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 236
    iget-object v2, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 237
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 239
    invoke-virtual {v1}, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->getLineStartPointF()Landroid/graphics/PointF;

    move-result-object v2

    .line 240
    invoke-virtual {v1}, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->getLineEndPointF()Landroid/graphics/PointF;

    move-result-object v1

    .line 241
    iget v6, v2, Landroid/graphics/PointF;->x:F

    iget v2, v2, Landroid/graphics/PointF;->y:F

    sub-float v7, v2, v4

    iget v8, v1, Landroid/graphics/PointF;->x:F

    iget v1, v1, Landroid/graphics/PointF;->y:F

    sub-float v9, v1, v4

    iget-object v10, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPaint:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 242
    iget-object v1, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPaint:Landroid/graphics/Paint;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private initInterpolator()V
    .locals 1

    .line 120
    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mDecelerateInterpolator:Landroid/view/animation/DecelerateInterpolator;

    .line 121
    new-instance v0, Landroid/view/animation/BounceInterpolator;

    invoke-direct {v0}, Landroid/view/animation/BounceInterpolator;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mBounceInterpolator:Landroid/view/animation/BounceInterpolator;

    return-void
.end method

.method private initMusicParams()V
    .locals 16

    move-object/from16 v0, p0

    .line 93
    iget v1, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mR:F

    const v2, 0x3e4ccccd    # 0.2f

    mul-float v2, v2, v1

    .line 95
    new-instance v3, Ljava/util/LinkedList;

    invoke-direct {v3}, Ljava/util/LinkedList;-><init>()V

    iput-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicParams:Ljava/util/LinkedList;

    .line 97
    iget v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mR:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v3, v3, v4

    const/high16 v5, 0x40a00000    # 5.0f

    div-float/2addr v3, v5

    .line 98
    invoke-virtual/range {p0 .. p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->getViewCenterX()F

    move-result v5

    div-float v4, v2, v4

    sub-float/2addr v5, v4

    .line 99
    invoke-virtual/range {p0 .. p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->getViewCenterX()F

    move-result v6

    add-float/2addr v6, v4

    .line 100
    invoke-virtual/range {p0 .. p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->getViewCenterY()F

    move-result v4

    add-float/2addr v4, v1

    const/high16 v7, 0x3fc00000    # 1.5f

    mul-float v7, v7, v3

    sub-float/2addr v4, v7

    .line 101
    invoke-virtual/range {p0 .. p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->getViewCenterY()F

    move-result v7

    add-float/2addr v7, v1

    const/high16 v8, 0x3f000000    # 0.5f

    mul-float v9, v3, v8

    sub-float/2addr v7, v9

    .line 103
    new-instance v9, Landroid/graphics/RectF;

    iget v10, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mR:F

    mul-float v11, v10, v8

    sub-float v11, v5, v11

    mul-float v10, v10, v8

    sub-float v10, v6, v10

    invoke-direct {v9, v11, v4, v10, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    float-to-double v10, v2

    const-wide/high16 v12, 0x3fe0000000000000L    # 0.5

    mul-double v10, v10, v12

    const-wide v12, 0x4052c00000000000L    # 75.0

    .line 104
    invoke-static {v12, v13}, Ljava/lang/Math;->cos(D)D

    move-result-wide v14

    mul-double v14, v14, v10

    double-to-float v2, v14

    .line 105
    new-instance v14, Landroid/graphics/PointF;

    iget v15, v9, Landroid/graphics/RectF;->right:F

    add-float/2addr v15, v2

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v12

    invoke-direct {v14, v15, v12}, Landroid/graphics/PointF;-><init>(FF)V

    .line 106
    new-instance v12, Landroid/graphics/PointF;

    iget v13, v9, Landroid/graphics/RectF;->right:F

    add-float/2addr v13, v2

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    sub-float/2addr v2, v1

    invoke-direct {v12, v13, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 107
    new-instance v2, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;

    invoke-direct {v2, v9, v14, v12}, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;-><init>(Landroid/graphics/RectF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 108
    iget-object v9, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicParams:Ljava/util/LinkedList;

    invoke-virtual {v9, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 110
    new-instance v2, Landroid/graphics/RectF;

    iget v9, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mR:F

    mul-float v12, v9, v8

    add-float/2addr v5, v12

    sub-float/2addr v4, v3

    mul-float v9, v9, v8

    add-float/2addr v6, v9

    sub-float/2addr v7, v3

    invoke-direct {v2, v5, v4, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    const-wide v3, 0x4052c00000000000L    # 75.0

    .line 111
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    mul-double v10, v10, v3

    double-to-float v3, v10

    .line 112
    new-instance v4, Landroid/graphics/PointF;

    iget v5, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v5, v3

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    .line 113
    new-instance v5, Landroid/graphics/PointF;

    iget v6, v2, Landroid/graphics/RectF;->right:F

    add-float/2addr v6, v3

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v3, v1

    invoke-direct {v5, v6, v3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 114
    new-instance v1, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;

    invoke-direct {v1, v2, v4, v5}, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;-><init>(Landroid/graphics/RectF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 115
    iget-object v2, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicParams:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private initPathMeasure()V
    .locals 3

    .line 80
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicDrawPaths:Ljava/util/LinkedList;

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x5

    if-ge v0, v1, :cond_0

    .line 84
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    .line 85
    iget-object v2, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicDrawPaths:Ljava/util/LinkedList;

    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 88
    :cond_0
    new-instance v0, Landroid/graphics/PathMeasure;

    invoke-direct {v0}, Landroid/graphics/PathMeasure;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    return-void
.end method

.method private initPaths()V
    .locals 8

    .line 59
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicPaths:Ljava/util/LinkedList;

    .line 61
    iget v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mR:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float v2, v0, v1

    mul-float v0, v0, v1

    const/high16 v1, 0x40a00000    # 5.0f

    div-float/2addr v0, v1

    .line 65
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->getViewCenterX()F

    move-result v1

    iget v3, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mR:F

    sub-float/2addr v1, v3

    .line 66
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->getViewCenterY()F

    move-result v3

    iget v4, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mR:F

    add-float/2addr v3, v4

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x5

    if-ge v4, v5, :cond_0

    .line 71
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    int-to-float v6, v4

    mul-float v6, v6, v0

    sub-float v6, v3, v6

    .line 72
    invoke-virtual {v5, v1, v6}, Landroid/graphics/Path;->moveTo(FF)V

    add-float v7, v1, v2

    .line 73
    invoke-virtual {v5, v7, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 74
    iget-object v6, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicPaths:Ljava/util/LinkedList;

    invoke-virtual {v6, v5}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private resetDrawPath()V
    .locals 3

    const/4 v0, 0x0

    .line 260
    iput-boolean v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mOpenJump:Z

    .line 261
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicDrawPaths:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Path;

    .line 263
    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    const/4 v2, 0x0

    .line 264
    invoke-virtual {v1, v2, v2}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_0

    .line 266
    :cond_0
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicParams:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;

    .line 268
    invoke-virtual {v1}, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->clear()V

    goto :goto_1

    :cond_1
    return-void
.end method


# virtual methods
.method protected getStateCount()I
    .locals 1

    const/4 v0, 0x3

    return v0
.end method

.method protected initParams(Landroid/content/Context;Landroid/graphics/Paint;)V
    .locals 0

    .line 48
    iput-object p2, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPaint:Landroid/graphics/Paint;

    const/high16 p1, 0x40000000    # 2.0f

    .line 49
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 50
    invoke-virtual {p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->getAllSize()F

    move-result p1

    iput p1, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mR:F

    .line 51
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->initPaths()V

    .line 52
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->initPathMeasure()V

    .line 53
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->initMusicParams()V

    .line 54
    invoke-direct {p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->initInterpolator()V

    return-void
.end method

.method protected onComputeUpdateValue(Landroid/animation/ValueAnimator;FI)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    const/4 v4, 0x5

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v3, :cond_6

    if-eq v3, v7, :cond_4

    const/high16 v4, 0x40a00000    # 5.0f

    const/high16 v8, 0x40000000    # 2.0f

    const/4 v9, 0x2

    if-eq v3, v9, :cond_2

    const/4 v1, 0x3

    if-eq v3, v1, :cond_0

    goto/16 :goto_8

    .line 189
    :cond_0
    iput-boolean v7, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mOpenJump:Z

    .line 191
    iget v1, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mR:F

    mul-float v1, v1, v8

    div-float/2addr v1, v4

    .line 192
    :goto_0
    iget-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicParams:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v3

    if-ge v6, v3, :cond_8

    .line 194
    iget-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicParams:Ljava/util/LinkedList;

    invoke-virtual {v3, v6}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;

    .line 195
    rem-int/lit8 v4, v6, 0x2

    if-nez v4, :cond_1

    sub-float v4, v5, v2

    mul-float v4, v4, v1

    .line 197
    invoke-virtual {v3, v4}, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->setOffsetY(F)V

    goto :goto_1

    :cond_1
    mul-float v4, v2, v1

    .line 201
    invoke-virtual {v3, v4}, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->setOffsetY(F)V

    :goto_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 169
    :cond_2
    iget-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mBounceInterpolator:Landroid/view/animation/BounceInterpolator;

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 171
    iput-boolean v7, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mOpenJump:Z

    .line 173
    iget v1, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mR:F

    mul-float v1, v1, v8

    div-float/2addr v1, v4

    .line 174
    :goto_2
    iget-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicParams:Ljava/util/LinkedList;

    invoke-virtual {v3}, Ljava/util/LinkedList;->size()I

    move-result v3

    if-ge v6, v3, :cond_8

    .line 176
    iget-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicParams:Ljava/util/LinkedList;

    invoke-virtual {v3, v6}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;

    .line 177
    rem-int/lit8 v4, v6, 0x2

    if-nez v4, :cond_3

    mul-float v4, v2, v1

    .line 179
    invoke-virtual {v3, v4}, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->setOffsetY(F)V

    goto :goto_3

    :cond_3
    sub-float v4, v5, v2

    mul-float v4, v4, v1

    .line 183
    invoke-virtual {v3, v4}, Lcom/zyao89/view/zloading/path/MusicPathBuilder$MusicParam;->setOffsetY(F)V

    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 150
    :cond_4
    invoke-direct/range {p0 .. p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->resetDrawPath()V

    const/4 v1, 0x0

    :goto_4
    if-ge v1, v4, :cond_8

    .line 153
    iget-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v8, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicPaths:Ljava/util/LinkedList;

    invoke-virtual {v8, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Path;

    invoke-virtual {v3, v8, v6}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 154
    rem-int/lit8 v3, v1, 0x2

    if-nez v3, :cond_5

    .line 156
    iget-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {v3}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v3

    mul-float v3, v3, v2

    const/4 v8, 0x0

    .line 158
    iget-object v9, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v10, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicDrawPaths:Ljava/util/LinkedList;

    invoke-virtual {v10, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Path;

    invoke-virtual {v9, v8, v3, v10, v7}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    goto :goto_5

    .line 162
    :cond_5
    iget-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {v3}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v3

    .line 163
    iget-object v8, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {v8}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v8

    sub-float v9, v5, v2

    mul-float v8, v8, v9

    .line 164
    iget-object v9, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v10, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicDrawPaths:Ljava/util/LinkedList;

    invoke-virtual {v10, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Path;

    invoke-virtual {v9, v8, v3, v10, v7}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 130
    :cond_6
    iget-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mDecelerateInterpolator:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {v1, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 131
    invoke-direct/range {p0 .. p0}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->resetDrawPath()V

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v4, :cond_8

    .line 134
    iget-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v8, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicPaths:Ljava/util/LinkedList;

    invoke-virtual {v8, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Path;

    invoke-virtual {v3, v8, v6}, Landroid/graphics/PathMeasure;->setPath(Landroid/graphics/Path;Z)V

    .line 135
    rem-int/lit8 v3, v1, 0x2

    const-wide/high16 v8, 0x4069000000000000L    # 200.0

    const-wide/high16 v10, 0x3fe0000000000000L    # 0.5

    if-nez v3, :cond_7

    .line 137
    iget-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {v3}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v3

    mul-float v3, v3, v2

    float-to-double v12, v3

    float-to-double v14, v2

    sub-double/2addr v14, v10

    .line 138
    invoke-static {v14, v15}, Ljava/lang/Math;->abs(D)D

    move-result-wide v14

    sub-double/2addr v10, v14

    mul-double v10, v10, v8

    sub-double/2addr v12, v10

    double-to-float v8, v12

    .line 139
    iget-object v9, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v10, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicDrawPaths:Ljava/util/LinkedList;

    invoke-virtual {v10, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/Path;

    invoke-virtual {v9, v8, v3, v10, v7}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    goto :goto_7

    .line 143
    :cond_7
    iget-object v3, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    invoke-virtual {v3}, Landroid/graphics/PathMeasure;->getLength()F

    move-result v3

    sub-float v12, v5, v2

    mul-float v3, v3, v12

    float-to-double v13, v3

    float-to-double v4, v12

    sub-double/2addr v4, v10

    .line 144
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    sub-double/2addr v10, v4

    mul-double v10, v10, v8

    sub-double/2addr v13, v10

    double-to-float v4, v13

    .line 145
    iget-object v5, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPathMeasure:Landroid/graphics/PathMeasure;

    iget-object v8, v0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicDrawPaths:Ljava/util/LinkedList;

    invoke-virtual {v8, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/Path;

    invoke-virtual {v5, v4, v3, v8, v7}, Landroid/graphics/PathMeasure;->getSegment(FFLandroid/graphics/Path;Z)Z

    :goto_7
    add-int/lit8 v1, v1, 0x1

    const/4 v4, 0x5

    const/high16 v5, 0x3f800000    # 1.0f

    goto :goto_6

    :cond_8
    :goto_8
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 213
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mMusicDrawPaths:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Path;

    .line 215
    iget-object v2, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 217
    :cond_0
    iget-boolean v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mOpenJump:Z

    if-eqz v0, :cond_1

    .line 219
    invoke-direct {p0, p1}, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->drawMusic(Landroid/graphics/Canvas;)V

    :cond_1
    return-void
.end method

.method protected prepareEnd()V
    .locals 0

    return-void
.end method

.method protected prepareStart(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 249
    iget-object v0, p0, Lcom/zyao89/view/zloading/path/MusicPathBuilder;->mDecelerateInterpolator:Landroid/view/animation/DecelerateInterpolator;

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-void
.end method

.class public Lcom/scwang/smartrefresh/header/CircleHeader;
.super Landroid/view/View;
.source "CircleHeader.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/api/RefreshHeader;


# static fields
.field private static final DURATION_FINISH:I = 0x320

.field private static final TARGET_DEGREE:I = 0x10e


# instance fields
.field private mBackPaint:Landroid/graphics/Paint;

.field private mBollRadius:F

.field private mBollY:F

.field private mFinishRatio:F

.field private mFrontPaint:Landroid/graphics/Paint;

.field private mHeadHeight:F

.field private mOuterIsStart:Z

.field private mOuterPaint:Landroid/graphics/Paint;

.field private mPath:Landroid/graphics/Path;

.field private mRefreshStart:I

.field private mRefreshStop:I

.field private mShowBoll:Z

.field private mShowBollTail:Z

.field private mShowOuter:Z

.field private mSpringRatio:F

.field private mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

.field private mWaveHeight:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 64
    invoke-direct {p0, p1, v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 v1, 0x5a

    .line 53
    iput v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStop:I

    .line 54
    iput v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStart:I

    const/4 v1, 0x1

    .line 55
    iput-boolean v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterIsStart:Z

    .line 65
    invoke-direct {p0, p1, v0}, Lcom/scwang/smartrefresh/header/CircleHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 69
    invoke-direct {p0, p1, p2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 v0, 0x5a

    .line 53
    iput v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStop:I

    .line 54
    iput v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStart:I

    const/4 v0, 0x1

    .line 55
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterIsStart:Z

    .line 70
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/CircleHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 74
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/16 p3, 0x5a

    .line 53
    iput p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStop:I

    .line 54
    iput p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStart:I

    const/4 p3, 0x1

    .line 55
    iput-boolean p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterIsStart:Z

    .line 75
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/CircleHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/16 p3, 0x5a

    .line 53
    iput p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStop:I

    .line 54
    iput p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStart:I

    const/4 p3, 0x1

    .line 55
    iput-boolean p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterIsStart:Z

    .line 81
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/CircleHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/scwang/smartrefresh/header/CircleHeader;)F
    .locals 0

    .line 31
    iget p0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mWaveHeight:F

    return p0
.end method

.method static synthetic access$002(Lcom/scwang/smartrefresh/header/CircleHeader;F)F
    .locals 0

    .line 31
    iput p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mWaveHeight:F

    return p1
.end method

.method static synthetic access$100(Lcom/scwang/smartrefresh/header/CircleHeader;)F
    .locals 0

    .line 31
    iget p0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mSpringRatio:F

    return p0
.end method

.method static synthetic access$1002(Lcom/scwang/smartrefresh/header/CircleHeader;F)F
    .locals 0

    .line 31
    iput p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFinishRatio:F

    return p1
.end method

.method static synthetic access$102(Lcom/scwang/smartrefresh/header/CircleHeader;F)F
    .locals 0

    .line 31
    iput p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mSpringRatio:F

    return p1
.end method

.method static synthetic access$200(Lcom/scwang/smartrefresh/header/CircleHeader;)F
    .locals 0

    .line 31
    iget p0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    return p0
.end method

.method static synthetic access$202(Lcom/scwang/smartrefresh/header/CircleHeader;F)F
    .locals 0

    .line 31
    iput p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    return p1
.end method

.method static synthetic access$300(Lcom/scwang/smartrefresh/header/CircleHeader;)F
    .locals 0

    .line 31
    iget p0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mHeadHeight:F

    return p0
.end method

.method static synthetic access$402(Lcom/scwang/smartrefresh/header/CircleHeader;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowBoll:Z

    return p1
.end method

.method static synthetic access$500(Lcom/scwang/smartrefresh/header/CircleHeader;)Z
    .locals 0

    .line 31
    iget-boolean p0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowBollTail:Z

    return p0
.end method

.method static synthetic access$502(Lcom/scwang/smartrefresh/header/CircleHeader;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowBollTail:Z

    return p1
.end method

.method static synthetic access$602(Lcom/scwang/smartrefresh/header/CircleHeader;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowOuter:Z

    return p1
.end method

.method static synthetic access$702(Lcom/scwang/smartrefresh/header/CircleHeader;Z)Z
    .locals 0

    .line 31
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterIsStart:Z

    return p1
.end method

.method static synthetic access$802(Lcom/scwang/smartrefresh/header/CircleHeader;I)I
    .locals 0

    .line 31
    iput p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStart:I

    return p1
.end method

.method static synthetic access$902(Lcom/scwang/smartrefresh/header/CircleHeader;I)I
    .locals 0

    .line 31
    iput p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStop:I

    return p1
.end method

.method private drawBoll(Landroid/graphics/Canvas;I)V
    .locals 4

    .line 161
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowBoll:Z

    if-eqz v0, :cond_0

    .line 162
    div-int/lit8 v0, p2, 0x2

    int-to-float v0, v0

    iget v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    iget v2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    iget-object v3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFrontPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 164
    iget v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mHeadHeight:F

    iget v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mWaveHeight:F

    add-float/2addr v1, v0

    div-float/2addr v1, v0

    invoke-direct {p0, p1, p2, v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->drawBollTail(Landroid/graphics/Canvas;IF)V

    :cond_0
    return-void
.end method

.method private drawBollTail(Landroid/graphics/Canvas;IF)V
    .locals 9

    .line 169
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowBollTail:Z

    if-eqz v0, :cond_0

    .line 170
    iget v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mHeadHeight:F

    iget v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mWaveHeight:F

    add-float/2addr v0, v1

    .line 171
    iget v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    iget v2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    mul-float v3, v2, p3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float/2addr v1, v3

    .line 172
    div-int/lit8 v3, p2, 0x2

    int-to-float v3, v3

    mul-float v2, v2, v2

    mul-float v4, p3, p3

    const/high16 v5, 0x40800000    # 4.0f

    div-float/2addr v4, v5

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float v4, v6, v4

    mul-float v2, v2, v4

    float-to-double v7, v2

    invoke-static {v7, v8}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    double-to-float v2, v7

    add-float/2addr v2, v3

    .line 173
    iget v4, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    const/high16 v7, 0x40400000    # 3.0f

    mul-float v7, v7, v4

    div-float/2addr v7, v5

    sub-float/2addr v6, p3

    mul-float v7, v7, v6

    add-float/2addr v3, v7

    add-float/2addr v4, v3

    .line 176
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    .line 177
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {p3, v2, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 178
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {p3, v3, v0, v4, v0}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 179
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    int-to-float p2, p2

    sub-float v4, p2, v4

    invoke-virtual {p3, v4, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 180
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    sub-float v3, p2, v3

    sub-float/2addr p2, v2

    invoke-virtual {p3, v3, v0, p2, v1}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 181
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFrontPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_0
    return-void
.end method

.method private drawFinish(Landroid/graphics/Canvas;I)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move/from16 v8, p2

    .line 210
    iget v1, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFinishRatio:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_3

    .line 211
    iget-object v1, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getColor()I

    move-result v9

    .line 212
    iget v1, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFinishRatio:F

    float-to-double v1, v1

    const-wide v10, 0x3fd3333333333333L    # 0.3

    const v12, 0x3e99999a    # 0.3f

    const/high16 v13, 0x3f800000    # 1.0f

    const/high16 v14, 0x40000000    # 2.0f

    cmpg-double v3, v1, v10

    if-gez v3, :cond_0

    .line 213
    div-int/lit8 v1, v8, 0x2

    int-to-float v2, v1

    iget v3, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    iget v4, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    iget-object v5, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFrontPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 214
    iget v2, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    iget-object v3, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    mul-float v3, v3, v14

    iget v4, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFinishRatio:F

    div-float v5, v4, v12

    add-float/2addr v5, v13

    mul-float v3, v3, v5

    add-float/2addr v2, v3

    float-to-int v2, v2

    const/high16 v3, 0x437f0000    # 255.0f

    div-float/2addr v4, v12

    sub-float v4, v13, v4

    mul-float v4, v4, v3

    float-to-int v3, v4

    .line 215
    invoke-static {v9}, Landroid/graphics/Color;->red(I)I

    move-result v4

    .line 216
    invoke-static {v9}, Landroid/graphics/Color;->green(I)I

    move-result v5

    invoke-static {v9}, Landroid/graphics/Color;->blue(I)I

    move-result v6

    .line 215
    invoke-static {v3, v4, v5, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    .line 217
    iget-object v4, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 218
    new-instance v3, Landroid/graphics/RectF;

    sub-int v4, v1, v2

    int-to-float v4, v4

    iget v5, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    int-to-float v6, v2

    sub-float v15, v5, v6

    add-int/2addr v1, v2

    int-to-float v1, v1

    add-float/2addr v5, v6

    invoke-direct {v3, v4, v15, v1, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v4, 0x0

    const/high16 v5, 0x43b40000    # 360.0f

    const/4 v6, 0x0

    iget-object v15, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterPaint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move-object v2, v3

    move v3, v4

    move v4, v5

    move v5, v6

    move-object v6, v15

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 221
    :cond_0
    iget-object v1, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 224
    iget v1, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFinishRatio:F

    float-to-double v2, v1

    const-wide v4, 0x3fe6666666666666L    # 0.7

    cmpl-double v6, v2, v10

    if-ltz v6, :cond_2

    float-to-double v2, v1

    cmpg-double v6, v2, v4

    if-gez v6, :cond_2

    sub-float/2addr v1, v12

    const v2, 0x3ecccccd    # 0.4f

    div-float/2addr v1, v2

    .line 226
    iget v2, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mHeadHeight:F

    div-float v3, v2, v14

    div-float v6, v2, v14

    sub-float/2addr v2, v6

    mul-float v2, v2, v1

    add-float/2addr v3, v2

    float-to-int v2, v3

    int-to-float v2, v2

    iput v2, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    .line 227
    div-int/lit8 v3, v8, 0x2

    int-to-float v3, v3

    iget v6, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    iget-object v9, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFrontPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v3, v2, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 228
    iget v2, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    iget v3, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mHeadHeight:F

    iget v6, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    mul-float v6, v6, v14

    sub-float/2addr v3, v6

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_1

    const/4 v2, 0x1

    .line 229
    iput-boolean v2, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowBollTail:Z

    .line 230
    invoke-direct {v0, v7, v8, v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->drawBollTail(Landroid/graphics/Canvas;IF)V

    :cond_1
    const/4 v1, 0x0

    .line 232
    iput-boolean v1, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowBollTail:Z

    .line 235
    :cond_2
    iget v1, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFinishRatio:F

    float-to-double v2, v1

    cmpl-double v6, v2, v4

    if-ltz v6, :cond_3

    cmpg-float v2, v1, v13

    if-gtz v2, :cond_3

    const v2, 0x3f333333    # 0.7f

    sub-float/2addr v1, v2

    div-float/2addr v1, v12

    .line 237
    div-int/lit8 v2, v8, 0x2

    int-to-float v2, v2

    iget v3, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    sub-float v4, v2, v3

    mul-float v3, v3, v14

    mul-float v3, v3, v1

    sub-float/2addr v4, v3

    float-to-int v3, v4

    .line 238
    iget-object v4, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 239
    iget-object v4, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    int-to-float v5, v3

    iget v6, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mHeadHeight:F

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 240
    iget-object v4, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    iget v5, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mHeadHeight:F

    iget v6, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    sub-float/2addr v13, v1

    mul-float v6, v6, v13

    sub-float v1, v5, v6

    sub-int v3, v8, v3

    int-to-float v3, v3

    invoke-virtual {v4, v2, v1, v3, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 242
    iget-object v1, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    iget-object v2, v0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFrontPaint:Landroid/graphics/Paint;

    invoke-virtual {v7, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    :cond_3
    return-void
.end method

.method private drawOuter(Landroid/graphics/Canvas;I)V
    .locals 11

    .line 186
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowOuter:Z

    if-eqz v0, :cond_5

    .line 187
    iget v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    iget-object v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v1, v1, v2

    add-float/2addr v0, v1

    .line 189
    iget v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStart:I

    iget-boolean v2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterIsStart:Z

    const/4 v3, 0x3

    const/16 v4, 0xa

    if-eqz v2, :cond_0

    const/4 v2, 0x3

    goto :goto_0

    :cond_0
    const/16 v2, 0xa

    :goto_0
    add-int/2addr v1, v2

    iput v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStart:I

    .line 190
    iget v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStop:I

    iget-boolean v2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterIsStart:Z

    if-eqz v2, :cond_1

    const/16 v3, 0xa

    :cond_1
    add-int/2addr v1, v3

    iput v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStop:I

    .line 191
    iget v2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStart:I

    rem-int/lit16 v2, v2, 0x168

    iput v2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStart:I

    .line 192
    rem-int/lit16 v1, v1, 0x168

    iput v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStop:I

    sub-int/2addr v1, v2

    if-gez v1, :cond_2

    add-int/lit16 v1, v1, 0x168

    .line 197
    :cond_2
    new-instance v6, Landroid/graphics/RectF;

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    sub-float v2, p2, v0

    iget v3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    sub-float v5, v3, v0

    add-float/2addr p2, v0

    add-float/2addr v3, v0

    invoke-direct {v6, v2, v5, p2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget p2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStart:I

    int-to-float v7, p2

    int-to-float v8, v1

    const/4 v9, 0x0

    iget-object v10, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterPaint:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const/16 p1, 0x10e

    if-lt v1, p1, :cond_3

    const/4 p1, 0x0

    .line 200
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterIsStart:Z

    goto :goto_1

    :cond_3
    if-gt v1, v4, :cond_4

    const/4 p1, 0x1

    .line 202
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterIsStart:Z

    .line 204
    :cond_4
    :goto_1
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/CircleHeader;->invalidate()V

    :cond_5
    return-void
.end method

.method private drawSpringUp(Landroid/graphics/Canvas;I)V
    .locals 8

    .line 146
    iget v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mSpringRatio:F

    const/4 v1, 0x0

    cmpl-float v1, v0, v1

    if-lez v1, :cond_1

    .line 147
    div-int/lit8 v1, p2, 0x2

    int-to-float v1, v1

    const/high16 v2, 0x40800000    # 4.0f

    iget v3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    mul-float v2, v2, v3

    sub-float v2, v1, v2

    const/high16 v4, 0x40400000    # 3.0f

    mul-float v4, v4, v0

    mul-float v4, v4, v3

    add-float/2addr v2, v4

    float-to-double v4, v0

    const-wide v6, 0x3feccccccccccccdL    # 0.9

    cmpg-double v0, v4, v6

    if-gez v0, :cond_0

    .line 149
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 150
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    iget v3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 151
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    iget v3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    iget v4, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    iget v5, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mSpringRatio:F

    mul-float v4, v4, v5

    const/high16 v5, 0x40000000    # 2.0f

    mul-float v4, v4, v5

    sub-float v4, v3, v4

    int-to-float p2, p2

    sub-float/2addr p2, v2

    invoke-virtual {v0, v1, v4, p2, v3}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 153
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFrontPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_0

    .line 155
    :cond_0
    iget p2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    iget-object v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFrontPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, p2, v3, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private drawWave(Landroid/graphics/Canvas;II)V
    .locals 7

    .line 132
    iget v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mHeadHeight:F

    int-to-float p3, p3

    invoke-static {v0, p3}, Ljava/lang/Math;->min(FF)F

    move-result v5

    .line 133
    iget p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mWaveHeight:F

    const/4 v0, 0x0

    cmpl-float p3, p3, v0

    if-eqz p3, :cond_0

    .line 134
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    .line 135
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    int-to-float v1, p2

    invoke-virtual {p3, v1, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 136
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {p3, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 137
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    div-int/lit8 p2, p2, 0x2

    int-to-float p2, p2

    iget v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mWaveHeight:F

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v1, v1, v2

    add-float/2addr v1, v5

    invoke-virtual {p3, p2, v1, v0, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 138
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {p2}, Landroid/graphics/Path;->close()V

    .line 139
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    int-to-float v4, p2

    .line 141
    iget-object v6, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBackPaint:Landroid/graphics/Paint;

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/high16 p1, 0x42c80000    # 100.0f

    .line 85
    invoke-static {p1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/CircleHeader;->setMinimumHeight(I)V

    .line 86
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBackPaint:Landroid/graphics/Paint;

    const p2, -0xee4401

    .line 87
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 88
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBackPaint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 89
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFrontPaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    .line 90
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 91
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFrontPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 92
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterPaint:Landroid/graphics/Paint;

    .line 93
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 94
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 95
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 96
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p2}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 97
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mPath:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method public getSpinnerStyle()Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;
    .locals 1

    .line 381
    sget-object v0, Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;->Scale:Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;

    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public isSupportHorizontalDrag()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 2

    .line 111
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 113
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/CircleHeader;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 114
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowBoll:Z

    .line 115
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowOuter:Z

    .line 116
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/CircleHeader;->getHeight()I

    move-result v0

    int-to-float v0, v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mHeadHeight:F

    const/16 v1, 0x10e

    .line 117
    iput v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mRefreshStop:I

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, v0, v1

    .line 118
    iput v1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollY:F

    const/high16 v1, 0x40c00000    # 6.0f

    div-float/2addr v0, v1

    .line 119
    iput v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    .line 122
    :cond_0
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/CircleHeader;->getWidth()I

    move-result v0

    .line 123
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/CircleHeader;->getHeight()I

    move-result v1

    .line 124
    invoke-direct {p0, p1, v0, v1}, Lcom/scwang/smartrefresh/header/CircleHeader;->drawWave(Landroid/graphics/Canvas;II)V

    .line 125
    invoke-direct {p0, p1, v0}, Lcom/scwang/smartrefresh/header/CircleHeader;->drawSpringUp(Landroid/graphics/Canvas;I)V

    .line 126
    invoke-direct {p0, p1, v0}, Lcom/scwang/smartrefresh/header/CircleHeader;->drawBoll(Landroid/graphics/Canvas;I)V

    .line 127
    invoke-direct {p0, p1, v0}, Lcom/scwang/smartrefresh/header/CircleHeader;->drawOuter(Landroid/graphics/Canvas;I)V

    .line 128
    invoke-direct {p0, p1, v0}, Lcom/scwang/smartrefresh/header/CircleHeader;->drawFinish(Landroid/graphics/Canvas;I)V

    return-void
.end method

.method public onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I
    .locals 2

    const/4 p1, 0x0

    .line 346
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowOuter:Z

    .line 347
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mShowBoll:Z

    const/4 p1, 0x2

    new-array p1, p1, [F

    .line 348
    fill-array-data p1, :array_0

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 349
    new-instance p2, Lcom/scwang/smartrefresh/header/CircleHeader$2;

    invoke-direct {p2, p0}, Lcom/scwang/smartrefresh/header/CircleHeader$2;-><init>(Lcom/scwang/smartrefresh/header/CircleHeader;)V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 356
    new-instance p2, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v0, 0x320

    .line 357
    invoke-virtual {p1, v0, v1}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 358
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    const/16 p1, 0x320

    return p1

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onHorizontalDrag(FII)V
    .locals 0

    return-void
.end method

.method public onInitialized(Lcom/scwang/smartrefresh/layout/api/RefreshKernel;II)V
    .locals 0

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 102
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/CircleHeader;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/header/CircleHeader;->resolveSize(II)I

    move-result p1

    .line 103
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/CircleHeader;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-static {v0, p2}, Lcom/scwang/smartrefresh/header/CircleHeader;->resolveSize(II)I

    move-result p2

    .line 102
    invoke-virtual {p0, p1, p2}, Lcom/scwang/smartrefresh/header/CircleHeader;->setMeasuredDimension(II)V

    return-void
.end method

.method public onPullingDown(FIII)V
    .locals 0

    int-to-float p1, p3

    .line 266
    iput p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mHeadHeight:F

    sub-int/2addr p2, p3

    const/4 p1, 0x0

    .line 267
    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    const p2, 0x3f4ccccd    # 0.8f

    mul-float p1, p1, p2

    iput p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mWaveHeight:F

    return-void
.end method

.method public onReleasing(FIII)V
    .locals 2

    .line 272
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object v1, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-eq v0, v1, :cond_0

    .line 273
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/scwang/smartrefresh/header/CircleHeader;->onPullingDown(FIII)V

    :cond_0
    return-void
.end method

.method public onStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;II)V
    .locals 3

    int-to-float p1, p2

    .line 284
    iput p1, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mHeadHeight:F

    const/4 p1, 0x6

    .line 285
    div-int/2addr p2, p1

    int-to-float p2, p2

    iput p2, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBollRadius:F

    .line 286
    new-instance p2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {p2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    .line 287
    iget p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mWaveHeight:F

    const v0, 0x3f4ccccd    # 0.8f

    mul-float p3, p3, v0

    iget v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mHeadHeight:F

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-static {p3, v0}, Ljava/lang/Math;->min(FF)F

    move-result p3

    new-array p1, p1, [F

    .line 288
    iget v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mWaveHeight:F

    const/4 v1, 0x0

    aput v0, p1, v1

    const/4 v0, 0x0

    const/4 v1, 0x1

    aput v0, p1, v1

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v1, v1, p3

    neg-float v1, v1

    const/4 v2, 0x2

    aput v1, p1, v2

    const/4 v1, 0x3

    aput v0, p1, v1

    const v1, 0x3ecccccd    # 0.4f

    mul-float v1, v1, p3

    neg-float v1, v1

    const/4 v2, 0x4

    aput v1, p1, v2

    const/4 v1, 0x5

    aput v0, p1, v1

    invoke-static {p1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object p1

    .line 293
    new-instance v0, Lcom/scwang/smartrefresh/header/CircleHeader$1;

    invoke-direct {v0, p0, p3}, Lcom/scwang/smartrefresh/header/CircleHeader$1;-><init>(Lcom/scwang/smartrefresh/header/CircleHeader;F)V

    invoke-virtual {p1, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 339
    invoke-virtual {p1, p2}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 p2, 0x3e8

    .line 340
    invoke-virtual {p1, p2, p3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 341
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    return-void
.end method

.method public onStateChanged(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Lcom/scwang/smartrefresh/layout/constant/RefreshState;Lcom/scwang/smartrefresh/layout/constant/RefreshState;)V
    .locals 0

    .line 279
    iput-object p3, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    return-void
.end method

.method public varargs setPrimaryColors([I)V
    .locals 3

    .line 364
    array-length v0, p1

    if-lez v0, :cond_0

    .line 365
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mBackPaint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    aget v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 366
    array-length v0, p1

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 367
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mFrontPaint:Landroid/graphics/Paint;

    aget v2, p1, v1

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 368
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/CircleHeader;->mOuterPaint:Landroid/graphics/Paint;

    aget p1, p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    :cond_0
    return-void
.end method

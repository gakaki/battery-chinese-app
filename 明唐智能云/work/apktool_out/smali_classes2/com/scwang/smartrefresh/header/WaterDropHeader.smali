.class public Lcom/scwang/smartrefresh/header/WaterDropHeader;
.super Landroid/view/ViewGroup;
.source "WaterDropHeader.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/api/RefreshHeader;


# static fields
.field private static final MAX_PROGRESS_ANGLE:F = 0.8f


# instance fields
.field private mImageView:Landroid/widget/ImageView;

.field private mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

.field private mProgressDegree:I

.field private mProgressDrawable:Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;

.field private mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

.field private mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 53
    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 48
    iput v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDegree:I

    .line 54
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 58
    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 48
    iput p2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDegree:I

    .line 59
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 48
    iput p2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDegree:I

    .line 64
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->initView(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 69
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p2, 0x0

    .line 48
    iput p2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDegree:I

    .line 70
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->initView(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$000(Lcom/scwang/smartrefresh/header/WaterDropHeader;)Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/scwang/smartrefresh/header/WaterDropHeader;)I
    .locals 0

    .line 38
    iget p0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDegree:I

    return p0
.end method

.method static synthetic access$102(Lcom/scwang/smartrefresh/header/WaterDropHeader;I)I
    .locals 0

    .line 38
    iput p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDegree:I

    return p1
.end method

.method static synthetic access$200(Lcom/scwang/smartrefresh/header/WaterDropHeader;)Lcom/scwang/smartrefresh/layout/constant/RefreshState;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    return-object p0
.end method

.method private initView(Landroid/content/Context;)V
    .locals 6

    .line 74
    new-instance v0, Lcom/scwang/smartrefresh/layout/util/DensityUtil;

    invoke-direct {v0}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;-><init>()V

    .line 75
    new-instance v1, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-direct {v1, p1}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    const/4 v2, -0x1

    .line 76
    invoke-virtual {p0, v1, v2, v2}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->addView(Landroid/view/View;II)V

    .line 77
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->updateComleteState(I)V

    .line 79
    new-instance v1, Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;

    invoke-direct {v1}, Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;-><init>()V

    iput-object v1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDrawable:Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;

    const/high16 v4, 0x41a00000    # 20.0f

    .line 80
    invoke-virtual {v0, v4}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dip2px(F)I

    move-result v5

    invoke-virtual {v0, v4}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dip2px(F)I

    move-result v4

    invoke-virtual {v1, v3, v3, v5, v4}, Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;->setBounds(IIII)V

    .line 82
    new-instance v1, Landroid/widget/ImageView;

    invoke-direct {v1, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mImageView:Landroid/widget/ImageView;

    .line 83
    new-instance v1, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    iget-object v3, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mImageView:Landroid/widget/ImageView;

    invoke-direct {v1, p1, v3}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;-><init>(Landroid/content/Context;Landroid/view/View;)V

    iput-object v1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    .line 84
    invoke-virtual {v1, v2}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setBackgroundColor(I)V

    .line 85
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    const/16 v1, 0xff

    invoke-virtual {p1, v1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setAlpha(I)V

    .line 86
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    const/4 v1, 0x6

    new-array v1, v1, [I

    fill-array-data v1, :array_0

    invoke-virtual {p1, v1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setColorSchemeColors([I)V

    .line 87
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mImageView:Landroid/widget/ImageView;

    iget-object v1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {p1, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 88
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mImageView:Landroid/widget/ImageView;

    const/high16 v1, 0x41f00000    # 30.0f

    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dip2px(F)I

    move-result v2

    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dip2px(F)I

    move-result v0

    invoke-virtual {p0, p1, v2, v0}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->addView(Landroid/view/View;II)V

    return-void

    :array_0
    .array-data 4
        -0x1
        -0xff6634
        -0xbbbc
        -0x996700
        -0x559934
        -0x7800
    .end array-data
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 3

    .line 132
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    .line 133
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object v1, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne v0, v1, :cond_0

    .line 134
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 136
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDrawable:Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;

    invoke-virtual {v1}, Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;->width()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    int-to-float v0, v0

    .line 137
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iget-object v2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDrawable:Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;

    invoke-virtual {v2}, Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;->height()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    .line 135
    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 139
    iget v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDegree:I

    int-to-float v0, v0

    iget-object v1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDrawable:Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;

    invoke-virtual {v1}, Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;->width()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDrawable:Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;

    invoke-virtual {v2}, Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;->height()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 140
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgressDrawable:Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;

    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/layout/internal/ProgressDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 141
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_0
    return-void
.end method

.method public getSpinnerStyle()Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;
    .locals 1

    .line 261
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

.method public onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onHorizontalDrag(FII)V
    .locals 0

    return-void
.end method

.method public onInitialized(Lcom/scwang/smartrefresh/layout/api/RefreshKernel;II)V
    .locals 0

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 3

    .line 110
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->getMeasuredWidth()I

    move-result p1

    .line 112
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-virtual {p2}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->getMeasuredWidth()I

    move-result p2

    .line 113
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-virtual {p3}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->getMeasuredHeight()I

    move-result p3

    .line 114
    div-int/lit8 p1, p1, 0x2

    div-int/lit8 p4, p2, 0x2

    sub-int p5, p1, p4

    .line 116
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    add-int v1, p5, p2

    const/4 v2, 0x0

    add-int/2addr p3, v2

    invoke-virtual {v0, p5, v2, v1, p3}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->layout(IIII)V

    .line 118
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p3}, Landroid/widget/ImageView;->getMeasuredWidth()I

    move-result p3

    .line 119
    iget-object p5, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {p5}, Landroid/widget/ImageView;->getMeasuredHeight()I

    move-result p5

    .line 120
    div-int/lit8 v0, p3, 0x2

    sub-int/2addr p1, v0

    sub-int/2addr p4, v0

    add-int v0, p4, p5

    .line 122
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-virtual {v1}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->getBottom()I

    move-result v1

    sub-int/2addr p2, p3

    div-int/lit8 p2, p2, 0x2

    sub-int/2addr v1, p2

    if-le v0, v1, :cond_0

    .line 123
    iget-object p4, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-virtual {p4}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->getBottom()I

    move-result p4

    sub-int/2addr p4, p2

    sub-int/2addr p4, p5

    .line 125
    :cond_0
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mImageView:Landroid/widget/ImageView;

    add-int/2addr p3, p1

    add-int/2addr p5, p4

    invoke-virtual {p2, p1, p4, p3, p5}, Landroid/widget/ImageView;->layout(IIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 93
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->onMeasure(II)V

    .line 94
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 95
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mImageView:Landroid/widget/ImageView;

    iget v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/high16 v3, 0x40000000    # 2.0f

    .line 96
    invoke-static {v2, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 97
    invoke-static {v0, v3}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 95
    invoke-virtual {v1, v2, v0}, Landroid/widget/ImageView;->measure(II)V

    .line 99
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    .line 100
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    const/high16 v2, -0x80000000

    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 99
    invoke-virtual {v0, v1, p2}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->measure(II)V

    .line 103
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getMeasuredWidth()I

    move-result v0

    iget-object v1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-virtual {v1}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->getMeasuredHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 104
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mImageView:Landroid/widget/ImageView;

    invoke-virtual {v1}, Landroid/widget/ImageView;->getMeasuredHeight()I

    move-result v1

    iget-object v2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-virtual {v2}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->getMeasuredHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 105
    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->resolveSize(II)I

    move-result p1

    invoke-static {v1, p2}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/scwang/smartrefresh/header/WaterDropHeader;->setMeasuredDimension(II)V

    return-void
.end method

.method public onPullingDown(FIII)V
    .locals 5

    .line 163
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    add-int/2addr p4, p3

    invoke-virtual {p1, p2, p4}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->updateComleteState(II)V

    .line 164
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->postInvalidate()V

    int-to-float p1, p2

    const/high16 p4, 0x3f800000    # 1.0f

    mul-float p1, p1, p4

    int-to-float v0, p3

    div-float/2addr p1, v0

    .line 168
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    float-to-double v1, p1

    const-wide v3, 0x3fd999999999999aL    # 0.4

    sub-double/2addr v1, v3

    const-wide/16 v3, 0x0

    .line 169
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    double-to-float p1, v1

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float p1, p1, v1

    const/high16 v1, 0x40400000    # 3.0f

    div-float/2addr p1, v1

    .line 170
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    sub-int/2addr p2, p3

    int-to-float p2, p2

    const/high16 p3, 0x40000000    # 2.0f

    mul-float v1, v0, p3

    .line 171
    invoke-static {p2, v1}, Ljava/lang/Math;->min(FF)F

    move-result p2

    div-float/2addr p2, v0

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const/high16 v1, 0x40800000    # 4.0f

    div-float/2addr p2, v1

    float-to-double v1, p2

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    .line 173
    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    sub-double/2addr v1, v3

    double-to-float p2, v1

    mul-float p2, p2, p3

    const v1, 0x3f4ccccd    # 0.8f

    mul-float v2, p1, v1

    const v3, 0x3ecccccd    # 0.4f

    mul-float v3, v3, p1

    const/high16 v4, -0x41800000    # -0.25f

    add-float/2addr v3, v4

    mul-float p2, p2, p3

    add-float/2addr v3, p2

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float v3, v3, p2

    .line 177
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->showArrow(Z)V

    .line 178
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result p3

    invoke-virtual {p2, v0, p3}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setStartEndTrim(FF)V

    .line 179
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-static {p4, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setArrowScale(F)V

    .line 180
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mProgress:Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;

    invoke-virtual {p1, v3}, Lcom/scwang/smartrefresh/header/internal/MaterialProgressDrawable;->setProgressRotation(F)V

    return-void
.end method

.method public onReleasing(FIII)V
    .locals 1

    .line 185
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object v0, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-eq p1, v0, :cond_0

    .line 186
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    const/4 v0, 0x0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    add-int/2addr p3, p4

    invoke-virtual {p1, p2, p3}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->updateComleteState(II)V

    .line 187
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->postInvalidate()V

    :cond_0
    return-void
.end method

.method public onStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;II)V
    .locals 2

    .line 216
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-virtual {p2}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->createAnimator()Landroid/animation/Animator;

    move-result-object p2

    .line 217
    new-instance p3, Lcom/scwang/smartrefresh/header/WaterDropHeader$1;

    invoke-direct {p3, p0}, Lcom/scwang/smartrefresh/header/WaterDropHeader$1;-><init>(Lcom/scwang/smartrefresh/header/WaterDropHeader;)V

    invoke-virtual {p2, p3}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 228
    invoke-virtual {p2}, Landroid/animation/Animator;->start()V

    .line 229
    invoke-interface {p1}, Lcom/scwang/smartrefresh/layout/api/RefreshLayout;->getLayout()Landroid/view/ViewGroup;

    move-result-object p2

    new-instance p3, Lcom/scwang/smartrefresh/header/WaterDropHeader$2;

    invoke-direct {p3, p0, p1}, Lcom/scwang/smartrefresh/header/WaterDropHeader$2;-><init>(Lcom/scwang/smartrefresh/header/WaterDropHeader;Lcom/scwang/smartrefresh/layout/api/RefreshLayout;)V

    const-wide/16 v0, 0x64

    invoke-virtual {p2, p3, v0, v1}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public onStateChanged(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Lcom/scwang/smartrefresh/layout/constant/RefreshState;Lcom/scwang/smartrefresh/layout/constant/RefreshState;)V
    .locals 0

    .line 193
    iput-object p3, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    .line 194
    sget-object p1, Lcom/scwang/smartrefresh/header/WaterDropHeader$3;->$SwitchMap$com$scwang$smartrefresh$layout$constant$RefreshState:[I

    invoke-virtual {p3}, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->ordinal()I

    move-result p2

    aget p1, p1, p2

    const/4 p2, 0x1

    const/4 p3, 0x0

    if-eq p1, p2, :cond_3

    const/4 p2, 0x2

    if-eq p1, p2, :cond_2

    const/4 p2, 0x4

    if-eq p1, p2, :cond_1

    const/4 p2, 0x6

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 209
    :cond_0
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->setVisibility(I)V

    goto :goto_0

    .line 204
    :cond_1
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-virtual {p1, p3}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->setVisibility(I)V

    goto :goto_0

    .line 199
    :cond_2
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-virtual {p1, p3}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->setVisibility(I)V

    goto :goto_0

    .line 196
    :cond_3
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    invoke-virtual {p1, p3}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method public varargs setPrimaryColors([I)V
    .locals 2

    .line 248
    array-length v0, p1

    if-lez v0, :cond_0

    .line 249
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/WaterDropHeader;->mWaterDropView:Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;

    const/4 v1, 0x0

    aget p1, p1, v1

    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/header/waterdrop/WaterDropView;->setIndicatorColor(I)V

    :cond_0
    return-void
.end method

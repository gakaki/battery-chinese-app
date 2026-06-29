.class public Lcom/scwang/smartrefresh/header/DeliveryHeader;
.super Landroid/view/View;
.source "DeliveryHeader.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/api/RefreshHeader;


# instance fields
.field private mAppreciation:F

.field private mBoxDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

.field private mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

.field private mCloudX1:I

.field private mCloudX2:I

.field private mCloudX3:I

.field private mHeaderHeight:I

.field private mPaint:Landroid/graphics/Paint;

.field private mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

.field private mUmbrellaDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 46
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 47
    invoke-direct {p0, p1, v0}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 51
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 52
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 56
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 57
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 63
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 64
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method private calculateFrame(I)V
    .locals 2

    .line 173
    iget v0, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX1:I

    const/high16 v1, 0x41100000    # 9.0f

    invoke-static {v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX1:I

    .line 174
    iget v0, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX2:I

    const/high16 v1, 0x40a00000    # 5.0f

    invoke-static {v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX2:I

    .line 175
    iget v0, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX3:I

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX3:I

    .line 176
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v0}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 177
    iget v1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX1:I

    add-int/2addr p1, v0

    if-le v1, p1, :cond_0

    neg-int v1, v0

    .line 178
    iput v1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX1:I

    .line 180
    :cond_0
    iget v1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX2:I

    if-le v1, p1, :cond_1

    neg-int v1, v0

    .line 181
    iput v1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX2:I

    .line 183
    :cond_1
    iget v1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX3:I

    if-le v1, p1, :cond_2

    neg-int p1, v0

    .line 184
    iput p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX3:I

    .line 187
    :cond_2
    iget p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mAppreciation:F

    const v0, 0x3dcccccd    # 0.1f

    add-float/2addr p1, v0

    iput p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mAppreciation:F

    .line 188
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->invalidate()V

    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 8

    .line 74
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mPaint:Landroid/graphics/Paint;

    const/4 p2, 0x1

    .line 75
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const/high16 p1, 0x43160000    # 150.0f

    .line 77
    invoke-static {p1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->setMinimumHeight(I)V

    .line 79
    new-instance p1, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-direct {p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;-><init>()V

    iput-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    const-string v0, "M63,0.1A22.6,22.4 0,0 0,42.1 14.2,17.3 17.3,0 0,0 30.9,10.2 17.3,17.3 0,0 0,13.7 25.8,8.8 8.8,0 0,0 8.7,24.2 8.8,8.8 0,0 0,0 32h99a7.9,7.9 0,0 0,0 -0.6,7.9 7.9,0 0,0 -7.9,-7.9 7.9,7.9 0,0 0,-5.8 2.6,22.6 22.4,0 0,0 0.3,-3.6A22.6,22.4 0,0 0,63 0.1Z"

    .line 80
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserPaths([Ljava/lang/String;)V

    .line 81
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    new-array p2, p2, [I

    const/4 v0, 0x0

    const/4 v1, -0x1

    aput v1, p2, v0

    invoke-virtual {p1, p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserColors([I)V

    .line 82
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    const/high16 p2, 0x41a00000    # 20.0f

    invoke-static {p2}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->setGeometricHeight(I)V

    .line 83
    new-instance p1, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-direct {p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;-><init>()V

    iput-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mUmbrellaDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    const-string v0, "M113.91,328.86 L119.02,331.02 134.86,359.02 133.99,359.02ZM2.18,144.52c-3.67,-76.84 49.96,-122.23 96.3,-134.98 6.03,0.21 7.57,0.59 13.23,3.9 0.19,1.7 0.25,2.17 -0.41,3.98 -47.88,37.64 -55.13,79.65 -68.07,137.22C37.56,194.8 16.18,191.4 2.18,144.52Z"

    const-string v1, "m133.99,359.02 l-0.71,-26.66 2.6,0.26 -1.02,26.4zM119.02,331.02c-3.39,-0.99 -8.53,-3.03 -8.72,-6.61 0,-0.81 -2.02,-3.63 -4.49,-6.27C88.05,299.71 7.29,218.46 2.18,144.52c17.67,43.57 33.35,45.33 41.05,10.12 0.13,-70.78 33.78,-125.48 68.07,-137.22 2.34,3.33 4.11,4.81 8.14,7.8 -22.02,65.69 -23.25,84.11 -24.14,150.23 -8.68,29.57 -37.44,32.81 -52.07,-20.81 14.12,64.06 31.66,101.57 60.64,147.13 6.2,8.38 14.74,18.4 15.15,29.25zM98.48,9.54c4.59,-1.5 17.8,-4.6 33.87,-5.07 0.95,0.95 1.38,1.91 1.14,2.91 -8.81,1.34 -16.36,3.1 -21.78,6.06 -2.53,-1.27 -7.82,-3.26 -13.23,-3.9z"

    const-string v2, "m119.02,331.02c-1.29,-7.57 -4.22,-12.31 -6.54,-15.79 -36.86,-54.89 -63.48,-98.79 -69.25,-160.59 19.89,45.9 41.27,48.65 52.07,20.81 -1.95,-52.55 -8.04,-91.2 24.14,-150.23 10.47,-0.28 16.85,0.17 30.66,-0.34 40.19,60.54 24.92,135.95 22.16,149.57 -13.9,53.18 -66.91,34.12 -76.96,1 11.54,50.55 20.28,89.27 30,135.97 4.12,10.03 5.37,10.37 5.06,21.35 -2.82,-0.22 -8.22,-1.01 -11.35,-1.75z"

    const-string v3, "m172.27,174.45c4.91,-51.6 -1.8,-105.99 -22.16,-149.57 2.51,-3.42 3.25,-4.36 6.59,-6.04 47.91,22.5 77.5,62.66 68.9,139.94 -16.53,49.7 -45.39,52.78 -53.33,15.68zM154.36,13.39c-6.65,-2.73 -11.65,-4.27 -20.87,-6.01 -0.25,-1.02 -0.71,-2.21 -1.14,-2.91 16.31,-0.22 27.58,2.29 37.27,4.82 -5.49,0.42 -11.39,1.87 -15.26,4.11z"

    const-string v4, "m133.99,359.02 l14.98,-28.13 2.24,-0.75 -16.34,28.88zM141.15,332.65c0.01,-11.71 2.3,-14.29 4.13,-21.52 11.82,-46.68 16.09,-77.45 26.98,-136.68 12.18,38.55 37.7,23.31 53.33,-15.68 -4.01,53.72 -43.68,121.28 -68.8,155.25 -6.17,9.5 -8.27,16.22 -5.59,16.12 -3.69,1.47 -6.24,2.05 -10.05,2.51z"

    const-string v5, "m225.59,158.77c1.61,-52.44 -22.26,-117.1 -68.9,-139.94 -1.48,-2.24 -1.63,-2.16 -2.34,-5.44 3.7,-3.42 9.42,-4.82 15.26,-4.11 48.59,9.81 103.07,66.75 96.62,132.26 -9.7,45.68 -35.45,51.78 -40.64,17.24z"

    const-string v6, "m156.48,313.99c32.9,-59.38 53.82,-87.19 69.12,-155.22 12.23,38.4 28.73,22.32 40.64,-17.24 -2.11,50.59 -43.12,112.84 -99.62,171.38 -4.57,4.73 -8.31,9.42 -8.31,10.4 -0,2.28 -3.52,5.43 -7.1,6.82 -4.65,0.73 2.08,-12.86 5.27,-16.15z"

    const-string v7, "M130.37,332.77C129.51,321.51 128.56,320.77 125.3,311.42 113.97,281.37 101.34,222.24 95.3,175.45c16.48,38.98 60.02,33.39 76.96,-1 -5.91,58.92 -10.85,88.45 -27.42,138.74 -1.67,6.75 -2.67,11.63 -3.7,19.46 -2.94,0.45 -6.48,0.45 -10.78,0.12zM119.44,25.22c-3.52,-1.25 -6.98,-3.72 -8.14,-7.8 -0.44,-1.53 -0.24,-2.79 0.41,-3.98 2.48,-4.55 14.53,-6.26 21.78,-6.06 5.29,0.15 14.87,0.72 20.87,6.01 1.82,1.61 2.74,3.95 2.34,5.44 -0.76,2.83 -4.21,5.19 -6.59,6.04 -7.49,2.68 -22.62,3.2 -30.66,0.34z"

    .line 84
    filled-new-array/range {v0 .. v7}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserPaths([Ljava/lang/String;)V

    .line 94
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mUmbrellaDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    const/16 p2, 0x8

    new-array p2, p2, [I

    fill-array-data p2, :array_0

    invoke-virtual {p1, p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserColors([I)V

    .line 104
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mUmbrellaDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    const/high16 p2, 0x43480000    # 200.0f

    invoke-static {p2}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->setGeometricWidth(I)V

    .line 105
    new-instance p1, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-direct {p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;-><init>()V

    iput-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mBoxDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    const-string p2, "M0,17.5 L3.1,29.8 2.9,76.4 47.5,93 92.8,76.2V29.9L94.9,18.1 47.4,0.5Z"

    const-string v0, "M3.1,29.8 L47.8,46.4 47.5,93 2.9,76.4ZM0,17.5 L47.9,35.4 47.8,46.4 0.2,28.8Z"

    const-string v1, "m56.5,17.8c0,2.1 -3.8,3.8 -8.5,3.8 -4.7,0 -8.5,-1.7 -8.5,-3.8 0,-2.1 3.8,-3.8 8.5,-3.8 4.7,0 8.5,1.7 8.5,3.8zM3.1,29.8 L3.1,34.7l44.7,16.9 0,-5.1z"

    const-string v2, "M47.9,35.4 L47.5,93 92.8,76.2V29.9l2.2,-0.8 0,-10.9z"

    const-string v3, "M82.6,80 L92.8,62.4 92.8,76.2ZM47.6,79.8 L59.8,88.4 47.5,93ZM47.8,46.4 L92.8,29.9 92.8,34.2 47.8,51.6Z"

    .line 106
    filled-new-array {p2, v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserPaths([Ljava/lang/String;)V

    .line 113
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mBoxDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    const/4 p2, 0x5

    new-array p2, p2, [I

    fill-array-data p2, :array_1

    invoke-virtual {p1, p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserColors([I)V

    .line 120
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mBoxDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    const/high16 p2, 0x42480000    # 50.0f

    invoke-static {p2}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->setGeometricWidth(I)V

    .line 124
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->isInEditMode()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 125
    sget-object p1, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    iput-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    const/high16 p1, 0x42c80000    # 100.0f

    .line 126
    iput p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mAppreciation:F

    .line 127
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->width()I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x40600000    # 3.5f

    mul-float p1, p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX1:I

    .line 128
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->width()I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x3f000000    # 0.5f

    mul-float p1, p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX2:I

    .line 129
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->width()I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x40000000    # 2.0f

    mul-float p1, p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX3:I

    :cond_0
    return-void

    :array_0
    .array-data 4
        -0x6d2015
        -0x922f17
        -0xb03c19
        -0xd0491a
        -0xda5622
        -0xee541c
        -0xf16428
        -0xbf481f
    .end array-data

    :array_1
    .array-data 4
        -0x74eb9
        -0xd68c4
        -0x127fd0
        -0x13faf
        -0x852b7
    .end array-data
.end method


# virtual methods
.method public getSpinnerStyle()Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;
    .locals 1

    .line 236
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
    .locals 8

    .line 135
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->getWidth()I

    move-result v0

    .line 136
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->getHeight()I

    move-result v1

    .line 138
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getSaveCount()I

    move-result v2

    .line 139
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 141
    iget v3, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mHeaderHeight:I

    div-int/lit8 v3, v3, 0xd

    int-to-double v3, v3

    iget v5, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mAppreciation:F

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double v3, v3, v5

    double-to-int v3, v3

    .line 143
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object v5, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-eq v4, v5, :cond_0

    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object v5, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->RefreshFinish:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne v4, v5, :cond_1

    .line 145
    :cond_0
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v4}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    iget v5, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX1:I

    iget v6, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mHeaderHeight:I

    div-int/lit8 v6, v6, 0x3

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 146
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v4, p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 147
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v4}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    iget v5, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX2:I

    iget v6, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mHeaderHeight:I

    div-int/lit8 v6, v6, 0x2

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 148
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v4, p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 149
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v4}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    iget v5, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX3:I

    iget v6, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mHeaderHeight:I

    mul-int/lit8 v6, v6, 0x2

    div-int/lit8 v6, v6, 0x3

    invoke-virtual {v4, v5, v6}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 150
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v4, p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->draw(Landroid/graphics/Canvas;)V

    const/high16 v4, 0x40a00000    # 5.0f

    .line 151
    iget v5, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mAppreciation:F

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v5, v5, v4

    div-int/lit8 v4, v0, 0x2

    int-to-float v4, v4

    iget v6, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mHeaderHeight:I

    div-int/lit8 v6, v6, 0x2

    iget-object v7, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mUmbrellaDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v7}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->height()I

    move-result v7

    sub-int/2addr v6, v7

    int-to-float v6, v6

    invoke-virtual {p1, v5, v4, v6}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 152
    invoke-direct {p0, v0}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->calculateFrame(I)V

    .line 155
    :cond_1
    iget v4, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mHeaderHeight:I

    div-int/lit8 v5, v4, 0x2

    sub-int/2addr v1, v5

    add-int/2addr v1, v3

    .line 156
    div-int/lit8 v4, v4, 0x2

    iget-object v3, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mBoxDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v3}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->height()I

    move-result v3

    sub-int/2addr v4, v3

    add-int/2addr v4, v1

    iget v3, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mHeaderHeight:I

    div-int/lit8 v3, v3, 0x2

    iget-object v5, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mBoxDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    .line 157
    invoke-virtual {v5}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->height()I

    move-result v5

    sub-int/2addr v3, v5

    iget v5, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mAppreciation:F

    const/high16 v6, 0x42c80000    # 100.0f

    mul-float v5, v5, v6

    invoke-static {v5}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(II)I

    move-result v3

    sub-int/2addr v4, v3

    .line 158
    iget-object v3, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mBoxDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v3}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    div-int/lit8 v0, v0, 0x2

    iget-object v5, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mBoxDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v5}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->width()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    sub-int v5, v0, v5

    iget-object v7, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mBoxDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v7}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->height()I

    move-result v7

    div-int/lit8 v7, v7, 0x4

    sub-int/2addr v4, v7

    invoke-virtual {v3, v5, v4}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 159
    iget-object v3, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mBoxDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v3, p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 161
    iget-object v3, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object v4, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-eq v3, v4, :cond_2

    iget-object v3, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object v4, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->RefreshFinish:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne v3, v4, :cond_3

    .line 163
    :cond_2
    iget-object v3, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mUmbrellaDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v3}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    .line 164
    iget v4, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mHeaderHeight:I

    sub-int/2addr v1, v4

    iget v5, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mAppreciation:F

    mul-float v5, v5, v6

    invoke-static {v5}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/2addr v1, v4

    .line 165
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mUmbrellaDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v4}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v0, v5

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    sub-int/2addr v1, v3

    invoke-virtual {v4, v0, v1}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 166
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mUmbrellaDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {v0, p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 169
    :cond_3
    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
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

    .line 251
    iput p2, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mHeaderHeight:I

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 69
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->resolveSize(II)I

    move-result p1

    .line 70
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-static {v0, p2}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->resolveSize(II)I

    move-result p2

    .line 69
    invoke-virtual {p0, p1, p2}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->setMeasuredDimension(II)V

    return-void
.end method

.method public onPullingDown(FIII)V
    .locals 1

    .line 207
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object p3, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-eq p2, p3, :cond_0

    .line 208
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mBoxDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object p2

    const/high16 p3, 0x437f0000    # 255.0f

    const/4 p4, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p1, v0

    invoke-static {p4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    sub-float/2addr v0, p1

    mul-float v0, v0, p3

    float-to-int p1, v0

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    :cond_0
    return-void
.end method

.method public onReleasing(FIII)V
    .locals 1

    .line 214
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object p3, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-eq p2, p3, :cond_0

    .line 215
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mBoxDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object p2

    const/high16 p3, 0x437f0000    # 255.0f

    const/4 p4, 0x0

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr p1, v0

    invoke-static {p4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    sub-float/2addr v0, p1

    mul-float v0, v0, p3

    float-to-int p1, v0

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    :cond_0
    return-void
.end method

.method public onStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;II)V
    .locals 0

    .line 256
    sget-object p1, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    iput-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    .line 257
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->invalidate()V

    return-void
.end method

.method public onStateChanged(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Lcom/scwang/smartrefresh/layout/constant/RefreshState;Lcom/scwang/smartrefresh/layout/constant/RefreshState;)V
    .locals 0

    .line 221
    iput-object p3, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    .line 222
    sget-object p1, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->None:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne p3, p1, :cond_0

    const/4 p1, 0x0

    .line 223
    iput p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mAppreciation:F

    .line 224
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-virtual {p1}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result p1

    neg-int p1, p1

    iput p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX3:I

    iput p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX2:I

    iput p1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudX1:I

    :cond_0
    return-void
.end method

.method public varargs setPrimaryColors([I)V
    .locals 4

    .line 241
    array-length v0, p1

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 242
    aget v1, p1, v0

    invoke-virtual {p0, v1}, Lcom/scwang/smartrefresh/header/DeliveryHeader;->setBackgroundColor(I)V

    .line 243
    array-length v1, p1

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    .line 244
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/DeliveryHeader;->mCloudDrawable:Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    new-array v3, v2, [I

    aget p1, p1, v2

    aput p1, v3, v0

    invoke-virtual {v1, v3}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserColors([I)V

    :cond_0
    return-void
.end method

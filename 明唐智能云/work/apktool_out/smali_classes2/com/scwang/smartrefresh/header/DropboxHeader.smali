.class public Lcom/scwang/smartrefresh/header/DropboxHeader;
.super Landroid/view/View;
.source "DropboxHeader.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/api/RefreshHeader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;
    }
.end annotation


# instance fields
.field private mAccentColor:I

.field private mBoxBody:Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;

.field private mDrawable1:Landroid/graphics/drawable/Drawable;

.field private mDrawable2:Landroid/graphics/drawable/Drawable;

.field private mDrawable3:Landroid/graphics/drawable/Drawable;

.field private mDropOutAnimator:Landroid/animation/ValueAnimator;

.field private mDropOutOverFlow:Z

.field private mDropOutPercent:F

.field private mHeaderHeight:I

.field private mPaint:Landroid/graphics/Paint;

.field private mPath:Landroid/graphics/Path;

.field private mReboundAnimator:Landroid/animation/ValueAnimator;

.field private mReboundPercent:F

.field private mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 57
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 58
    invoke-direct {p0, p1, v0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 62
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 63
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/DropboxHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 67
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 68
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/DropboxHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 74
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/DropboxHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$102(Lcom/scwang/smartrefresh/header/DropboxHeader;F)F
    .locals 0

    .line 36
    iput p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundPercent:F

    return p1
.end method

.method static synthetic access$200(Lcom/scwang/smartrefresh/header/DropboxHeader;)Lcom/scwang/smartrefresh/layout/constant/RefreshState;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    return-object p0
.end method

.method static synthetic access$300(Lcom/scwang/smartrefresh/header/DropboxHeader;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutAnimator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method static synthetic access$400(Lcom/scwang/smartrefresh/header/DropboxHeader;)F
    .locals 0

    .line 36
    iget p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutPercent:F

    return p0
.end method

.method static synthetic access$402(Lcom/scwang/smartrefresh/header/DropboxHeader;F)F
    .locals 0

    .line 36
    iput p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutPercent:F

    return p1
.end method

.method static synthetic access$502(Lcom/scwang/smartrefresh/header/DropboxHeader;Z)Z
    .locals 0

    .line 36
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutOverFlow:Z

    return p1
.end method

.method static synthetic access$600(Lcom/scwang/smartrefresh/header/DropboxHeader;)Landroid/animation/ValueAnimator;
    .locals 0

    .line 36
    iget-object p0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundAnimator:Landroid/animation/ValueAnimator;

    return-object p0
.end method

.method private generateBoxBody(III)Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;
    .locals 2

    .line 282
    div-int/lit8 v0, p3, 0x2

    .line 283
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mBoxBody:Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;

    invoke-virtual {v1, p1, p2, p3, v0}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->measure(IIII)Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;

    move-result-object p1

    return-object p1
.end method

.method private generateBoxBodyPath(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)Landroid/graphics/Path;
    .locals 5

    .line 342
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 344
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$900(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1400(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 345
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1300(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 346
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1100(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1400(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 347
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1100(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1500(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iget v3, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundPercent:F

    mul-float v2, v2, v3

    add-float/2addr v1, v2

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$700(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1100(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v3

    int-to-float v3, v3

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 348
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1200(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 349
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$900(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 350
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$900(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1500(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    iget v3, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundPercent:F

    mul-float v2, v2, v3

    sub-float/2addr v1, v2

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$700(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$900(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v3

    int-to-float v3, v3

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1400(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 352
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    .line 353
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    return-object p1
.end method

.method private generateBoxCoverPath(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)Landroid/graphics/Path;
    .locals 12

    .line 288
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 289
    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v0

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$900(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    sub-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x4

    div-int/lit8 v0, v0, 0x5

    .line 291
    iget v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundPercent:F

    float-to-double v1, v1

    const-wide v3, 0x3ff41b2f769cf0e0L    # 1.2566370614359172

    mul-double v1, v1, v3

    int-to-float v0, v0

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    div-double v3, v1, v3

    const-wide v5, 0x3ff0c152382d7365L    # 1.0471975511965976

    sub-double v3, v5, v3

    .line 296
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v7, v7

    mul-float v7, v7, v0

    .line 297
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v8, v8

    mul-float v8, v8, v0

    .line 298
    iget-object v9, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$900(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v10

    int-to-float v10, v10

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v9, v10, v11}, Landroid/graphics/Path;->moveTo(FF)V

    .line 299
    iget-object v9, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v10

    int-to-float v10, v10

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1200(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v11

    int-to-float v11, v11

    invoke-virtual {v9, v10, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 300
    iget-object v9, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v10, v7

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1200(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v11

    int-to-float v11, v11

    sub-float/2addr v11, v8

    invoke-virtual {v9, v10, v11}, Landroid/graphics/Path;->lineTo(FF)V

    .line 301
    iget-object v9, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$900(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v10

    int-to-float v10, v10

    sub-float/2addr v10, v7

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v8

    invoke-virtual {v9, v10, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 302
    iget-object v7, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->close()V

    add-double/2addr v1, v5

    .line 307
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v5, v5, v0

    .line 308
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v6, v6

    mul-float v6, v6, v0

    .line 309
    iget-object v7, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$900(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v8

    int-to-float v8, v8

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->moveTo(FF)V

    .line 310
    iget-object v7, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v8

    int-to-float v8, v8

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1300(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v9

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1200(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v10

    add-int/2addr v9, v10

    div-int/lit8 v9, v9, 0x2

    int-to-float v9, v9

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 311
    iget-object v7, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v8, v5

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1300(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v9

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1200(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v10

    add-int/2addr v9, v10

    div-int/lit8 v9, v9, 0x2

    int-to-float v9, v9

    add-float/2addr v9, v6

    invoke-virtual {v7, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 312
    iget-object v7, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$900(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v8

    int-to-float v8, v8

    sub-float/2addr v8, v5

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v5, v6

    invoke-virtual {v7, v8, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 313
    iget-object v5, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->close()V

    .line 318
    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v5, v5, v0

    .line 319
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float v3, v3, v0

    .line 320
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1100(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v6

    int-to-float v6, v6

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v4, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 321
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v6

    int-to-float v6, v6

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1200(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v4, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 322
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v5

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1200(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v7

    int-to-float v7, v7

    sub-float/2addr v7, v3

    invoke-virtual {v4, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 323
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1100(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v6, v5

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v5, v3

    invoke-virtual {v4, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 324
    iget-object v3, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 329
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float v3, v3, v0

    .line 330
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    double-to-float v1, v1

    mul-float v0, v0, v1

    .line 331
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1100(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 332
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1300(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v4

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1200(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v5

    add-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 333
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v3

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1300(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v4

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1200(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v5

    add-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    add-float/2addr v4, v0

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 334
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1100(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v2, v3

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result p1

    int-to-float p1, p1

    add-float/2addr p1, v0

    invoke-virtual {v1, v2, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 335
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    .line 337
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    return-object p1
.end method

.method private generateClipPath(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;I)Landroid/graphics/Path;
    .locals 4

    .line 269
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 270
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 271
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$900(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 272
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1000(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$700(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 273
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$1100(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 274
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    int-to-float p2, p2

    invoke-static {p1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$800(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p2, p1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 275
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {p1, p2, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 276
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    .line 277
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    return-object p1
.end method

.method private generateSideLength()I
    .locals 1

    .line 264
    iget v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mHeaderHeight:I

    div-int/lit8 v0, v0, 0x5

    return v0
.end method

.method private initAnimator()V
    .locals 5

    .line 160
    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    const/4 v1, 0x3

    new-array v1, v1, [F

    .line 161
    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundAnimator:Landroid/animation/ValueAnimator;

    .line 162
    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 163
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundAnimator:Landroid/animation/ValueAnimator;

    const-wide/16 v2, 0x12c

    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 164
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundAnimator:Landroid/animation/ValueAnimator;

    new-instance v4, Lcom/scwang/smartrefresh/header/DropboxHeader$1;

    invoke-direct {v4, p0}, Lcom/scwang/smartrefresh/header/DropboxHeader$1;-><init>(Lcom/scwang/smartrefresh/header/DropboxHeader;)V

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 171
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundAnimator:Landroid/animation/ValueAnimator;

    new-instance v4, Lcom/scwang/smartrefresh/header/DropboxHeader$2;

    invoke-direct {v4, p0}, Lcom/scwang/smartrefresh/header/DropboxHeader$2;-><init>(Lcom/scwang/smartrefresh/header/DropboxHeader;)V

    invoke-virtual {v1, v4}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    const/4 v1, 0x2

    new-array v1, v1, [F

    .line 182
    fill-array-data v1, :array_1

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutAnimator:Landroid/animation/ValueAnimator;

    .line 183
    invoke-virtual {v1, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 184
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 185
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/scwang/smartrefresh/header/DropboxHeader$3;

    invoke-direct {v1, p0}, Lcom/scwang/smartrefresh/header/DropboxHeader$3;-><init>(Lcom/scwang/smartrefresh/header/DropboxHeader;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 201
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutAnimator:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/scwang/smartrefresh/header/DropboxHeader$4;

    invoke-direct {v1, p0}, Lcom/scwang/smartrefresh/header/DropboxHeader$4;-><init>(Lcom/scwang/smartrefresh/header/DropboxHeader;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 9

    .line 84
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPath:Landroid/graphics/Path;

    .line 85
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPaint:Landroid/graphics/Paint;

    .line 86
    new-instance v0, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;-><init>(Lcom/scwang/smartrefresh/header/DropboxHeader$1;)V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mBoxBody:Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;

    .line 87
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPaint:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    const v0, -0x915601

    .line 88
    iput v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mAccentColor:I

    const v0, -0xd7c9bb

    .line 89
    invoke-virtual {p0, v0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->setBackgroundColor(I)V

    const/high16 v0, 0x43160000    # 150.0f

    .line 90
    invoke-static {v0}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->setMinimumHeight(I)V

    .line 93
    sget-object v0, Lcom/scwang/smartrefresh/header/R$styleable;->DropboxHeader:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 94
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->DropboxHeader_dhDrawable1:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    const/4 v0, 0x2

    if-eqz p2, :cond_0

    .line 95
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->DropboxHeader_dhDrawable1:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable1:Landroid/graphics/drawable/Drawable;

    goto :goto_0

    .line 97
    :cond_0
    new-instance p2, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-direct {p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;-><init>()V

    const-string v2, "M3 2h18v20h-18z"

    const-string v3, "m4,1c-1.105,0 -2,0.895 -2,2v3,11 3,1c0,1.105 0.895,2 2,2h2,12 2c1.105,0 2,-0.895 2,-2v-1,-3 -11,-3c0,-1.105 -0.895,-2 -2,-2h-2,-12 -2zM3.5,3h1c0.276,0 0.5,0.224 0.5,0.5v1c0,0.276 -0.224,0.5 -0.5,0.5h-1c-0.276,0 -0.5,-0.224 -0.5,-0.5v-1c0,-0.276 0.224,-0.5 0.5,-0.5zM19.5,3h1c0.276,0 0.5,0.224 0.5,0.5v1c0,0.276 -0.224,0.5 -0.5,0.5h-1c-0.276,0 -0.5,-0.224 -0.5,-0.5v-1c0,-0.276 0.224,-0.5 0.5,-0.5zM3.5,6h1c0.276,0 0.5,0.224 0.5,0.5v1c0,0.276 -0.224,0.5 -0.5,0.5h-1c-0.276,0 -0.5,-0.224 -0.5,-0.5v-1c0,-0.276 0.224,-0.5 0.5,-0.5zM19.5,6h1c0.276,0 0.5,0.224 0.5,0.5v1c0,0.276 -0.224,0.5 -0.5,0.5h-1c-0.276,0 -0.5,-0.224 -0.5,-0.5v-1c0,-0.276 0.224,-0.5 0.5,-0.5zM3.5,9h1c0.276,0 0.5,0.224 0.5,0.5v1c0,0.276 -0.224,0.5 -0.5,0.5h-1c-0.276,0 -0.5,-0.224 -0.5,-0.5v-1c0,-0.276 0.224,-0.5 0.5,-0.5zM19.5,9h1c0.276,0 0.5,0.224 0.5,0.5v1c0,0.276 -0.224,0.5 -0.5,0.5h-1c-0.276,0 -0.5,-0.224 -0.5,-0.5v-1c0,-0.276 0.224,-0.5 0.5,-0.5zM3.5,12h1c0.276,0 0.5,0.224 0.5,0.5v1c0,0.276 -0.224,0.5 -0.5,0.5h-1c-0.276,0 -0.5,-0.224 -0.5,-0.5v-1c0,-0.276 0.224,-0.5 0.5,-0.5zM19.5,12h1c0.276,0 0.5,0.224 0.5,0.5v1c0,0.276 -0.224,0.5 -0.5,0.5h-1c-0.276,0 -0.5,-0.224 -0.5,-0.5v-1c0,-0.276 0.224,-0.5 0.5,-0.5zM3.5,15h1c0.276,0 0.5,0.224 0.5,0.5v1c0,0.276 -0.224,0.5 -0.5,0.5h-1c-0.276,0 -0.5,-0.224 -0.5,-0.5v-1c0,-0.276 0.224,-0.5 0.5,-0.5zM19.5,15h1c0.276,0 0.5,0.224 0.5,0.5v1c0,0.276 -0.224,0.5 -0.5,0.5h-1c-0.276,0 -0.5,-0.224 -0.5,-0.5v-1c0,-0.276 0.224,-0.5 0.5,-0.5zM3.5,18h1c0.276,0 0.5,0.224 0.5,0.5v1c0,0.276 -0.224,0.5 -0.5,0.5h-1c-0.276,0 -0.5,-0.224 -0.5,-0.5v-1c0,-0.276 0.224,-0.5 0.5,-0.5zM19.5,18h1c0.276,0 0.5,0.224 0.5,0.5v1c0,0.276 -0.224,0.5 -0.5,0.5h-1c-0.276,0 -0.5,-0.224 -0.5,-0.5v-1c0,-0.276 0.224,-0.5 0.5,-0.5z"

    .line 98
    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserPaths([Ljava/lang/String;)V

    new-array v2, v0, [I

    .line 102
    fill-array-data v2, :array_0

    invoke-virtual {p2, v2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserColors([I)V

    .line 106
    iput-object p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable1:Landroid/graphics/drawable/Drawable;

    .line 108
    :goto_0
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->DropboxHeader_dhDrawable2:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 109
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->DropboxHeader_dhDrawable2:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable2:Landroid/graphics/drawable/Drawable;

    goto :goto_1

    .line 111
    :cond_1
    new-instance p2, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-direct {p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;-><init>()V

    const-string v2, "M49,16.5l-14,-14l-27,0l0,53l41,0z"

    const-string v3, "m16,23.5h25c0.55,0 1,-0.45 1,-1 0,-0.55 -0.45,-1 -1,-1L16,21.5c-0.55,0 -1,0.45 -1,1 0,0.55 0.45,1 1,1z"

    const-string v4, "m16,15.5h10c0.55,0 1,-0.45 1,-1 0,-0.55 -0.45,-1 -1,-1L16,13.5c-0.55,0 -1,0.45 -1,1 0,0.55 0.45,1 1,1z"

    const-string v5, "M41,29.5L16,29.5c-0.55,0 -1,0.45 -1,1 0,0.55 0.45,1 1,1h25c0.55,0 1,-0.45 1,-1 0,-0.55 -0.45,-1 -1,-1z"

    const-string v6, "M41,37.5L16,37.5c-0.55,0 -1,0.45 -1,1 0,0.55 0.45,1 1,1h25c0.55,0 1,-0.45 1,-1 0,-0.55 -0.45,-1 -1,-1z"

    const-string v7, "M41,45.5L16,45.5c-0.55,0 -1,0.45 -1,1 0,0.55 0.45,1 1,1h25c0.55,0 1,-0.45 1,-1 0,-0.55 -0.45,-1 -1,-1z"

    const-string v8, "M49,16.5l-14,-14l0,14z"

    .line 112
    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserPaths([Ljava/lang/String;)V

    new-array v0, v0, [I

    .line 121
    fill-array-data v0, :array_1

    invoke-virtual {p2, v0}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserColors([I)V

    .line 125
    iput-object p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable2:Landroid/graphics/drawable/Drawable;

    .line 127
    :goto_1
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->DropboxHeader_dhDrawable3:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_2

    .line 128
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->DropboxHeader_dhDrawable3:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable3:Landroid/graphics/drawable/Drawable;

    goto :goto_2

    .line 130
    :cond_2
    new-instance p2, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;

    invoke-direct {p2}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;-><init>()V

    const-string v0, "M6.021,2.188L6.021,11.362C5.46,11.327 4.843,11.414 4.229,11.663C2.624,12.312 1.696,13.729 2.155,14.825C2.62,15.924 4.294,16.284 5.898,15.634C7.131,15.134 7.856,14.184 7.965,13.272L7.958,4.387L15.02,3.028L15.02,9.406C14.422,9.343 13.746,9.432 13.076,9.703C11.471,10.353 10.544,11.77 11.004,12.866C11.467,13.964 13.141,14.325 14.746,13.675C15.979,13.174 16.836,12.224 16.947,11.313L16.958,0.002L6.021,2.188L6.021,2.188Z"

    .line 131
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserPaths([Ljava/lang/String;)V

    new-array v0, v1, [I

    const/4 v1, 0x0

    const v2, -0x67289f

    aput v2, v0, v1

    .line 132
    invoke-virtual {p2, v0}, Lcom/scwang/smartrefresh/layout/internal/pathview/PathsDrawable;->parserColors([I)V

    .line 133
    iput-object p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable3:Landroid/graphics/drawable/Drawable;

    .line 135
    :goto_2
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    nop

    :array_0
    .array-data 4
        -0x130f0f
        -0x3bef8
    .end array-data

    :array_1
    .array-data 4
        -0x12b97
        -0x2a51a9
    .end array-data
.end method


# virtual methods
.method public getSpinnerStyle()Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;
    .locals 1

    .line 396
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

.method protected onAttachedToWindow()V
    .locals 0

    .line 140
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 141
    invoke-direct {p0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->initAnimator()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 2

    .line 146
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 147
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundAnimator:Landroid/animation/ValueAnimator;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 148
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 149
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    .line 150
    iput-object v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundAnimator:Landroid/animation/ValueAnimator;

    .line 152
    :cond_0
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutAnimator:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_1

    .line 153
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllUpdateListeners()V

    .line 154
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutAnimator:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->removeAllListeners()V

    .line 155
    iput-object v1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutAnimator:Landroid/animation/ValueAnimator;

    :cond_1
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 213
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->getWidth()I

    move-result v0

    .line 214
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->getHeight()I

    move-result v1

    .line 216
    invoke-direct {p0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->generateSideLength()I

    move-result v2

    .line 217
    invoke-direct {p0, v0, v1, v2}, Lcom/scwang/smartrefresh/header/DropboxHeader;->generateBoxBody(III)Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;

    move-result-object v1

    .line 219
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mAccentColor:I

    const/16 v4, 0x96

    invoke-static {v3, v4}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->setAlphaComponent(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 220
    invoke-direct {p0, v1}, Lcom/scwang/smartrefresh/header/DropboxHeader;->generateBoxBodyPath(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)Landroid/graphics/Path;

    move-result-object v2

    iget-object v3, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 222
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPaint:Landroid/graphics/Paint;

    iget v3, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mAccentColor:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 223
    invoke-direct {p0, v1}, Lcom/scwang/smartrefresh/header/DropboxHeader;->generateBoxCoverPath(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)Landroid/graphics/Path;

    move-result-object v2

    iget-object v3, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 225
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->isInEditMode()Z

    move-result v2

    if-eqz v2, :cond_0

    const/high16 v2, 0x40200000    # 2.5f

    .line 226
    iput v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutPercent:F

    .line 228
    :cond_0
    iget v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutPercent:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_1

    .line 229
    invoke-direct {p0, v1, v0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->generateClipPath(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;I)Landroid/graphics/Path;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 231
    iget v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutPercent:F

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 232
    iget-object v5, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable1:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v5}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    .line 233
    div-int/lit8 v0, v0, 0x2

    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    sub-int v6, v0, v6

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$700(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v7

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    sub-int/2addr v7, v8

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v8

    add-int/2addr v7, v8

    int-to-float v7, v7

    mul-float v7, v7, v2

    float-to-int v2, v7

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v7

    sub-int/2addr v2, v7

    invoke-virtual {v5, v6, v2}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 234
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable1:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 236
    iget v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutPercent:F

    sub-float/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 237
    iget-object v6, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable2:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v6

    .line 238
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    sub-int v7, v0, v7

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$700(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v8

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v9

    div-int/lit8 v9, v9, 0x2

    sub-int/2addr v8, v9

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v9

    add-int/2addr v8, v9

    int-to-float v8, v8

    mul-float v8, v8, v2

    float-to-int v2, v8

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v8

    sub-int/2addr v2, v8

    invoke-virtual {v6, v7, v2}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 239
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable2:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 241
    iget v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutPercent:F

    const/high16 v7, 0x40000000    # 2.0f

    sub-float/2addr v2, v7

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 242
    iget-object v3, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable3:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v3}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    .line 243
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    sub-int v4, v0, v4

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$700(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v7

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    sub-int/2addr v7, v8

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v8

    add-int/2addr v7, v8

    int-to-float v7, v7

    mul-float v7, v7, v2

    float-to-int v2, v7

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v7

    sub-int/2addr v2, v7

    invoke-virtual {v3, v4, v2}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 244
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable3:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 246
    iget-boolean v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutOverFlow:Z

    if-eqz v2, :cond_1

    .line 247
    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int v2, v0, v2

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$700(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v4

    invoke-virtual {v5}, Landroid/graphics/Rect;->height()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    sub-int/2addr v4, v7

    invoke-virtual {v5, v2, v4}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 248
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable1:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 250
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int v2, v0, v2

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$700(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v4

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v4, v5

    invoke-virtual {v6, v2, v4}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 251
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable2:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 253
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v0, v2

    invoke-static {v1}, Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;->access$700(Lcom/scwang/smartrefresh/header/DropboxHeader$BoxBody;)I

    move-result v1

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 254
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable3:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_1
    return-void
.end method

.method public onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I
    .locals 0

    const/4 p1, 0x0

    .line 427
    iput p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutPercent:F

    const/4 p1, 0x0

    return p1
.end method

.method public onHorizontalDrag(FII)V
    .locals 0

    return-void
.end method

.method public onInitialized(Lcom/scwang/smartrefresh/layout/api/RefreshKernel;II)V
    .locals 0

    .line 411
    iput p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mHeaderHeight:I

    .line 412
    invoke-direct {p0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->generateSideLength()I

    move-result p1

    .line 413
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable1:Landroid/graphics/drawable/Drawable;

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p3, p1, p1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 414
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable2:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p3, p3, p1, p1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 415
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDrawable3:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p3, p3, p1, p1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 79
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/header/DropboxHeader;->resolveSize(II)I

    move-result p1

    .line 80
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-static {v0, p2}, Lcom/scwang/smartrefresh/header/DropboxHeader;->resolveSize(II)I

    move-result p2

    .line 79
    invoke-virtual {p0, p1, p2}, Lcom/scwang/smartrefresh/header/DropboxHeader;->setMeasuredDimension(II)V

    return-void
.end method

.method public onPullingDown(FIII)V
    .locals 1

    .line 370
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    sget-object v0, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->Refreshing:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-eq p1, v0, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    const/4 v0, 0x0

    sub-int/2addr p2, p3

    .line 371
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    mul-float p2, p2, p1

    int-to-float p1, p4

    div-float/2addr p2, p1

    iput p2, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundPercent:F

    :cond_0
    return-void
.end method

.method public onReleasing(FIII)V
    .locals 0

    sub-int/2addr p2, p3

    const/4 p1, 0x0

    .line 377
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p1, p1, p2

    int-to-float p2, p4

    div-float/2addr p1, p2

    iput p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mReboundPercent:F

    return-void
.end method

.method public onStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;II)V
    .locals 0

    .line 420
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutAnimator:Landroid/animation/ValueAnimator;

    if-eqz p1, :cond_0

    .line 421
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->start()V

    :cond_0
    return-void
.end method

.method public onStateChanged(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Lcom/scwang/smartrefresh/layout/constant/RefreshState;Lcom/scwang/smartrefresh/layout/constant/RefreshState;)V
    .locals 0

    .line 382
    iput-object p3, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mState:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    .line 383
    sget-object p1, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->None:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne p3, p1, :cond_0

    const/4 p1, 0x0

    .line 384
    iput-boolean p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mDropOutOverFlow:Z

    :cond_0
    return-void
.end method

.method public varargs setPrimaryColors([I)V
    .locals 2

    .line 401
    array-length v0, p1

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 402
    aget v0, p1, v0

    invoke-virtual {p0, v0}, Lcom/scwang/smartrefresh/header/DropboxHeader;->setBackgroundColor(I)V

    .line 403
    array-length v0, p1

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 404
    aget p1, p1, v1

    iput p1, p0, Lcom/scwang/smartrefresh/header/DropboxHeader;->mAccentColor:I

    :cond_0
    return-void
.end method

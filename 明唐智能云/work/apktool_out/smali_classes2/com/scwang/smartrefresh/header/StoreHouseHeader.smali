.class public Lcom/scwang/smartrefresh/header/StoreHouseHeader;
.super Landroid/view/View;
.source "StoreHouseHeader.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/api/RefreshHeader;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;
    }
.end annotation


# static fields
.field private static final mBarDarkAlpha:F = 0.4f

.field private static final mFromAlpha:F = 1.0f

.field private static final mInternalAnimationFactor:F = 0.7f

.field private static final mLoadingAniItemDuration:I = 0x190

.field private static final mToAlpha:F = 0.4f


# instance fields
.field private mAniController:Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;

.field private mBackgroundColor:I

.field private mDrawZoneHeight:I

.field private mDrawZoneWidth:I

.field private mDropHeight:I

.field private mHorizontalRandomness:I

.field private mIsInLoading:Z

.field public mItemList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;",
            ">;"
        }
    .end annotation
.end field

.field private mLineWidth:I

.field private mLoadingAniDuration:I

.field private mLoadingAniSegDuration:I

.field private mMatrix:Landroid/graphics/Matrix;

.field private mOffsetX:I

.field private mOffsetY:I

.field private mProgress:F

.field private mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

.field private mScale:F

.field private mTextColor:I

.field private mTransformation:Landroid/view/animation/Transformation;

.field private restoreRunable:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    .line 65
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    const/4 v0, -0x1

    .line 34
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLineWidth:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 35
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mScale:F

    .line 36
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDropHeight:I

    .line 38
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mHorizontalRandomness:I

    const/4 v1, 0x0

    .line 40
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mProgress:F

    const/4 v1, 0x0

    .line 42
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneWidth:I

    .line 43
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneHeight:I

    .line 44
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mOffsetX:I

    .line 45
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mOffsetY:I

    const/16 v2, 0x3e8

    .line 50
    iput v2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniDuration:I

    .line 51
    iput v2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniSegDuration:I

    .line 54
    new-instance v2, Landroid/view/animation/Transformation;

    invoke-direct {v2}, Landroid/view/animation/Transformation;-><init>()V

    iput-object v2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mTransformation:Landroid/view/animation/Transformation;

    .line 55
    iput-boolean v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mIsInLoading:Z

    .line 56
    new-instance v2, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;-><init>(Lcom/scwang/smartrefresh/header/StoreHouseHeader;Lcom/scwang/smartrefresh/header/StoreHouseHeader$1;)V

    iput-object v2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mAniController:Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;

    .line 57
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mTextColor:I

    .line 58
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mBackgroundColor:I

    .line 59
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mMatrix:Landroid/graphics/Matrix;

    .line 66
    invoke-direct {p0, p1, v3}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 4

    .line 70
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    const/4 v0, -0x1

    .line 34
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLineWidth:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 35
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mScale:F

    .line 36
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDropHeight:I

    .line 38
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mHorizontalRandomness:I

    const/4 v1, 0x0

    .line 40
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mProgress:F

    const/4 v1, 0x0

    .line 42
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneWidth:I

    .line 43
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneHeight:I

    .line 44
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mOffsetX:I

    .line 45
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mOffsetY:I

    const/16 v2, 0x3e8

    .line 50
    iput v2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniDuration:I

    .line 51
    iput v2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniSegDuration:I

    .line 54
    new-instance v2, Landroid/view/animation/Transformation;

    invoke-direct {v2}, Landroid/view/animation/Transformation;-><init>()V

    iput-object v2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mTransformation:Landroid/view/animation/Transformation;

    .line 55
    iput-boolean v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mIsInLoading:Z

    .line 56
    new-instance v2, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;-><init>(Lcom/scwang/smartrefresh/header/StoreHouseHeader;Lcom/scwang/smartrefresh/header/StoreHouseHeader$1;)V

    iput-object v2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mAniController:Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;

    .line 57
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mTextColor:I

    .line 58
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mBackgroundColor:I

    .line 59
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mMatrix:Landroid/graphics/Matrix;

    .line 71
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 75
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 32
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    const/4 p3, -0x1

    .line 34
    iput p3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLineWidth:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 35
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mScale:F

    .line 36
    iput p3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDropHeight:I

    .line 38
    iput p3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mHorizontalRandomness:I

    const/4 v0, 0x0

    .line 40
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mProgress:F

    const/4 v0, 0x0

    .line 42
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneWidth:I

    .line 43
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneHeight:I

    .line 44
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mOffsetX:I

    .line 45
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mOffsetY:I

    const/16 v1, 0x3e8

    .line 50
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniDuration:I

    .line 51
    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniSegDuration:I

    .line 54
    new-instance v1, Landroid/view/animation/Transformation;

    invoke-direct {v1}, Landroid/view/animation/Transformation;-><init>()V

    iput-object v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mTransformation:Landroid/view/animation/Transformation;

    .line 55
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mIsInLoading:Z

    .line 56
    new-instance v1, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;-><init>(Lcom/scwang/smartrefresh/header/StoreHouseHeader;Lcom/scwang/smartrefresh/header/StoreHouseHeader$1;)V

    iput-object v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mAniController:Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;

    .line 57
    iput p3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mTextColor:I

    .line 58
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mBackgroundColor:I

    .line 59
    new-instance p3, Landroid/graphics/Matrix;

    invoke-direct {p3}, Landroid/graphics/Matrix;-><init>()V

    iput-object p3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mMatrix:Landroid/graphics/Matrix;

    .line 76
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 2

    .line 81
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    .line 32
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    const/4 p3, -0x1

    .line 34
    iput p3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLineWidth:I

    const/high16 p4, 0x3f800000    # 1.0f

    .line 35
    iput p4, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mScale:F

    .line 36
    iput p3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDropHeight:I

    .line 38
    iput p3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mHorizontalRandomness:I

    const/4 p4, 0x0

    .line 40
    iput p4, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mProgress:F

    const/4 p4, 0x0

    .line 42
    iput p4, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneWidth:I

    .line 43
    iput p4, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneHeight:I

    .line 44
    iput p4, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mOffsetX:I

    .line 45
    iput p4, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mOffsetY:I

    const/16 v0, 0x3e8

    .line 50
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniDuration:I

    .line 51
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniSegDuration:I

    .line 54
    new-instance v0, Landroid/view/animation/Transformation;

    invoke-direct {v0}, Landroid/view/animation/Transformation;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mTransformation:Landroid/view/animation/Transformation;

    .line 55
    iput-boolean p4, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mIsInLoading:Z

    .line 56
    new-instance v0, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;-><init>(Lcom/scwang/smartrefresh/header/StoreHouseHeader;Lcom/scwang/smartrefresh/header/StoreHouseHeader$1;)V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mAniController:Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;

    .line 57
    iput p3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mTextColor:I

    .line 58
    iput p4, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mBackgroundColor:I

    .line 59
    new-instance p3, Landroid/graphics/Matrix;

    invoke-direct {p3}, Landroid/graphics/Matrix;-><init>()V

    iput-object p3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mMatrix:Landroid/graphics/Matrix;

    .line 82
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$300(Lcom/scwang/smartrefresh/header/StoreHouseHeader;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniDuration:I

    return p0
.end method

.method static synthetic access$400(Lcom/scwang/smartrefresh/header/StoreHouseHeader;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniSegDuration:I

    return p0
.end method

.method static synthetic access$500(Lcom/scwang/smartrefresh/header/StoreHouseHeader;)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    return-object p0
.end method

.method private beginLoading()V
    .locals 1

    const/4 v0, 0x1

    .line 322
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mIsInLoading:Z

    .line 323
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mAniController:Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;

    invoke-static {v0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->access$100(Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;)V

    .line 324
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->invalidate()V

    return-void
.end method

.method private getBottomOffset()I
    .locals 2

    .line 318
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->getPaddingBottom()I

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private getTopOffset()I
    .locals 2

    .line 314
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->getPaddingTop()I

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 86
    new-instance v0, Lcom/scwang/smartrefresh/layout/util/DensityUtil;

    invoke-direct {v0}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;-><init>()V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 87
    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dip2px(F)I

    move-result v1

    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLineWidth:I

    const/high16 v1, 0x42200000    # 40.0f

    .line 88
    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dip2px(F)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDropHeight:I

    .line 89
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mHorizontalRandomness:I

    const v0, -0xcccccd

    .line 91
    iput v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mBackgroundColor:I

    const v0, -0x333334

    .line 92
    invoke-virtual {p0, v0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->setTextColor(I)Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    .line 94
    sget-object v0, Lcom/scwang/smartrefresh/header/R$styleable;->StoreHouseHeader:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 95
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->StoreHouseHeader_shhLineWidth:I

    iget v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLineWidth:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLineWidth:I

    .line 96
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->StoreHouseHeader_shhDropHeight:I

    iget v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDropHeight:I

    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDropHeight:I

    .line 97
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->StoreHouseHeader_shhText:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 98
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->StoreHouseHeader_shhText:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->initWithString(Ljava/lang/String;)Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    goto :goto_0

    :cond_0
    const-string p2, "StoreHouse"

    .line 100
    invoke-virtual {p0, p2}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->initWithString(Ljava/lang/String;)Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    .line 102
    :goto_0
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 104
    iget p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneHeight:I

    invoke-static {v1}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result p2

    add-int/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->setMinimumHeight(I)V

    return-void
.end method

.method private loadFinish()V
    .locals 1

    const/4 v0, 0x0

    .line 328
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mIsInLoading:Z

    .line 329
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mAniController:Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;

    invoke-static {v0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;->access$200(Lcom/scwang/smartrefresh/header/StoreHouseHeader$AniController;)V

    return-void
.end method

.method private replaceRefreshLayoutBackground(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;)V
    .locals 0

    return-void
.end method

.method private restoreRefreshLayoutBackground()V
    .locals 1

    .line 289
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->restoreRunable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 290
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    const/4 v0, 0x0

    .line 291
    iput-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->restoreRunable:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private setProgress(F)V
    .locals 0

    .line 310
    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mProgress:F

    return-void
.end method


# virtual methods
.method public getLoadingAniDuration()I
    .locals 1

    .line 190
    iget v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniDuration:I

    return v0
.end method

.method public getScale()F
    .locals 1

    .line 247
    iget v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mScale:F

    return v0
.end method

.method public getSpinnerStyle()Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;
    .locals 1

    .line 408
    sget-object v0, Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;->Translate:Lcom/scwang/smartrefresh/layout/constant/SpinnerStyle;

    return-object v0
.end method

.method public getView()Landroid/view/View;
    .locals 0

    return-object p0
.end method

.method public initWithPointList(Ljava/util/ArrayList;)Lcom/scwang/smartrefresh/header/StoreHouseHeader;
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "[F>;)",
            "Lcom/scwang/smartrefresh/header/StoreHouseHeader;"
        }
    .end annotation

    .line 259
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 260
    :goto_0
    iget-object v3, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 261
    new-instance v3, Lcom/scwang/smartrefresh/layout/util/DensityUtil;

    invoke-direct {v3}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;-><init>()V

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v12, 0x0

    .line 262
    :goto_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v12, v6, :cond_1

    .line 263
    invoke-virtual {p1, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [F

    .line 264
    new-instance v8, Landroid/graphics/PointF;

    aget v7, v6, v2

    invoke-virtual {v3, v7}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dip2px(F)I

    move-result v7

    int-to-float v7, v7

    iget v9, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mScale:F

    mul-float v7, v7, v9

    aget v9, v6, v1

    invoke-virtual {v3, v9}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dip2px(F)I

    move-result v9

    int-to-float v9, v9

    iget v10, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mScale:F

    mul-float v9, v9, v10

    invoke-direct {v8, v7, v9}, Landroid/graphics/PointF;-><init>(FF)V

    .line 265
    new-instance v9, Landroid/graphics/PointF;

    const/4 v7, 0x2

    aget v7, v6, v7

    invoke-virtual {v3, v7}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dip2px(F)I

    move-result v7

    int-to-float v7, v7

    iget v10, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mScale:F

    mul-float v7, v7, v10

    const/4 v10, 0x3

    aget v6, v6, v10

    invoke-virtual {v3, v6}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dip2px(F)I

    move-result v6

    int-to-float v6, v6

    iget v10, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mScale:F

    mul-float v6, v6, v10

    invoke-direct {v9, v7, v6}, Landroid/graphics/PointF;-><init>(FF)V

    .line 267
    iget v6, v8, Landroid/graphics/PointF;->x:F

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 268
    iget v6, v9, Landroid/graphics/PointF;->x:F

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 270
    iget v6, v8, Landroid/graphics/PointF;->y:F

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 271
    iget v6, v9, Landroid/graphics/PointF;->y:F

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    .line 273
    new-instance v13, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;

    iget v10, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mTextColor:I

    iget v11, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLineWidth:I

    move-object v6, v13

    move v7, v12

    invoke-direct/range {v6 .. v11}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;-><init>(ILandroid/graphics/PointF;Landroid/graphics/PointF;II)V

    .line 274
    iget v6, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mHorizontalRandomness:I

    invoke-virtual {v13, v6}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->resetPosition(I)V

    .line 275
    iget-object v6, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    goto :goto_1

    :cond_1
    float-to-double v1, v4

    .line 277
    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int p1, v1

    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneWidth:I

    float-to-double v1, v5

    .line 278
    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int p1, v1

    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneHeight:I

    if-eqz v0, :cond_2

    .line 280
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->requestLayout()V

    :cond_2
    return-object p0
.end method

.method public initWithString(Ljava/lang/String;)Lcom/scwang/smartrefresh/header/StoreHouseHeader;
    .locals 1

    const/16 v0, 0x19

    .line 221
    invoke-virtual {p0, p1, v0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->initWithString(Ljava/lang/String;I)Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    return-object p0
.end method

.method public initWithString(Ljava/lang/String;I)Lcom/scwang/smartrefresh/header/StoreHouseHeader;
    .locals 1

    int-to-float p2, p2

    const v0, 0x3c23d70a    # 0.01f

    mul-float p2, p2, v0

    const/16 v0, 0xe

    .line 226
    invoke-static {p1, p2, v0}, Lcom/scwang/smartrefresh/header/storehouse/StoreHousePath;->getPath(Ljava/lang/String;FI)Ljava/util/ArrayList;

    move-result-object p1

    .line 227
    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->initWithPointList(Ljava/util/ArrayList;)Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    return-object p0
.end method

.method public initWithStringArray(I)Lcom/scwang/smartrefresh/header/StoreHouseHeader;
    .locals 9

    .line 232
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    .line 233
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 234
    array-length v1, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p1, v3

    const-string v5, ","

    .line 235
    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x4

    new-array v6, v5, [F

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v5, :cond_0

    .line 238
    aget-object v8, v4, v7

    invoke-static {v8}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    aput v8, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 240
    :cond_0
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 242
    :cond_1
    invoke-virtual {p0, v0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->initWithPointList(Ljava/util/ArrayList;)Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    return-object p0
.end method

.method public isSupportHorizontalDrag()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 182
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    const/4 v0, 0x0

    .line 183
    iput-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    return-void
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    .line 121
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 122
    iget v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mProgress:F

    .line 123
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    move-result v1

    .line 124
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    .line 126
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->isInEditMode()Z

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v3, :cond_0

    const/high16 v0, 0x3f800000    # 1.0f

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_6

    .line 132
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 133
    iget-object v5, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;

    .line 134
    iget v6, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mOffsetX:I

    int-to-float v6, v6

    iget-object v7, v5, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->midPoint:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->x:F

    add-float/2addr v6, v7

    .line 135
    iget v7, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mOffsetY:I

    int-to-float v7, v7

    iget-object v8, v5, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->midPoint:Landroid/graphics/PointF;

    iget v8, v8, Landroid/graphics/PointF;->y:F

    add-float/2addr v7, v8

    .line 137
    iget-boolean v8, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mIsInLoading:Z

    if-eqz v8, :cond_1

    .line 138
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->getDrawingTime()J

    move-result-wide v8

    iget-object v10, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mTransformation:Landroid/view/animation/Transformation;

    invoke-virtual {v5, v8, v9, v10}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->getTransformation(JLandroid/view/animation/Transformation;)Z

    .line 139
    invoke-virtual {p1, v6, v7}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_3

    :cond_1
    const/4 v8, 0x0

    cmpl-float v9, v0, v8

    if-nez v9, :cond_2

    .line 143
    iget v6, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mHorizontalRandomness:I

    invoke-virtual {v5, v6}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->resetPosition(I)V

    goto :goto_4

    :cond_2
    int-to-float v9, v3

    const v10, 0x3e99999a    # 0.3f

    mul-float v9, v9, v10

    int-to-float v11, v2

    div-float/2addr v9, v11

    sub-float/2addr v10, v9

    const v11, 0x3ecccccd    # 0.4f

    cmpl-float v12, v0, v4

    if-eqz v12, :cond_5

    sub-float v10, v4, v10

    cmpl-float v10, v0, v10

    if-ltz v10, :cond_3

    goto :goto_2

    :cond_3
    cmpg-float v10, v0, v9

    if-gtz v10, :cond_4

    goto :goto_1

    :cond_4
    sub-float v8, v0, v9

    const v9, 0x3f333333    # 0.7f

    div-float/2addr v8, v9

    .line 159
    invoke-static {v4, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    .line 161
    :goto_1
    iget v9, v5, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->translationX:F

    sub-float v10, v4, v8

    mul-float v9, v9, v10

    add-float/2addr v6, v9

    .line 162
    iget v9, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDropHeight:I

    neg-int v9, v9

    int-to-float v9, v9

    mul-float v9, v9, v10

    add-float/2addr v7, v9

    .line 163
    iget-object v9, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v9}, Landroid/graphics/Matrix;->reset()V

    .line 164
    iget-object v9, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mMatrix:Landroid/graphics/Matrix;

    const/high16 v10, 0x43b40000    # 360.0f

    mul-float v10, v10, v8

    invoke-virtual {v9, v10}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 165
    iget-object v9, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v9, v8, v8}, Landroid/graphics/Matrix;->postScale(FF)Z

    .line 166
    iget-object v9, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v9, v6, v7}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    mul-float v8, v8, v11

    .line 167
    invoke-virtual {v5, v8}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->setAlpha(F)V

    .line 168
    iget-object v6, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, v6}, Landroid/graphics/Canvas;->concat(Landroid/graphics/Matrix;)V

    goto :goto_3

    .line 152
    :cond_5
    :goto_2
    invoke-virtual {p1, v6, v7}, Landroid/graphics/Canvas;->translate(FF)V

    .line 153
    invoke-virtual {v5, v11}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->setAlpha(F)V

    .line 171
    :goto_3
    invoke-virtual {v5, p1}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->draw(Landroid/graphics/Canvas;)V

    .line 172
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 174
    :cond_6
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mIsInLoading:Z

    if-eqz v0, :cond_7

    .line 175
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->invalidate()V

    .line 177
    :cond_7
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method public onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I
    .locals 2

    .line 380
    invoke-direct {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->loadFinish()V

    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 381
    :goto_0
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_0

    .line 382
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;

    iget v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mHorizontalRandomness:I

    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->resetPosition(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return p1
.end method

.method public onHorizontalDrag(FII)V
    .locals 0

    return-void
.end method

.method public onInitialized(Lcom/scwang/smartrefresh/layout/api/RefreshKernel;II)V
    .locals 0

    .line 337
    iget p2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mBackgroundColor:I

    if-eqz p2, :cond_0

    .line 338
    invoke-interface {p1, p2}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->requestDrawBackgoundForHeader(I)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    .line 340
    :cond_0
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    return-void
.end method

.method protected onMeasure(II)V
    .locals 1

    .line 111
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->getSuggestedMinimumWidth()I

    move-result v0

    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->resolveSize(II)I

    move-result p1

    .line 112
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->getSuggestedMinimumHeight()I

    move-result v0

    invoke-static {v0, p2}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->resolveSize(II)I

    move-result p2

    .line 111
    invoke-virtual {p0, p1, p2}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->setMeasuredDimension(II)V

    .line 114
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->getMeasuredWidth()I

    move-result p1

    iget p2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneWidth:I

    sub-int/2addr p1, p2

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mOffsetX:I

    .line 115
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->getMeasuredHeight()I

    move-result p1

    iget p2, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDrawZoneHeight:I

    sub-int/2addr p1, p2

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mOffsetY:I

    .line 116
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->getMeasuredHeight()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDropHeight:I

    return-void
.end method

.method public onPullingDown(FIII)V
    .locals 0

    const p2, 0x3f4ccccd    # 0.8f

    mul-float p1, p1, p2

    .line 354
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->setProgress(F)V

    .line 355
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->invalidate()V

    return-void
.end method

.method public onReleasing(FIII)V
    .locals 0

    const p2, 0x3f4ccccd    # 0.8f

    mul-float p1, p1, p2

    .line 360
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->setProgress(F)V

    .line 361
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->invalidate()V

    return-void
.end method

.method public onStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;II)V
    .locals 0

    .line 366
    invoke-direct {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->beginLoading()V

    return-void
.end method

.method public onStateChanged(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Lcom/scwang/smartrefresh/layout/constant/RefreshState;Lcom/scwang/smartrefresh/layout/constant/RefreshState;)V
    .locals 0

    .line 371
    sget-object p2, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->ReleaseToRefresh:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne p3, p2, :cond_0

    .line 372
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->replaceRefreshLayoutBackground(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;)V

    goto :goto_0

    .line 373
    :cond_0
    sget-object p1, Lcom/scwang/smartrefresh/layout/constant/RefreshState;->None:Lcom/scwang/smartrefresh/layout/constant/RefreshState;

    if-ne p3, p1, :cond_1

    .line 374
    invoke-direct {p0}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->restoreRefreshLayoutBackground()V

    :cond_1
    :goto_0
    return-void
.end method

.method public setDropHeight(I)Lcom/scwang/smartrefresh/header/StoreHouseHeader;
    .locals 0

    .line 216
    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mDropHeight:I

    return-object p0
.end method

.method public setLineWidth(I)Lcom/scwang/smartrefresh/header/StoreHouseHeader;
    .locals 2

    .line 200
    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLineWidth:I

    const/4 v0, 0x0

    .line 201
    :goto_0
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 202
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;

    invoke-virtual {v1, p1}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->setLineWidth(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public setLoadingAniDuration(I)Lcom/scwang/smartrefresh/header/StoreHouseHeader;
    .locals 0

    .line 194
    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniDuration:I

    .line 195
    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mLoadingAniSegDuration:I

    return-object p0
.end method

.method public varargs setPrimaryColors([I)V
    .locals 2

    .line 389
    array-length v0, p1

    if-lez v0, :cond_1

    const/4 v0, 0x0

    .line 390
    aget v1, p1, v0

    iput v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mBackgroundColor:I

    .line 391
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mRefreshKernel:Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    if-eqz v1, :cond_0

    .line 392
    aget v0, p1, v0

    invoke-interface {v1, v0}, Lcom/scwang/smartrefresh/layout/api/RefreshKernel;->requestDrawBackgoundForHeader(I)Lcom/scwang/smartrefresh/layout/api/RefreshKernel;

    .line 394
    :cond_0
    array-length v0, p1

    const/4 v1, 0x1

    if-le v0, v1, :cond_1

    .line 395
    aget p1, p1, v1

    invoke-virtual {p0, p1}, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->setTextColor(I)Lcom/scwang/smartrefresh/header/StoreHouseHeader;

    :cond_1
    return-void
.end method

.method public setScale(F)Lcom/scwang/smartrefresh/header/StoreHouseHeader;
    .locals 0

    .line 251
    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mScale:F

    return-object p0
.end method

.method public setTextColor(I)Lcom/scwang/smartrefresh/header/StoreHouseHeader;
    .locals 2

    .line 208
    iput p1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mTextColor:I

    const/4 v0, 0x0

    .line 209
    :goto_0
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 210
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/StoreHouseHeader;->mItemList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;

    invoke-virtual {v1, p1}, Lcom/scwang/smartrefresh/header/storehouse/StoreHouseBarItem;->setColor(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p0
.end method

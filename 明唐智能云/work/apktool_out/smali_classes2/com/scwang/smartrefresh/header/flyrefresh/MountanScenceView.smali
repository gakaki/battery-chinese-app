.class public Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;
.super Landroid/view/View;
.source "MountanScenceView.java"


# static fields
.field private static final HEIGHT:I = 0xb4

.field private static final TREE_HEIGHT:I = 0xc8

.field private static final TREE_WIDTH:I = 0x64

.field private static final WIDTH:I = 0xf0


# instance fields
.field private COLOR_BACKGROUND:I

.field private COLOR_MOUNTAIN_1:I

.field private COLOR_MOUNTAIN_2:I

.field private COLOR_MOUNTAIN_3:I

.field private COLOR_TREE_1_BRANCH:I

.field private COLOR_TREE_1_BTRUNK:I

.field private COLOR_TREE_2_BRANCH:I

.field private COLOR_TREE_2_BTRUNK:I

.field private COLOR_TREE_3_BRANCH:I

.field private COLOR_TREE_3_BTRUNK:I

.field private mBoarderPaint:Landroid/graphics/Paint;

.field private mBounceMax:F

.field private mBranch:Landroid/graphics/Path;

.field private mBranchPaint:Landroid/graphics/Paint;

.field private mMount1:Landroid/graphics/Path;

.field private mMount2:Landroid/graphics/Path;

.field private mMount3:Landroid/graphics/Path;

.field private mMountPaint:Landroid/graphics/Paint;

.field private mMoveFactor:F

.field private mScaleX:F

.field private mScaleY:F

.field private mTransMatrix:Landroid/graphics/Matrix;

.field private mTreeBendFactor:F

.field private mTrunk:Landroid/graphics/Path;

.field private mTrunkPaint:Landroid/graphics/Paint;

.field private mViewportHeight:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 64
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const-string v0, "#7ECEC9"

    .line 26
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_BACKGROUND:I

    const-string v0, "#86DAD7"

    .line 27
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_1:I

    const-string v0, "#3C929C"

    .line 28
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_2:I

    const-string v0, "#3E5F73"

    .line 29
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_3:I

    const-string v0, "#1F7177"

    .line 30
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_1_BRANCH:I

    const-string v0, "#0C3E48"

    .line 31
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_1_BTRUNK:I

    const-string v0, "#34888F"

    .line 32
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BRANCH:I

    const-string v0, "#1B6169"

    .line 33
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BTRUNK:I

    const-string v0, "#57B1AE"

    .line 34
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BRANCH:I

    const-string v0, "#62A4AD"

    .line 35
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BTRUNK:I

    .line 43
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMountPaint:Landroid/graphics/Paint;

    .line 44
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunkPaint:Landroid/graphics/Paint;

    .line 45
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranchPaint:Landroid/graphics/Paint;

    .line 46
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBoarderPaint:Landroid/graphics/Paint;

    .line 48
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    .line 49
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    .line 50
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount3:Landroid/graphics/Path;

    .line 51
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunk:Landroid/graphics/Path;

    .line 52
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranch:Landroid/graphics/Path;

    .line 53
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTransMatrix:Landroid/graphics/Matrix;

    const/high16 v0, 0x40a00000    # 5.0f

    .line 55
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleX:F

    .line 56
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 58
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBounceMax:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    .line 59
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTreeBendFactor:F

    const/4 v0, 0x0

    .line 60
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mViewportHeight:I

    const/4 v1, 0x0

    .line 65
    invoke-direct {p0, p1, v1, v0}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 69
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const-string v0, "#7ECEC9"

    .line 26
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_BACKGROUND:I

    const-string v0, "#86DAD7"

    .line 27
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_1:I

    const-string v0, "#3C929C"

    .line 28
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_2:I

    const-string v0, "#3E5F73"

    .line 29
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_3:I

    const-string v0, "#1F7177"

    .line 30
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_1_BRANCH:I

    const-string v0, "#0C3E48"

    .line 31
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_1_BTRUNK:I

    const-string v0, "#34888F"

    .line 32
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BRANCH:I

    const-string v0, "#1B6169"

    .line 33
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BTRUNK:I

    const-string v0, "#57B1AE"

    .line 34
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BRANCH:I

    const-string v0, "#62A4AD"

    .line 35
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BTRUNK:I

    .line 43
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMountPaint:Landroid/graphics/Paint;

    .line 44
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunkPaint:Landroid/graphics/Paint;

    .line 45
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranchPaint:Landroid/graphics/Paint;

    .line 46
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBoarderPaint:Landroid/graphics/Paint;

    .line 48
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    .line 49
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    .line 50
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount3:Landroid/graphics/Path;

    .line 51
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunk:Landroid/graphics/Path;

    .line 52
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranch:Landroid/graphics/Path;

    .line 53
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTransMatrix:Landroid/graphics/Matrix;

    const/high16 v0, 0x40a00000    # 5.0f

    .line 55
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleX:F

    .line 56
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 58
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBounceMax:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    .line 59
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTreeBendFactor:F

    const/4 v0, 0x0

    .line 60
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mViewportHeight:I

    .line 70
    invoke-direct {p0, p1, p2, v0}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .line 74
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const-string v0, "#7ECEC9"

    .line 26
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_BACKGROUND:I

    const-string v0, "#86DAD7"

    .line 27
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_1:I

    const-string v0, "#3C929C"

    .line 28
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_2:I

    const-string v0, "#3E5F73"

    .line 29
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_3:I

    const-string v0, "#1F7177"

    .line 30
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_1_BRANCH:I

    const-string v0, "#0C3E48"

    .line 31
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_1_BTRUNK:I

    const-string v0, "#34888F"

    .line 32
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BRANCH:I

    const-string v0, "#1B6169"

    .line 33
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BTRUNK:I

    const-string v0, "#57B1AE"

    .line 34
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BRANCH:I

    const-string v0, "#62A4AD"

    .line 35
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BTRUNK:I

    .line 43
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMountPaint:Landroid/graphics/Paint;

    .line 44
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunkPaint:Landroid/graphics/Paint;

    .line 45
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranchPaint:Landroid/graphics/Paint;

    .line 46
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBoarderPaint:Landroid/graphics/Paint;

    .line 48
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    .line 49
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    .line 50
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount3:Landroid/graphics/Path;

    .line 51
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunk:Landroid/graphics/Path;

    .line 52
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranch:Landroid/graphics/Path;

    .line 53
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTransMatrix:Landroid/graphics/Matrix;

    const/high16 v0, 0x40a00000    # 5.0f

    .line 55
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleX:F

    .line 56
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 58
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBounceMax:F

    const v0, 0x7f7fffff    # Float.MAX_VALUE

    .line 59
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTreeBendFactor:F

    const/4 v0, 0x0

    .line 60
    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mViewportHeight:I

    .line 75
    invoke-direct {p0, p1, p2, p3}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const-string p4, "#7ECEC9"

    .line 26
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_BACKGROUND:I

    const-string p4, "#86DAD7"

    .line 27
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_1:I

    const-string p4, "#3C929C"

    .line 28
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_2:I

    const-string p4, "#3E5F73"

    .line 29
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_3:I

    const-string p4, "#1F7177"

    .line 30
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_1_BRANCH:I

    const-string p4, "#0C3E48"

    .line 31
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_1_BTRUNK:I

    const-string p4, "#34888F"

    .line 32
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BRANCH:I

    const-string p4, "#1B6169"

    .line 33
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BTRUNK:I

    const-string p4, "#57B1AE"

    .line 34
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BRANCH:I

    const-string p4, "#62A4AD"

    .line 35
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p4

    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BTRUNK:I

    .line 43
    new-instance p4, Landroid/graphics/Paint;

    invoke-direct {p4}, Landroid/graphics/Paint;-><init>()V

    iput-object p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMountPaint:Landroid/graphics/Paint;

    .line 44
    new-instance p4, Landroid/graphics/Paint;

    invoke-direct {p4}, Landroid/graphics/Paint;-><init>()V

    iput-object p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunkPaint:Landroid/graphics/Paint;

    .line 45
    new-instance p4, Landroid/graphics/Paint;

    invoke-direct {p4}, Landroid/graphics/Paint;-><init>()V

    iput-object p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranchPaint:Landroid/graphics/Paint;

    .line 46
    new-instance p4, Landroid/graphics/Paint;

    invoke-direct {p4}, Landroid/graphics/Paint;-><init>()V

    iput-object p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBoarderPaint:Landroid/graphics/Paint;

    .line 48
    new-instance p4, Landroid/graphics/Path;

    invoke-direct {p4}, Landroid/graphics/Path;-><init>()V

    iput-object p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    .line 49
    new-instance p4, Landroid/graphics/Path;

    invoke-direct {p4}, Landroid/graphics/Path;-><init>()V

    iput-object p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    .line 50
    new-instance p4, Landroid/graphics/Path;

    invoke-direct {p4}, Landroid/graphics/Path;-><init>()V

    iput-object p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount3:Landroid/graphics/Path;

    .line 51
    new-instance p4, Landroid/graphics/Path;

    invoke-direct {p4}, Landroid/graphics/Path;-><init>()V

    iput-object p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunk:Landroid/graphics/Path;

    .line 52
    new-instance p4, Landroid/graphics/Path;

    invoke-direct {p4}, Landroid/graphics/Path;-><init>()V

    iput-object p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranch:Landroid/graphics/Path;

    .line 53
    new-instance p4, Landroid/graphics/Matrix;

    invoke-direct {p4}, Landroid/graphics/Matrix;-><init>()V

    iput-object p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTransMatrix:Landroid/graphics/Matrix;

    const/high16 p4, 0x40a00000    # 5.0f

    .line 55
    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleX:F

    .line 56
    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    const/4 p4, 0x0

    .line 57
    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    const/high16 p4, 0x3f800000    # 1.0f

    .line 58
    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBounceMax:F

    const p4, 0x7f7fffff    # Float.MAX_VALUE

    .line 59
    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTreeBendFactor:F

    const/4 p4, 0x0

    .line 60
    iput p4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mViewportHeight:I

    .line 81
    invoke-direct {p0, p1, p2, p3}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->initView(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method private drawTree(Landroid/graphics/Canvas;FFFII)V
    .locals 2

    .line 229
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float v0, v0, p2

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    sub-float/2addr p3, v0

    const/high16 v0, 0x43480000    # 200.0f

    mul-float v0, v0, p2

    sub-float/2addr p4, v0

    .line 233
    invoke-virtual {p1, p3, p4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 234
    invoke-virtual {p1, p2, p2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 236
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranchPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 237
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranch:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranchPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 238
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunkPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 239
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunk:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunkPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 240
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBoarderPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 241
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranch:Landroid/graphics/Path;

    iget-object p3, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBoarderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 243
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2

    .line 85
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMountPaint:Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 86
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMountPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 88
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunkPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 89
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranchPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 90
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBoarderPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 91
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBoarderPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 92
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBoarderPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 93
    iget-object p3, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBoarderPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 95
    sget-object p3, Lcom/scwang/smartrefresh/header/R$styleable;->MountanScenceView:[I

    invoke-virtual {p1, p2, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 96
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->MountanScenceView_msvPrimaryColor:I

    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 97
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->MountanScenceView_msvPrimaryColor:I

    const/high16 p3, -0x1000000

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    invoke-virtual {p0, p2}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->setPrimaryColor(I)V

    .line 99
    :cond_0
    sget p2, Lcom/scwang/smartrefresh/header/R$styleable;->MountanScenceView_msvViewportHeight:I

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getDimensionPixelOffset(II)I

    move-result p2

    iput p2, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mViewportHeight:I

    .line 100
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 102
    iget p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    const/16 p2, 0xb4

    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->updateMountainPath(FI)V

    .line 103
    iget p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    invoke-direct {p0, p1, v0}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->updateTreePath(FZ)V

    return-void
.end method

.method private updateMountainPath(FI)V
    .locals 11

    .line 120
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTransMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0}, Landroid/graphics/Matrix;->reset()V

    .line 121
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTransMatrix:Landroid/graphics/Matrix;

    iget v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleX:F

    iget v2, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Matrix;->setScale(FF)V

    const/high16 v0, 0x41200000    # 10.0f

    mul-float v0, v0, p1

    float-to-int v0, v0

    .line 124
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 125
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    add-int/lit8 v2, v0, 0x5f

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 126
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    add-int/lit8 v2, v0, 0x4a

    int-to-float v2, v2

    const/high16 v4, 0x425c0000    # 55.0f

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 127
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    add-int/lit8 v2, v0, 0x68

    int-to-float v2, v2

    const/high16 v4, 0x43120000    # 146.0f

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 128
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    add-int/lit8 v2, v0, 0x48

    int-to-float v2, v2

    const/high16 v4, 0x43630000    # 227.0f

    invoke-virtual {v1, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 129
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    add-int/lit8 v0, v0, 0x50

    int-to-float v0, v0

    const/high16 v2, 0x43700000    # 240.0f

    invoke-virtual {v1, v2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 130
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    const/high16 v1, 0x43340000    # 180.0f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 131
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 132
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 133
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    iget-object v4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTransMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v4}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float v0, v0, p1

    float-to-int v0, v0

    .line 136
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 137
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    add-int/lit8 v5, v0, 0x67

    int-to-float v5, v5

    invoke-virtual {v4, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 138
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    add-int/lit8 v5, v0, 0x5a

    int-to-float v5, v5

    const/high16 v6, 0x42860000    # 67.0f

    invoke-virtual {v4, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 139
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    add-int/lit8 v5, v0, 0x73

    int-to-float v5, v5

    const/high16 v6, 0x43250000    # 165.0f

    invoke-virtual {v4, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 140
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    add-int/lit8 v5, v0, 0x57

    int-to-float v5, v5

    const/high16 v6, 0x435d0000    # 221.0f

    invoke-virtual {v4, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 141
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    add-int/lit8 v0, v0, 0x64

    int-to-float v0, v0

    invoke-virtual {v4, v2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 142
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 143
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 144
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 145
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTransMatrix:Landroid/graphics/Matrix;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    const/high16 v0, 0x41f00000    # 30.0f

    mul-float p1, p1, v0

    float-to-int p1, p1

    .line 148
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount3:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 149
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount3:Landroid/graphics/Path;

    add-int/lit8 v1, p1, 0x72

    int-to-float v1, v1

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 150
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount3:Landroid/graphics/Path;

    add-int/lit8 v0, p1, 0x6a

    int-to-float v6, v0

    add-int/lit8 v0, p1, 0x61

    int-to-float v8, v0

    add-int/lit8 p1, p1, 0x68

    int-to-float v10, p1

    const/high16 v5, 0x41f00000    # 30.0f

    const/high16 v7, 0x43440000    # 196.0f

    const/high16 v9, 0x43700000    # 240.0f

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 151
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount3:Landroid/graphics/Path;

    int-to-float p2, p2

    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    div-float v0, p2, v0

    invoke-virtual {p1, v2, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 152
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount3:Landroid/graphics/Path;

    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    div-float/2addr p2, v0

    invoke-virtual {p1, v3, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 153
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount3:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    .line 154
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount3:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTransMatrix:Landroid/graphics/Matrix;

    invoke-virtual {p1, p2}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    return-void
.end method

.method private updateTreePath(FZ)V
    .locals 11

    .line 158
    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTreeBendFactor:F

    cmpl-float v0, p1, v0

    if-nez v0, :cond_0

    if-nez p2, :cond_0

    return-void

    :cond_0
    const p2, 0x3f4ccccd    # 0.8f

    const/high16 v0, -0x41000000    # -0.5f

    mul-float v0, v0, p1

    .line 162
    invoke-static {p2, v0}, Lcom/scwang/smartrefresh/header/flyrefresh/PathInterpolatorCompat;->create(FF)Landroid/view/animation/Interpolator;

    move-result-object p2

    const v0, 0x41f00001    # 30.000002f

    mul-float p1, p1, v0

    const/16 v0, 0x1a

    new-array v1, v0, [F

    new-array v0, v0, [F

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/high16 v4, 0x43480000    # 200.0f

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/high16 v7, 0x43480000    # 200.0f

    :goto_0
    const/16 v8, 0x19

    if-gt v5, v8, :cond_1

    .line 181
    invoke-interface {p2, v6}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v8

    mul-float v8, v8, p1

    const/high16 v9, 0x42480000    # 50.0f

    add-float/2addr v8, v9

    aput v8, v1, v5

    .line 182
    aput v7, v0, v5

    const/high16 v8, -0x3f000000    # -8.0f

    add-float/2addr v7, v8

    const v8, 0x3d23d70a    # 0.04f

    add-float/2addr v6, v8

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 188
    :cond_1
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunk:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 189
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunk:Landroid/graphics/Path;

    const/high16 p2, 0x42340000    # 45.0f

    invoke-virtual {p1, p2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    const/16 p1, 0x11

    int-to-float p2, p1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float p2, p2, v4

    float-to-int p2, p2

    rsub-int/lit8 v4, p2, 0x11

    int-to-float v4, v4

    :goto_1
    const/high16 v5, 0x40a00000    # 5.0f

    if-ge v2, p1, :cond_3

    if-ge v2, p2, :cond_2

    .line 195
    iget-object v6, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunk:Landroid/graphics/Path;

    aget v7, v1, v2

    sub-float/2addr v7, v5

    aget v5, v0, v2

    invoke-virtual {v6, v7, v5}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_2

    .line 197
    :cond_2
    iget-object v6, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunk:Landroid/graphics/Path;

    aget v7, v1, v2

    rsub-int/lit8 v9, v2, 0x11

    int-to-float v9, v9

    mul-float v9, v9, v5

    div-float/2addr v9, v4

    sub-float/2addr v7, v9

    aget v5, v0, v2

    invoke-virtual {v6, v7, v5}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    const/16 v2, 0x10

    :goto_3
    if-ltz v2, :cond_5

    if-ge v2, p2, :cond_4

    .line 203
    iget-object v6, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunk:Landroid/graphics/Path;

    aget v7, v1, v2

    add-float/2addr v7, v5

    aget v9, v0, v2

    invoke-virtual {v6, v7, v9}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_4

    .line 205
    :cond_4
    iget-object v6, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunk:Landroid/graphics/Path;

    aget v7, v1, v2

    rsub-int/lit8 v9, v2, 0x11

    int-to-float v9, v9

    mul-float v9, v9, v5

    div-float/2addr v9, v4

    add-float/2addr v7, v9

    aget v9, v0, v2

    invoke-virtual {v6, v7, v9}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_4
    add-int/lit8 v2, v2, -0x1

    goto :goto_3

    .line 208
    :cond_5
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mTrunk:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    .line 210
    iget-object p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranch:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    const/16 p1, 0xa

    const/16 p2, 0xf

    int-to-float p2, p2

    .line 214
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranch:Landroid/graphics/Path;

    aget v4, v1, p1

    const/high16 v5, 0x41a00000    # 20.0f

    sub-float/2addr v4, v5

    aget v6, v0, p1

    invoke-virtual {v2, v4, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 215
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranch:Landroid/graphics/Path;

    new-instance v4, Landroid/graphics/RectF;

    aget v6, v1, p1

    sub-float/2addr v6, v5

    aget v7, v0, p1

    sub-float/2addr v7, v5

    aget v9, v1, p1

    add-float/2addr v9, v5

    aget v10, v0, p1

    add-float/2addr v10, v5

    invoke-direct {v4, v6, v7, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v6, 0x43340000    # 180.0f

    invoke-virtual {v2, v4, v3, v6}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    const/16 v2, 0xa

    :goto_5
    if-gt v2, v8, :cond_6

    add-int/lit8 v3, v2, -0xa

    int-to-float v3, v3

    div-float/2addr v3, p2

    .line 218
    iget-object v4, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranch:Landroid/graphics/Path;

    aget v6, v1, v2

    sub-float/2addr v6, v5

    mul-float v3, v3, v3

    mul-float v3, v3, v5

    add-float/2addr v6, v3

    aget v3, v0, v2

    invoke-virtual {v4, v6, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_6
    :goto_6
    if-lt v8, p1, :cond_7

    add-int/lit8 v2, v8, -0xa

    int-to-float v2, v2

    div-float/2addr v2, p2

    .line 222
    iget-object v3, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBranch:Landroid/graphics/Path;

    aget v4, v1, v8

    add-float/2addr v4, v5

    mul-float v2, v2, v2

    mul-float v2, v2, v5

    sub-float/2addr v4, v2

    aget v2, v0, v8

    invoke-virtual {v3, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    add-int/lit8 v8, v8, -0x1

    goto :goto_6

    :cond_7
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    .line 248
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 249
    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_BACKGROUND:I

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 251
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMountPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_1:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 252
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount1:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMountPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 254
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 255
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->getWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    const/high16 v1, -0x40800000    # -1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 256
    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleX:F

    const v1, 0x3df5c28f    # 0.12f

    mul-float v2, v0, v1

    const/high16 v7, 0x43340000    # 180.0f

    mul-float v3, v0, v7

    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    const/high16 v8, 0x41a00000    # 20.0f

    mul-float v0, v0, v8

    const/high16 v1, 0x42ba0000    # 93.0f

    add-float/2addr v0, v1

    iget v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    mul-float v4, v0, v1

    iget v5, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BTRUNK:I

    iget v6, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BRANCH:I

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->drawTree(Landroid/graphics/Canvas;FFFII)V

    .line 258
    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleX:F

    const v1, 0x3dcccccd    # 0.1f

    mul-float v2, v0, v1

    const/high16 v1, 0x43480000    # 200.0f

    mul-float v3, v0, v1

    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    mul-float v0, v0, v8

    const/high16 v1, 0x42c00000    # 96.0f

    add-float/2addr v0, v1

    iget v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    mul-float v4, v0, v1

    iget v5, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BTRUNK:I

    iget v6, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BRANCH:I

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->drawTree(Landroid/graphics/Canvas;FFFII)V

    .line 260
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 261
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMountPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_2:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 262
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount2:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMountPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 264
    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleX:F

    const v1, 0x3e4ccccd    # 0.2f

    mul-float v2, v0, v1

    const/high16 v1, 0x43200000    # 160.0f

    mul-float v3, v0, v1

    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    const/high16 v8, 0x41f00000    # 30.0f

    mul-float v0, v0, v8

    const/high16 v9, 0x42d20000    # 105.0f

    add-float/2addr v0, v9

    iget v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    mul-float v4, v0, v1

    iget v5, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_1_BTRUNK:I

    iget v6, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_1_BRANCH:I

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->drawTree(Landroid/graphics/Canvas;FFFII)V

    .line 267
    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleX:F

    const v1, 0x3e0f5c29    # 0.14f

    mul-float v2, v0, v1

    mul-float v3, v0, v7

    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    mul-float v0, v0, v8

    add-float/2addr v0, v9

    iget v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    mul-float v4, v0, v1

    iget v5, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BTRUNK:I

    iget v6, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BRANCH:I

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->drawTree(Landroid/graphics/Canvas;FFFII)V

    .line 270
    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleX:F

    const v1, 0x3e23d70a    # 0.16f

    mul-float v2, v0, v1

    const/high16 v1, 0x430c0000    # 140.0f

    mul-float v3, v0, v1

    iget v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    mul-float v0, v0, v8

    add-float/2addr v0, v9

    iget v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    mul-float v4, v0, v1

    iget v5, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BTRUNK:I

    iget v6, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BRANCH:I

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->drawTree(Landroid/graphics/Canvas;FFFII)V

    .line 273
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMountPaint:Landroid/graphics/Paint;

    iget v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_3:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 274
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMount3:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMountPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 2

    .line 108
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 109
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->getMeasuredWidth()I

    move-result p1

    .line 110
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->getMeasuredHeight()I

    move-result p2

    int-to-float p1, p1

    const/high16 v0, 0x3f800000    # 1.0f

    mul-float p1, p1, v0

    const/high16 v1, 0x43700000    # 240.0f

    div-float/2addr p1, v1

    .line 111
    iput p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleX:F

    .line 112
    iget p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mViewportHeight:I

    if-lez p1, :cond_0

    goto :goto_0

    :cond_0
    move p1, p2

    :goto_0
    int-to-float p1, p1

    mul-float p1, p1, v0

    const/high16 v0, 0x43340000    # 180.0f

    div-float/2addr p1, v0

    iput p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mScaleY:F

    .line 114
    iget p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->updateMountainPath(FI)V

    .line 115
    iget p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->updateTreePath(FZ)V

    return-void
.end method

.method public setPrimaryColor(I)V
    .locals 1

    .line 290
    iput p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_BACKGROUND:I

    const v0, -0x66000001

    .line 291
    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->compositeColors(II)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_1:I

    const v0, -0x66c36d64

    .line 292
    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->compositeColors(II)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_2:I

    const v0, -0x33c1a08d    # -4.99051E7f

    .line 293
    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->compositeColors(II)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_MOUNTAIN_3:I

    const v0, 0x551f7177

    .line 294
    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->compositeColors(II)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_1_BRANCH:I

    const v0, -0x33f3c1b8    # -3.6763936E7f

    .line 295
    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->compositeColors(II)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_1_BTRUNK:I

    const v0, 0x5534888f

    .line 296
    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->compositeColors(II)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BRANCH:I

    const v0, -0x33e49e97    # -4.0732068E7f

    .line 297
    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->compositeColors(II)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_2_BTRUNK:I

    const v0, 0x5557b1ae

    .line 298
    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->compositeColors(II)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BRANCH:I

    const v0, -0x339d5b53    # -5.9413172E7f

    .line 299
    invoke-static {v0, p1}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->compositeColors(II)I

    move-result p1

    iput p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->COLOR_TREE_3_BTRUNK:I

    return-void
.end method

.method public updatePercent(F)V
    .locals 2

    .line 303
    iput p1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBounceMax:F

    const/4 v0, 0x0

    .line 304
    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 306
    iget v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mBounceMax:F

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    .line 308
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->getMeasuredHeight()I

    move-result v0

    .line 309
    iget v1, p0, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->mMoveFactor:F

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0xb4

    :goto_0
    invoke-direct {p0, v1, v0}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->updateMountainPath(FI)V

    const/4 v0, 0x0

    .line 310
    invoke-direct {p0, p1, v0}, Lcom/scwang/smartrefresh/header/flyrefresh/MountanScenceView;->updateTreePath(FZ)V

    return-void
.end method

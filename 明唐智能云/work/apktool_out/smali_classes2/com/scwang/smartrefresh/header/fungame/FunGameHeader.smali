.class public Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;
.super Lcom/scwang/smartrefresh/header/fungame/FunGameBase;
.source "FunGameHeader.java"

# interfaces
.implements Lcom/scwang/smartrefresh/layout/api/RefreshHeader;


# instance fields
.field protected DIVIDING_LINE_SIZE:F

.field private bottomMaskTextSize:I

.field private bottomMaskView:Landroid/widget/TextView;

.field private bottomMaskViewText:Ljava/lang/String;

.field private curtainReLayout:Landroid/widget/RelativeLayout;

.field private halfHitBlockHeight:I

.field private isStart:Z

.field private maskReLayout:Landroid/widget/RelativeLayout;

.field private topMaskTextSize:I

.field private topMaskView:Landroid/widget/TextView;

.field private topMaskViewText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 61
    invoke-direct {p0, p1}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 40
    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->DIVIDING_LINE_SIZE:F

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->isStart:Z

    const-string v0, "\u4e0b\u62c9\u5373\u5c06\u5c55\u5f00"

    .line 50
    iput-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskViewText:Ljava/lang/String;

    const-string v0, "\u62d6\u52a8\u63a7\u5236\u6e38\u620f"

    .line 51
    iput-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskViewText:Ljava/lang/String;

    const/16 v0, 0x10

    .line 53
    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskTextSize:I

    .line 55
    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskTextSize:I

    const/4 v0, 0x0

    .line 62
    invoke-direct {p0, p1, v0}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .line 66
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 40
    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->DIVIDING_LINE_SIZE:F

    const/4 v0, 0x0

    .line 48
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->isStart:Z

    const-string v0, "\u4e0b\u62c9\u5373\u5c06\u5c55\u5f00"

    .line 50
    iput-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskViewText:Ljava/lang/String;

    const-string v0, "\u62d6\u52a8\u63a7\u5236\u6e38\u620f"

    .line 51
    iput-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskViewText:Ljava/lang/String;

    const/16 v0, 0x10

    .line 53
    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskTextSize:I

    .line 55
    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskTextSize:I

    .line 67
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 71
    invoke-direct {p0, p1, p2, p3}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p3, 0x3f800000    # 1.0f

    .line 40
    iput p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->DIVIDING_LINE_SIZE:F

    const/4 p3, 0x0

    .line 48
    iput-boolean p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->isStart:Z

    const-string p3, "\u4e0b\u62c9\u5373\u5c06\u5c55\u5f00"

    .line 50
    iput-object p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskViewText:Ljava/lang/String;

    const-string p3, "\u62d6\u52a8\u63a7\u5236\u6e38\u620f"

    .line 51
    iput-object p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskViewText:Ljava/lang/String;

    const/16 p3, 0x10

    .line 53
    iput p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskTextSize:I

    .line 55
    iput p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskTextSize:I

    .line 72
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 77
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/high16 p3, 0x3f800000    # 1.0f

    .line 40
    iput p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->DIVIDING_LINE_SIZE:F

    const/4 p3, 0x0

    .line 48
    iput-boolean p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->isStart:Z

    const-string p3, "\u4e0b\u62c9\u5373\u5c06\u5c55\u5f00"

    .line 50
    iput-object p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskViewText:Ljava/lang/String;

    const-string p3, "\u62d6\u52a8\u63a7\u5236\u6e38\u620f"

    .line 51
    iput-object p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskViewText:Ljava/lang/String;

    const/16 p3, 0x10

    .line 53
    iput p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskTextSize:I

    .line 55
    iput p3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskTextSize:I

    .line 78
    invoke-direct {p0, p1, p2}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->initView(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static synthetic access$000(Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;)Landroid/widget/TextView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;)Landroid/widget/TextView;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskView:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;)Landroid/widget/RelativeLayout;
    .locals 0

    .line 34
    iget-object p0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->maskReLayout:Landroid/widget/RelativeLayout;

    return-object p0
.end method

.method private coverMaskView()V
    .locals 4

    .line 119
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_0

    .line 120
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->mHeaderHeight:I

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 124
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->maskReLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v1, v0}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->curtainReLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {p0, v1, v0}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    iget v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->mHeaderHeight:I

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v0, v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->halfHitBlockHeight:I

    .line 128
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->halfHitBlockHeight:I

    invoke-direct {v0, v2, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 129
    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    iget v3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->halfHitBlockHeight:I

    invoke-direct {v1, v2, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 130
    iget v2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->mHeaderHeight:I

    iget v3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->halfHitBlockHeight:I

    sub-int/2addr v2, v3

    iput v2, v1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 131
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->curtainReLayout:Landroid/widget/RelativeLayout;

    iget-object v3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskView:Landroid/widget/TextView;

    invoke-virtual {v2, v3, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 132
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->curtainReLayout:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskView:Landroid/widget/TextView;

    invoke-virtual {v0, v2, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void
.end method

.method private createMaskTextView(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 1

    .line 109
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/high16 p1, -0x1000000

    .line 110
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, -0x1

    .line 111
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    or-int/lit8 p1, p4, 0x1

    .line 112
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    int-to-float p1, p3

    const/4 p3, 0x2

    .line 113
    invoke-virtual {v0, p3, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 114
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private doStart(J)V
    .locals 8

    .line 137
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskView:Landroid/widget/TextView;

    const/4 v1, 0x2

    new-array v2, v1, [F

    invoke-virtual {v0}, Landroid/widget/TextView;->getTranslationY()F

    move-result v3

    const/4 v4, 0x0

    aput v3, v2, v4

    iget v3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->halfHitBlockHeight:I

    neg-int v3, v3

    int-to-float v3, v3

    const/4 v5, 0x1

    aput v3, v2, v5

    const-string v3, "translationY"

    invoke-static {v0, v3, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 138
    iget-object v2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskView:Landroid/widget/TextView;

    new-array v6, v1, [F

    invoke-virtual {v2}, Landroid/widget/TextView;->getTranslationY()F

    move-result v7

    aput v7, v6, v4

    iget v7, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->halfHitBlockHeight:I

    int-to-float v7, v7

    aput v7, v6, v5

    invoke-static {v2, v3, v6}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 139
    iget-object v3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->maskReLayout:Landroid/widget/RelativeLayout;

    new-array v1, v1, [F

    invoke-virtual {v3}, Landroid/widget/RelativeLayout;->getAlpha()F

    move-result v6

    aput v6, v1, v4

    const/4 v4, 0x0

    aput v4, v1, v5

    const-string v4, "alpha"

    invoke-static {v3, v4, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 141
    new-instance v3, Landroid/animation/AnimatorSet;

    invoke-direct {v3}, Landroid/animation/AnimatorSet;-><init>()V

    .line 142
    invoke-virtual {v3, v0}, Landroid/animation/AnimatorSet;->play(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet$Builder;->with(Landroid/animation/Animator;)Landroid/animation/AnimatorSet$Builder;

    const-wide/16 v0, 0x320

    .line 143
    invoke-virtual {v3, v0, v1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 144
    invoke-virtual {v3, p1, p2}, Landroid/animation/AnimatorSet;->setStartDelay(J)V

    .line 145
    invoke-virtual {v3}, Landroid/animation/AnimatorSet;->start()V

    .line 147
    new-instance p1, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader$1;

    invoke-direct {p1, p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader$1;-><init>(Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;)V

    invoke-virtual {v3, p1}, Landroid/animation/AnimatorSet;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    return-void
.end method

.method private initView(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 83
    sget-object v0, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameHeader:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p2

    .line 85
    sget v0, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameHeader_fgvMaskTopText:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 86
    sget v0, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameHeader_fgvMaskTopText:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskViewText:Ljava/lang/String;

    .line 88
    :cond_0
    sget v0, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameHeader_fgvMaskBottomText:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 89
    sget v0, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameHeader_fgvMaskBottomText:I

    invoke-virtual {p2, v0}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskViewText:Ljava/lang/String;

    .line 92
    :cond_1
    sget v0, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameHeader_fgvBottomTextSize:I

    iget v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskTextSize:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskTextSize:I

    .line 93
    sget v0, Lcom/scwang/smartrefresh/header/R$styleable;->FunGameHeader_fgvBottomTextSize:I

    iget v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskTextSize:I

    invoke-virtual {p2, v0, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v0

    iput v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskTextSize:I

    .line 95
    invoke-virtual {p2}, Landroid/content/res/TypedArray;->recycle()V

    .line 97
    new-instance p2, Landroid/widget/RelativeLayout;

    invoke-direct {p2, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->curtainReLayout:Landroid/widget/RelativeLayout;

    .line 98
    new-instance p2, Landroid/widget/RelativeLayout;

    invoke-direct {p2, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->maskReLayout:Landroid/widget/RelativeLayout;

    const-string v0, "#3A3A3A"

    .line 99
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 101
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskViewText:Ljava/lang/String;

    iget v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskTextSize:I

    const/16 v1, 0x50

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->createMaskTextView(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskView:Landroid/widget/TextView;

    .line 102
    iget-object p2, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskViewText:Ljava/lang/String;

    iget v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskTextSize:I

    const/16 v1, 0x30

    invoke-direct {p0, p1, p2, v0, v1}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->createMaskTextView(Landroid/content/Context;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskView:Landroid/widget/TextView;

    const/4 p1, 0x1

    const/high16 p2, 0x3f000000    # 0.5f

    .line 104
    invoke-static {p2}, Lcom/scwang/smartrefresh/layout/util/DensityUtil;->dp2px(F)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->DIVIDING_LINE_SIZE:F

    return-void
.end method


# virtual methods
.method public onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I
    .locals 1

    .line 222
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->mManualOperation:Z

    if-nez v0, :cond_0

    .line 223
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->postEnd()V

    .line 225
    :cond_0
    invoke-super {p0, p1, p2}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->onFinish(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;Z)I

    move-result p1

    return p1
.end method

.method protected onGameStart()V
    .locals 0

    return-void
.end method

.method public onInitialized(Lcom/scwang/smartrefresh/layout/api/RefreshKernel;II)V
    .locals 0

    .line 210
    invoke-super {p0, p1, p2, p3}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->onInitialized(Lcom/scwang/smartrefresh/layout/api/RefreshKernel;II)V

    .line 211
    invoke-direct {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->coverMaskView()V

    return-void
.end method

.method public onStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;II)V
    .locals 0

    .line 216
    invoke-super {p0, p1, p2, p3}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->onStartAnimator(Lcom/scwang/smartrefresh/layout/api/RefreshLayout;II)V

    .line 217
    invoke-virtual {p0}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->postStart()V

    return-void
.end method

.method public postEnd()V
    .locals 4

    const/4 v0, 0x0

    .line 170
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->isStart:Z

    .line 172
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTranslationY()F

    move-result v2

    iget v3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->halfHitBlockHeight:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 173
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskView:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getTranslationY()F

    move-result v2

    iget v3, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->halfHitBlockHeight:I

    int-to-float v3, v3

    sub-float/2addr v2, v3

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 174
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->maskReLayout:Landroid/widget/RelativeLayout;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setAlpha(F)V

    .line 176
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 177
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 178
    iget-object v1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->maskReLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method

.method public postStart()V
    .locals 2

    .line 163
    iget-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->isStart:Z

    if-nez v0, :cond_0

    const-wide/16 v0, 0xc8

    .line 164
    invoke-direct {p0, v0, v1}, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->doStart(J)V

    const/4 v0, 0x1

    .line 165
    iput-boolean v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->isStart:Z

    :cond_0
    return-void
.end method

.method public setBottomMaskViewText(Ljava/lang/String;)V
    .locals 1

    .line 187
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskViewText:Ljava/lang/String;

    .line 188
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public varargs setPrimaryColors([I)V
    .locals 4

    .line 196
    invoke-super {p0, p1}, Lcom/scwang/smartrefresh/header/fungame/FunGameBase;->setPrimaryColors([I)V

    .line 197
    array-length v0, p1

    if-lez v0, :cond_0

    .line 198
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskView:Landroid/widget/TextView;

    const/4 v1, 0x0

    aget v2, p1, v1

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 199
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskView:Landroid/widget/TextView;

    aget v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 200
    array-length v0, p1

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    .line 201
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->maskReLayout:Landroid/widget/RelativeLayout;

    aget v2, p1, v1

    const/16 v3, 0xc8

    invoke-static {v2, v3}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->setAlphaComponent(II)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    .line 202
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskView:Landroid/widget/TextView;

    aget v2, p1, v1

    invoke-static {v2, v3}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->setAlphaComponent(II)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 203
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->bottomMaskView:Landroid/widget/TextView;

    aget p1, p1, v1

    invoke-static {p1, v3}, Lcom/scwang/smartrefresh/layout/util/ColorUtils;->setAlphaComponent(II)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackgroundColor(I)V

    :cond_0
    return-void
.end method

.method public setTopMaskViewText(Ljava/lang/String;)V
    .locals 1

    .line 182
    iput-object p1, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskViewText:Ljava/lang/String;

    .line 183
    iget-object v0, p0, Lcom/scwang/smartrefresh/header/fungame/FunGameHeader;->topMaskView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

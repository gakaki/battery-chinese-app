.class public Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;
.super Ljava/lang/Object;
.source "FastScroller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller$PopupPosition;,
        Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller$PopupTextVerticalAlignmentMode;
    }
.end annotation


# static fields
.field private static final DEFAULT_AUTO_HIDE_DELAY:I = 0x5dc


# instance fields
.field private mAnimatingShow:Z

.field private mAutoHideAnimator:Landroid/animation/Animator;

.field private mAutoHideDelay:I

.field private mAutoHideEnabled:Z

.field private final mHideRunnable:Ljava/lang/Runnable;

.field private mInvalidateRect:Landroid/graphics/Rect;

.field private mInvalidateTmpRect:Landroid/graphics/Rect;

.field private mIsDragging:Z

.field private mLastY:I

.field private mOffset:Landroid/graphics/Point;

.field private mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

.field private mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

.field private mThumb:Landroid/graphics/Paint;

.field private mThumbActiveColor:I

.field private mThumbHeight:I

.field private mThumbInactiveColor:I

.field private mThumbInactiveState:Z

.field private mThumbPosition:Landroid/graphics/Point;

.field private mThumbWidth:I

.field private mTmpRect:Landroid/graphics/Rect;

.field private mTouchInset:I

.field private mTouchOffset:I

.field private mTouchSlop:I

.field private mTrack:Landroid/graphics/Paint;

.field private mTrackWidth:I

.field rect:Landroid/graphics/RectF;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;Landroid/util/AttributeSet;)V
    .locals 7

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTmpRect:Landroid/graphics/Rect;

    .line 66
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateRect:Landroid/graphics/Rect;

    .line 67
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateTmpRect:Landroid/graphics/Rect;

    .line 76
    new-instance v0, Landroid/graphics/Point;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    .line 77
    new-instance v0, Landroid/graphics/Point;

    const/4 v2, 0x0

    invoke-direct {v0, v2, v2}, Landroid/graphics/Point;-><init>(II)V

    iput-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    const/16 v0, 0x5dc

    .line 83
    iput v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideDelay:I

    const/4 v3, 0x1

    .line 84
    iput-boolean v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideEnabled:Z

    const/high16 v4, 0x79000000

    .line 88
    iput v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbInactiveColor:I

    .line 270
    new-instance v5, Landroid/graphics/RectF;

    invoke-direct {v5}, Landroid/graphics/RectF;-><init>()V

    iput-object v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->rect:Landroid/graphics/RectF;

    .line 109
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    .line 111
    iput-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    .line 112
    new-instance v6, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-direct {v6, v5, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;-><init>(Landroid/content/res/Resources;Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;)V

    iput-object v6, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    const/high16 p2, 0x42500000    # 52.0f

    .line 114
    invoke-static {v5, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/utils/Utils;->toPixels(Landroid/content/res/Resources;F)I

    move-result p2

    iput p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbHeight:I

    const/high16 p2, 0x41600000    # 14.0f

    .line 115
    invoke-static {v5, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/utils/Utils;->toPixels(Landroid/content/res/Resources;F)I

    move-result p2

    iput p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbWidth:I

    const/high16 p2, 0x41400000    # 12.0f

    .line 116
    invoke-static {v5, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/utils/Utils;->toPixels(Landroid/content/res/Resources;F)I

    move-result p2

    iput p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    const/high16 p2, -0x3e400000    # -24.0f

    .line 118
    invoke-static {v5, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/utils/Utils;->toPixels(Landroid/content/res/Resources;F)I

    move-result p2

    iput p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTouchInset:I

    .line 120
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumb:Landroid/graphics/Paint;

    .line 121
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrack:Landroid/graphics/Paint;

    .line 123
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTouchSlop:I

    .line 125
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    sget-object p2, Lcom/mtxny/ibms/R$styleable;->FastScrollRecyclerView:[I

    invoke-virtual {p1, p3, p2, v2, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    .line 128
    :try_start_0
    invoke-virtual {p1, v2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideEnabled:Z

    .line 129
    invoke-virtual {p1, v3, v0}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result p2

    iput p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideDelay:I

    const/4 p2, 0x2

    .line 130
    invoke-virtual {p1, p2, v3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbInactiveState:Z

    const/16 p2, 0x9

    .line 131
    invoke-virtual {p1, p2, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbActiveColor:I

    const/16 p2, 0xb

    .line 132
    invoke-virtual {p1, p2, v4}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    iput p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbInactiveColor:I

    const/16 p2, 0xd

    const/high16 p3, 0x28000000

    .line 134
    invoke-virtual {p1, p2, p3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p2

    const/4 p3, 0x4

    const/high16 v0, -0x1000000

    .line 135
    invoke-virtual {p1, p3, v0}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p3

    const/4 v0, 0x6

    .line 136
    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    const/4 v1, 0x7

    const/high16 v3, 0x42000000    # 32.0f

    .line 137
    invoke-static {v5, v3}, Lcom/mtxny/ibms/recyclerview_fastscroll/utils/Utils;->toScreenPixels(Landroid/content/res/Resources;F)I

    move-result v3

    invoke-virtual {p1, v1, v3}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    const/4 v3, 0x3

    const/high16 v4, 0x42780000    # 62.0f

    .line 138
    invoke-static {v5, v4}, Lcom/mtxny/ibms/recyclerview_fastscroll/utils/Utils;->toPixels(Landroid/content/res/Resources;F)I

    move-result v4

    invoke-virtual {p1, v3, v4}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v3

    const/16 v4, 0x8

    .line 139
    invoke-virtual {p1, v4, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v4

    const/4 v5, 0x5

    .line 140
    invoke-virtual {p1, v5, v2}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v2

    const/16 v5, 0xc

    .line 142
    iget v6, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbWidth:I

    .line 143
    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbWidth:I

    const/16 v5, 0xe

    .line 144
    iget v6, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    .line 145
    invoke-virtual {p1, v5, v6}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    iput v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    .line 147
    iget-object v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrack:Landroid/graphics/Paint;

    invoke-virtual {v5, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 148
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumb:Landroid/graphics/Paint;

    iget-boolean v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbInactiveState:Z

    if-eqz v5, :cond_0

    iget v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbInactiveColor:I

    goto :goto_0

    :cond_0
    iget v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbActiveColor:I

    :goto_0
    invoke-virtual {p2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 149
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {p2, p3}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->setBgColor(I)V

    .line 150
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {p2, v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->setTextColor(I)V

    .line 151
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {p2, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->setTextSize(I)V

    .line 152
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {p2, v3}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->setBackgroundSize(I)V

    .line 153
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {p2, v4}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->setPopupTextVerticalAlignmentMode(I)V

    .line 154
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {p2, v2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->setPopupPosition(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 159
    new-instance p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller$1;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller$1;-><init>(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;)V

    iput-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mHideRunnable:Ljava/lang/Runnable;

    .line 174
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    new-instance p2, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller$2;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller$2;-><init>(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;)V

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    .line 185
    iget-boolean p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideEnabled:Z

    if-eqz p1, :cond_1

    .line 186
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->postAutoHideDelayed()V

    :cond_1
    return-void

    :catchall_0
    move-exception p2

    .line 156
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 157
    throw p2
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;)Z
    .locals 0

    .line 52
    iget-boolean p0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mIsDragging:Z

    return p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;)Landroid/animation/Animator;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideAnimator:Landroid/animation/Animator;

    return-object p0
.end method

.method static synthetic access$102(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;Landroid/animation/Animator;)Landroid/animation/Animator;
    .locals 0

    .line 52
    iput-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideAnimator:Landroid/animation/Animator;

    return-object p1
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;)Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;
    .locals 0

    .line 52
    iget-object p0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    return-object p0
.end method

.method static synthetic access$302(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;Z)Z
    .locals 0

    .line 52
    iput-boolean p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAnimatingShow:Z

    return p1
.end method

.method private isNearPoint(II)Z
    .locals 6

    .line 307
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTmpRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget-object v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    iget v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    iget v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbHeight:I

    add-int/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 309
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTmpRect:Landroid/graphics/Rect;

    iget v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTouchInset:I

    invoke-virtual {v0, v1, v1}, Landroid/graphics/Rect;->inset(II)V

    .line 310
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTmpRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    return p1
.end method


# virtual methods
.method protected cancelAutoHide()V
    .locals 2

    .line 388
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    if-eqz v0, :cond_0

    .line 389
    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mHideRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    .line 274
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    if-ltz v0, :cond_1

    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    if-gez v0, :cond_0

    goto/16 :goto_0

    .line 279
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbWidth:I

    iget v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    sub-int/2addr v2, v3

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget-object v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    .line 280
    invoke-virtual {v3}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getPaddingTop()I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    iget-object v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    add-int/2addr v3, v4

    iget v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbWidth:I

    sub-int/2addr v5, v4

    add-int/2addr v3, v5

    int-to-float v3, v3

    iget-object v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    .line 282
    invoke-virtual {v4}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    add-int/2addr v4, v5

    iget-object v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    invoke-virtual {v5}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getPaddingBottom()I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    .line 279
    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 283
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    int-to-float v2, v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrack:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 289
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->rect:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbWidth:I

    iget v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget-object v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    iget-object v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    iget-object v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbWidth:I

    add-int/2addr v3, v4

    iget v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    sub-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    int-to-float v3, v3

    iget-object v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->y:I

    iget-object v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    add-int/2addr v4, v5

    iget v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbHeight:I

    add-int/2addr v4, v5

    int-to-float v4, v4

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 293
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbWidth:I

    int-to-float v2, v1

    int-to-float v1, v1

    iget-object v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumb:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 299
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->draw(Landroid/graphics/Canvas;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public enableThumbInactiveColor(Z)V
    .locals 1

    .line 446
    iput-boolean p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbInactiveState:Z

    .line 447
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumb:Landroid/graphics/Paint;

    if-eqz p1, :cond_0

    iget p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbInactiveColor:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbActiveColor:I

    :goto_0
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method public getOffsetX()I
    .locals 1

    .line 346
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    return v0
.end method

.method public getThumbHeight()I
    .locals 1

    .line 191
    iget v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbHeight:I

    return v0
.end method

.method public getWidth()I
    .locals 2

    .line 195
    iget v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    iget v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbWidth:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public handleTouchEvent(Landroid/view/MotionEvent;IIILcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;)V
    .locals 4

    .line 208
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 209
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    float-to-int p1, p1

    if-eqz v0, :cond_7

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_5

    const/4 v3, 0x2

    if-eq v0, v3, :cond_0

    const/4 p1, 0x3

    if-eq v0, p1, :cond_5

    goto/16 :goto_0

    .line 218
    :cond_0
    iget-boolean v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mIsDragging:Z

    if-nez v0, :cond_2

    invoke-direct {p0, p2, p3}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->isNearPoint(II)Z

    move-result p2

    if-eqz p2, :cond_2

    sub-int p2, p1, p3

    .line 219
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    iget v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTouchSlop:I

    if-le p2, v0, :cond_2

    .line 220
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    invoke-virtual {p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    invoke-interface {p2, v2}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 221
    iput-boolean v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mIsDragging:Z

    .line 222
    iget p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTouchOffset:I

    sub-int/2addr p4, p3

    add-int/2addr p2, p4

    iput p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTouchOffset:I

    .line 223
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {p2, v2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->animateVisibility(Z)V

    if-eqz p5, :cond_1

    .line 225
    invoke-interface {p5}, Lcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;->onFastScrollStart()V

    .line 227
    :cond_1
    iget-boolean p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbInactiveState:Z

    if-eqz p2, :cond_2

    .line 228
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumb:Landroid/graphics/Paint;

    iget p3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbActiveColor:I

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 231
    :cond_2
    iget-boolean p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mIsDragging:Z

    if-eqz p2, :cond_8

    .line 232
    iget p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mLastY:I

    if-eqz p2, :cond_3

    sub-int/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    iget p3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTouchSlop:I

    if-lt p2, p3, :cond_8

    .line 233
    :cond_3
    iput p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mLastY:I

    .line 235
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    invoke-virtual {p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->isLayoutManagerReversed()Z

    move-result p2

    .line 236
    iget-object p3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    invoke-virtual {p3}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getHeight()I

    move-result p3

    iget p4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbHeight:I

    sub-int/2addr p3, p4

    .line 237
    iget p4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTouchOffset:I

    sub-int/2addr p1, p4

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    int-to-float p3, p3

    div-float/2addr p1, p3

    if-eqz p2, :cond_4

    const/high16 p2, 0x3f800000    # 1.0f

    sub-float p1, p2, p1

    .line 245
    :cond_4
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    invoke-virtual {p2, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->scrollToPositionAtProgress(F)Ljava/lang/String;

    move-result-object p1

    .line 246
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {p2, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->setSectionName(Ljava/lang/String;)V

    .line 247
    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    xor-int/2addr p1, v2

    invoke-virtual {p2, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->animateVisibility(Z)V

    .line 248
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    iget-object p3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget p3, p3, Landroid/graphics/Point;->y:I

    invoke-virtual {p2, p1, p3}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->updateFastScrollerBounds(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;I)Landroid/graphics/Rect;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->invalidate(Landroid/graphics/Rect;)V

    goto :goto_0

    .line 254
    :cond_5
    iput v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTouchOffset:I

    .line 255
    iput v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mLastY:I

    .line 256
    iget-boolean p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mIsDragging:Z

    if-eqz p1, :cond_6

    .line 257
    iput-boolean v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mIsDragging:Z

    .line 258
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->animateVisibility(Z)V

    if-eqz p5, :cond_6

    .line 260
    invoke-interface {p5}, Lcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;->onFastScrollStop()V

    .line 263
    :cond_6
    iget-boolean p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbInactiveState:Z

    if-eqz p1, :cond_8

    .line 264
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumb:Landroid/graphics/Paint;

    iget p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbInactiveColor:I

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_0

    .line 212
    :cond_7
    invoke-direct {p0, p2, p3}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->isNearPoint(II)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 213
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget p1, p1, Landroid/graphics/Point;->y:I

    sub-int/2addr p3, p1

    iput p3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTouchOffset:I

    :cond_8
    :goto_0
    return-void
.end method

.method public isDragging()Z
    .locals 1

    .line 199
    iget-boolean v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mIsDragging:Z

    return v0
.end method

.method protected postAutoHideDelayed()V
    .locals 4

    .line 381
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    if-eqz v0, :cond_0

    .line 382
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->cancelAutoHide()V

    .line 383
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mHideRunnable:Ljava/lang/Runnable;

    iget v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideDelay:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public setAutoHideDelay(I)V
    .locals 0

    .line 421
    iput p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideDelay:I

    .line 422
    iget-boolean p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideEnabled:Z

    if-eqz p1, :cond_0

    .line 423
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->postAutoHideDelayed()V

    :cond_0
    return-void
.end method

.method public setAutoHideEnabled(Z)V
    .locals 0

    .line 428
    iput-boolean p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideEnabled:Z

    if-eqz p1, :cond_0

    .line 430
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->postAutoHideDelayed()V

    goto :goto_0

    .line 432
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->cancelAutoHide()V

    :goto_0
    return-void
.end method

.method public setOffset(II)V
    .locals 6

    .line 327
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    if-ne v0, p1, :cond_0

    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    if-ne v0, p2, :cond_0

    return-void

    .line 331
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget-object v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    iget-object v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    invoke-virtual {v4}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    add-int/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 332
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Point;->set(II)V

    .line 333
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateTmpRect:Landroid/graphics/Rect;

    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget p2, p2, Landroid/graphics/Point;->x:I

    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    add-int/2addr p2, v0

    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    invoke-virtual {v2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getHeight()I

    move-result v2

    iget-object v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    add-int/2addr v2, v3

    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 334
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateRect:Landroid/graphics/Rect;

    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateTmpRect:Landroid/graphics/Rect;

    invoke-virtual {p1, p2}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 335
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateRect:Landroid/graphics/Rect;

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->invalidate(Landroid/graphics/Rect;)V

    return-void
.end method

.method public setOffsetX(I)V
    .locals 1

    .line 341
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-virtual {p0, p1, v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setOffset(II)V

    return-void
.end method

.method public setPopupBgColor(I)V
    .locals 1

    .line 405
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->setBgColor(I)V

    return-void
.end method

.method public setPopupPosition(I)V
    .locals 1

    .line 437
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->setPopupPosition(I)V

    return-void
.end method

.method public setPopupTextColor(I)V
    .locals 1

    .line 409
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->setTextColor(I)V

    return-void
.end method

.method public setPopupTextSize(I)V
    .locals 1

    .line 417
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->setTextSize(I)V

    return-void
.end method

.method public setPopupTypeface(Landroid/graphics/Typeface;)V
    .locals 1

    .line 413
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mPopup:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollPopup;->setTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public setThumbColor(I)V
    .locals 1

    .line 394
    iput p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbActiveColor:I

    .line 395
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumb:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 396
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->invalidate(Landroid/graphics/Rect;)V

    return-void
.end method

.method public setThumbInactiveColor(I)V
    .locals 0

    .line 441
    iput p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbInactiveColor:I

    const/4 p1, 0x1

    .line 442
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->enableThumbInactiveColor(Z)V

    return-void
.end method

.method public setThumbInactiveColor(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 452
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->enableThumbInactiveColor(Z)V

    return-void
.end method

.method public setThumbPosition(II)V
    .locals 6

    .line 314
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    if-ne v0, p1, :cond_0

    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    if-ne v0, p2, :cond_0

    return-void

    .line 318
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateRect:Landroid/graphics/Rect;

    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    iget-object v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->x:I

    iget-object v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v4, v4, Landroid/graphics/Point;->x:I

    add-int/2addr v3, v4

    iget v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    invoke-virtual {v4}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v5, v5, Landroid/graphics/Point;->y:I

    add-int/2addr v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    .line 319
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/Point;->set(II)V

    .line 320
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateTmpRect:Landroid/graphics/Rect;

    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget p2, p2, Landroid/graphics/Point;->x:I

    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->x:I

    add-int/2addr p2, v0

    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v0, v0, Landroid/graphics/Point;->y:I

    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mThumbPosition:Landroid/graphics/Point;

    iget v1, v1, Landroid/graphics/Point;->x:I

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrackWidth:I

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    invoke-virtual {v2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getHeight()I

    move-result v2

    iget-object v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mOffset:Landroid/graphics/Point;

    iget v3, v3, Landroid/graphics/Point;->y:I

    add-int/2addr v2, v3

    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/graphics/Rect;->set(IIII)V

    .line 321
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateRect:Landroid/graphics/Rect;

    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateTmpRect:Landroid/graphics/Rect;

    invoke-virtual {p1, p2}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 322
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateRect:Landroid/graphics/Rect;

    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->invalidate(Landroid/graphics/Rect;)V

    return-void
.end method

.method public setTrackColor(I)V
    .locals 1

    .line 400
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mTrack:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 401
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mRecyclerView:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mInvalidateRect:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->invalidate(Landroid/graphics/Rect;)V

    return-void
.end method

.method public show()V
    .locals 4

    .line 350
    iget-boolean v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAnimatingShow:Z

    if-nez v0, :cond_1

    .line 351
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideAnimator:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    .line 352
    invoke-virtual {v0}, Landroid/animation/Animator;->cancel()V

    :cond_0
    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput v2, v1, v2

    const-string v2, "offsetX"

    .line 354
    invoke-static {p0, v2, v1}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object v1

    iput-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideAnimator:Landroid/animation/Animator;

    .line 355
    new-instance v2, Landroidx/interpolator/view/animation/LinearOutSlowInInterpolator;

    invoke-direct {v2}, Landroidx/interpolator/view/animation/LinearOutSlowInInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 356
    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideAnimator:Landroid/animation/Animator;

    const-wide/16 v2, 0x96

    invoke-virtual {v1, v2, v3}, Landroid/animation/Animator;->setDuration(J)Landroid/animation/Animator;

    .line 357
    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideAnimator:Landroid/animation/Animator;

    new-instance v2, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller$3;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller$3;-><init>(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;)V

    invoke-virtual {v1, v2}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    .line 370
    iput-boolean v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAnimatingShow:Z

    .line 371
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideAnimator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->start()V

    .line 373
    :cond_1
    iget-boolean v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->mAutoHideEnabled:Z

    if-eqz v0, :cond_2

    .line 374
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->postAutoHideDelayed()V

    goto :goto_0

    .line 376
    :cond_2
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->cancelAutoHide()V

    :goto_0
    return-void
.end method

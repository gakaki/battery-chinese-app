.class public Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;
.super Landroidx/recyclerview/widget/RecyclerView;
.source "FastScrollRecyclerView.java"

# interfaces
.implements Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;,
        Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$SectionedAdapter;,
        Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollOffsetInvalidator;,
        Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "FastScrollRecyclerView"


# instance fields
.field private mDownX:I

.field private mDownY:I

.field private mFastScrollEnabled:Z

.field private mLastY:I

.field private mScrollOffsetInvalidator:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollOffsetInvalidator;

.field private mScrollOffsets:Landroid/util/SparseIntArray;

.field private mScrollPosState:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;

.field private mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

.field private mStateChangeListener:Lcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 76
    invoke-direct {p0, p1, v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 80
    invoke-direct {p0, p1, p2, v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 3

    .line 84
    invoke-direct {p0, p1, p2, p3}, Landroidx/recyclerview/widget/RecyclerView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p3, 0x1

    .line 47
    iput-boolean p3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mFastScrollEnabled:Z

    .line 64
    new-instance v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;

    invoke-direct {v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollPosState:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;

    .line 86
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v0

    sget-object v1, Lcom/mtxny/ibms/R$styleable;->FastScrollRecyclerView:[I

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v1, v2, v2}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    const/16 v1, 0xa

    .line 89
    :try_start_0
    invoke-virtual {v0, v1, p3}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p3

    iput-boolean p3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mFastScrollEnabled:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 91
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 94
    new-instance p3, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-direct {p3, p1, p0, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;-><init>(Landroid/content/Context;Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;Landroid/util/AttributeSet;)V

    iput-object p3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    .line 95
    new-instance p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollOffsetInvalidator;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollOffsetInvalidator;-><init>(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$1;)V

    iput-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollOffsetInvalidator:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollOffsetInvalidator;

    .line 96
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollOffsets:Landroid/util/SparseIntArray;

    return-void

    :catchall_0
    move-exception p1

    .line 91
    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    .line 92
    throw p1
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;)Landroid/util/SparseIntArray;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollOffsets:Landroid/util/SparseIntArray;

    return-object p0
.end method

.method private calculateAdapterHeight()I
    .locals 2

    .line 481
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    instance-of v0, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;

    if-eqz v0, :cond_0

    .line 484
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->calculateScrollDistanceToPosition(I)I

    move-result v0

    return v0

    .line 482
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "calculateAdapterHeight() should only be called where the RecyclerView.Adapter is an instance of MeasurableAdapter"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private calculateScrollDistanceToPosition(I)I
    .locals 5

    .line 451
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    instance-of v0, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;

    if-eqz v0, :cond_2

    .line 455
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollOffsets:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v0

    if-ltz v0, :cond_0

    .line 456
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollOffsets:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->get(I)I

    move-result p1

    return p1

    .line 460
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v1, p1, :cond_1

    .line 465
    iget-object v3, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollOffsets:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v1, v2}, Landroid/util/SparseIntArray;->put(II)V

    .line 466
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result v3

    .line 467
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v4

    invoke-interface {v0, p0, v4, v3}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;->getViewTypeHeight(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 470
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollOffsets:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1, v2}, Landroid/util/SparseIntArray;->put(II)V

    return v2

    .line 452
    :cond_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "calculateScrollDistanceToPosition() should only be called where the RecyclerView.Adapter is an instance of MeasurableAdapter"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private findItemPosition(F)F
    .locals 6

    .line 346
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    instance-of v0, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;

    if-eqz v0, :cond_3

    .line 347
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;

    .line 348
    invoke-direct {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->calculateAdapterHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float v1, v1, p1

    float-to-int v1, v1

    const/4 v2, 0x0

    .line 350
    :goto_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 351
    invoke-direct {p0, v2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->calculateScrollDistanceToPosition(I)I

    move-result v3

    .line 352
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v4

    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result v5

    invoke-interface {v0, p0, v4, v5}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;->getViewTypeHeight(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)I

    move-result v4

    add-int/2addr v4, v3

    .line 353
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    if-ne v2, v5, :cond_0

    if-lt v1, v3, :cond_1

    if-gt v1, v4, :cond_1

    int-to-float p1, v2

    return p1

    :cond_0
    if-lt v1, v3, :cond_1

    if-ge v1, v4, :cond_1

    int-to-float p1, v2

    return p1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 365
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Failed to find a view at the provided scroll fraction ("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FastScrollRecyclerView"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 366
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    int-to-float v0, v0

    mul-float p1, p1, v0

    return p1

    .line 368
    :cond_3
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p1

    return v0
.end method

.method private findMeasureAdapterFirstVisiblePosition(I)I
    .locals 8

    .line 318
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    instance-of v0, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;

    if-eqz v0, :cond_3

    .line 319
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 320
    :goto_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_2

    .line 321
    invoke-direct {p0, v2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->calculateScrollDistanceToPosition(I)I

    move-result v3

    .line 322
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v5

    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v6

    invoke-virtual {v6, v2}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result v6

    invoke-interface {v0, p0, v5, v6}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;->getViewTypeHeight(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)I

    move-result v5

    add-int/2addr v5, v3

    .line 323
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v6

    sub-int/2addr v6, v4

    if-ne v2, v6, :cond_0

    if-lt p1, v3, :cond_1

    if-gt p1, v5, :cond_1

    return v2

    :cond_0
    if-lt p1, v3, :cond_1

    if-ge p1, v5, :cond_1

    return v2

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 333
    :cond_2
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->calculateScrollDistanceToPosition(I)I

    move-result v2

    .line 334
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v3

    sub-int/2addr v3, v4

    invoke-direct {p0, v3}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->calculateScrollDistanceToPosition(I)I

    move-result v3

    .line 335
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-virtual {p0, v5}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v5

    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v6

    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v7

    sub-int/2addr v7, v4

    invoke-virtual {v6, v7}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result v6

    invoke-interface {v0, p0, v5, v6}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;->getViewTypeHeight(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)I

    move-result v0

    add-int/2addr v3, v0

    .line 336
    new-instance v0, Ljava/lang/IllegalStateException;

    const/4 v5, 0x3

    new-array v5, v5, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v5, v1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    aput-object p1, v5, v4

    const/4 p1, 0x2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v5, p1

    const-string p1, "Invalid passed height: %d, [low: %d, height: %d]"

    invoke-static {p1, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 338
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "findMeasureAdapterFirstVisiblePosition() should only be called where the RecyclerView.Adapter is an instance of MeasurableAdapter"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private getCurScrollState(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;)V
    .locals 4

    const/4 v0, -0x1

    .line 414
    iput v0, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowIndex:I

    .line 415
    iput v0, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowTopOffset:I

    .line 416
    iput v0, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowHeight:I

    .line 418
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    if-eqz v0, :cond_3

    .line 421
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getChildCount()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 425
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 427
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getChildAdapterPosition(Landroid/view/View;)I

    move-result v1

    iput v1, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowIndex:I

    .line 428
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v1

    instance-of v1, v1, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v1, :cond_1

    .line 429
    iget v1, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowIndex:I

    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I

    move-result v2

    div-int/2addr v1, v2

    iput v1, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowIndex:I

    .line 431
    :cond_1
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v1

    instance-of v1, v1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;

    if-eqz v1, :cond_2

    .line 432
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v0

    iput v0, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowTopOffset:I

    .line 433
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;

    iget v1, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowIndex:I

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    iget v3, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowIndex:I

    invoke-virtual {v2, v3}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result v2

    invoke-interface {v0, p0, v1, v2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;->getViewTypeHeight(Landroidx/recyclerview/widget/RecyclerView;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)I

    move-result v0

    iput v0, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowHeight:I

    goto :goto_0

    .line 435
    :cond_2
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getDecoratedTop(Landroid/view/View;)I

    move-result v1

    iput v1, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowTopOffset:I

    .line 436
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getTopDecorationHeight(Landroid/view/View;)I

    move-result v2

    add-int/2addr v1, v2

    .line 437
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->getBottomDecorationHeight(Landroid/view/View;)I

    move-result v0

    add-int/2addr v1, v0

    iput v1, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowHeight:I

    :cond_3
    :goto_0
    return-void
.end method

.method private handleTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 18

    move-object/from16 v0, p0

    .line 145
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    .line 146
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    float-to-int v5, v2

    .line 147
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v10, v2

    if-eqz v1, :cond_2

    const/4 v2, 0x1

    if-eq v1, v2, :cond_1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_0

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    goto :goto_0

    .line 156
    :cond_0
    iput v10, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mLastY:I

    .line 157
    iget-object v6, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    iget v8, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mDownX:I

    iget v9, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mDownY:I

    iget-object v11, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mStateChangeListener:Lcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;

    move-object/from16 v7, p1

    invoke-virtual/range {v6 .. v11}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->handleTouchEvent(Landroid/view/MotionEvent;IIILcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;)V

    goto :goto_0

    .line 161
    :cond_1
    iget-object v12, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    iget v14, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mDownX:I

    iget v15, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mDownY:I

    iget v1, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mLastY:I

    iget-object v2, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mStateChangeListener:Lcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;

    move-object/from16 v13, p1

    move/from16 v16, v1

    move-object/from16 v17, v2

    invoke-virtual/range {v12 .. v17}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->handleTouchEvent(Landroid/view/MotionEvent;IIILcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;)V

    goto :goto_0

    .line 151
    :cond_2
    iput v5, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mDownX:I

    .line 152
    iput v10, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mLastY:I

    iput v10, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mDownY:I

    .line 153
    iget-object v3, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    iget-object v8, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mStateChangeListener:Lcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;

    move-object/from16 v4, p1

    move v6, v10

    move v7, v10

    invoke-virtual/range {v3 .. v8}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->handleTouchEvent(Landroid/view/MotionEvent;IIILcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;)V

    .line 164
    :goto_0
    iget-object v1, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->isDragging()Z

    move-result v1

    return v1
.end method


# virtual methods
.method public allowThumbInactiveColor(Z)V
    .locals 1

    .line 537
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->enableThumbInactiveColor(Z)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .locals 1

    .line 195
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->draw(Landroid/graphics/Canvas;)V

    .line 196
    iget-boolean v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mFastScrollEnabled:Z

    if-eqz v0, :cond_0

    .line 197
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->onUpdateScrollbar()V

    .line 198
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->draw(Landroid/graphics/Canvas;)V

    :cond_0
    return-void
.end method

.method protected getAvailableScrollBarHeight()I
    .locals 2

    .line 189
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    .line 190
    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->getThumbHeight()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method protected getAvailableScrollHeight(II)I
    .locals 2

    .line 179
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getHeight()I

    move-result v0

    .line 180
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getPaddingTop()I

    move-result v1

    add-int/2addr v1, p2

    add-int/2addr v1, p1

    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getPaddingBottom()I

    move-result p1

    add-int/2addr v1, p1

    sub-int/2addr v1, v0

    return v1
.end method

.method public getScrollBarThumbHeight()I
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->getThumbHeight()I

    move-result v0

    return v0
.end method

.method public getScrollBarWidth()I
    .locals 1

    .line 100
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->getWidth()I

    move-result v0

    return v0
.end method

.method protected isLayoutManagerReversed()Z
    .locals 1

    .line 403
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v0, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v0, :cond_0

    .line 404
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->getReverseLayout()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method protected onFinishInflate()V
    .locals 0

    .line 109
    invoke-super {p0}, Landroidx/recyclerview/widget/RecyclerView;->onFinishInflate()V

    .line 110
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->addOnItemTouchListener(Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;)V

    return-void
.end method

.method public onInterceptTouchEvent(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 132
    invoke-direct {p0, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->handleTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method

.method public onRequestDisallowInterceptTouchEvent(Z)V
    .locals 0

    return-void
.end method

.method public onTouchEvent(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)V
    .locals 0

    .line 137
    invoke-direct {p0, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->handleTouchEvent(Landroid/view/MotionEvent;)Z

    return-void
.end method

.method public onUpdateScrollbar()V
    .locals 4

    .line 377
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 381
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    .line 382
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v1

    instance-of v1, v1, Landroidx/recyclerview/widget/GridLayoutManager;

    if-eqz v1, :cond_1

    .line 383
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v1

    check-cast v1, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I

    move-result v1

    int-to-double v2, v0

    int-to-double v0, v1

    div-double/2addr v2, v0

    .line 384
    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    :cond_1
    const/4 v1, -0x1

    if-nez v0, :cond_2

    .line 388
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, v1, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setThumbPosition(II)V

    return-void

    .line 393
    :cond_2
    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollPosState:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;

    invoke-direct {p0, v2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getCurScrollState(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;)V

    .line 394
    iget-object v2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollPosState:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;

    iget v2, v2, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowIndex:I

    if-gez v2, :cond_3

    .line 395
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, v1, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setThumbPosition(II)V

    return-void

    .line 399
    :cond_3
    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollPosState:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;

    invoke-virtual {p0, v1, v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->updateThumbPosition(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;I)V

    return-void
.end method

.method public scrollToPositionAtProgress(F)Ljava/lang/String;
    .locals 8

    .line 261
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 267
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v2

    instance-of v2, v2, Landroidx/recyclerview/widget/GridLayoutManager;

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    .line 268
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/GridLayoutManager;->getSpanCount()I

    move-result v2

    int-to-double v4, v0

    int-to-double v6, v2

    div-double/2addr v4, v6

    .line 269
    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v0, v4

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    .line 273
    :goto_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->stopScroll()V

    .line 275
    iget-object v4, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollPosState:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;

    invoke-direct {p0, v4}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getCurScrollState(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;)V

    .line 283
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v4

    instance-of v4, v4, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;

    const/4 v5, 0x0

    if-eqz v4, :cond_2

    .line 284
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->findItemPosition(F)F

    move-result v0

    .line 285
    invoke-direct {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->calculateAdapterHeight()I

    move-result v2

    invoke-virtual {p0, v2, v5}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAvailableScrollHeight(II)I

    move-result v2

    int-to-float v2, v2

    mul-float v2, v2, p1

    float-to-int v2, v2

    .line 287
    invoke-direct {p0, v2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->findMeasureAdapterFirstVisiblePosition(I)I

    move-result v4

    .line 288
    invoke-direct {p0, v4}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->calculateScrollDistanceToPosition(I)I

    move-result v5

    sub-int/2addr v5, v2

    goto :goto_1

    .line 290
    :cond_2
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->findItemPosition(F)F

    move-result v4

    .line 291
    iget-object v6, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollPosState:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;

    iget v6, v6, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowHeight:I

    mul-int v0, v0, v6

    invoke-virtual {p0, v0, v5}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAvailableScrollHeight(II)I

    move-result v0

    int-to-float v0, v0

    mul-float v0, v0, p1

    float-to-int v0, v0

    mul-int v2, v2, v0

    .line 299
    iget-object v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollPosState:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;

    iget v5, v5, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowHeight:I

    div-int/2addr v2, v5

    .line 300
    iget-object v5, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollPosState:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;

    iget v5, v5, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowHeight:I

    rem-int/2addr v0, v5

    neg-int v5, v0

    move v0, v4

    move v4, v2

    .line 303
    :goto_1
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v2

    check-cast v2, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 304
    invoke-virtual {v2, v4, v5}, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V

    .line 306
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v2

    instance-of v2, v2, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$SectionedAdapter;

    if-nez v2, :cond_3

    return-object v1

    :cond_3
    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float p1, p1, v1

    if-nez p1, :cond_4

    .line 310
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemCount()I

    move-result p1

    sub-int/2addr p1, v3

    int-to-float v0, p1

    :cond_4
    float-to-int p1, v0

    .line 312
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$SectionedAdapter;

    .line 313
    invoke-interface {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$SectionedAdapter;->getSectionName(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V
    .locals 2

    .line 115
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 116
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollOffsetInvalidator:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollOffsetInvalidator;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->unregisterAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V

    :cond_0
    if-eqz p1, :cond_1

    .line 120
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollOffsetInvalidator:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollOffsetInvalidator;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->registerAdapterDataObserver(Landroidx/recyclerview/widget/RecyclerView$AdapterDataObserver;)V

    .line 123
    :cond_1
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method public setAutoHideDelay(I)V
    .locals 1

    .line 516
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setAutoHideDelay(I)V

    return-void
.end method

.method public setAutoHideEnabled(Z)V
    .locals 1

    .line 520
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setAutoHideEnabled(Z)V

    return-void
.end method

.method public setFastScrollEnabled(Z)V
    .locals 0

    .line 546
    iput-boolean p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mFastScrollEnabled:Z

    return-void
.end method

.method public setOnFastScrollStateChangeListener(Lcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;)V
    .locals 0

    .line 524
    iput-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mStateChangeListener:Lcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;

    return-void
.end method

.method public setPopUpTypeface(Landroid/graphics/Typeface;)V
    .locals 1

    .line 512
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setPopupTypeface(Landroid/graphics/Typeface;)V

    return-void
.end method

.method public setPopupBgColor(I)V
    .locals 1

    .line 500
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setPopupBgColor(I)V

    return-void
.end method

.method public setPopupPosition(I)V
    .locals 1

    .line 560
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setPopupPosition(I)V

    return-void
.end method

.method public setPopupTextColor(I)V
    .locals 1

    .line 504
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setPopupTextColor(I)V

    return-void
.end method

.method public setPopupTextSize(I)V
    .locals 1

    .line 508
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setPopupTextSize(I)V

    return-void
.end method

.method public setStateChangeListener(Lcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 529
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->setOnFastScrollStateChangeListener(Lcom/mtxny/ibms/recyclerview_fastscroll/interfaces/OnFastScrollStateChangeListener;)V

    return-void
.end method

.method public setThumbColor(I)V
    .locals 1

    .line 492
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setThumbColor(I)V

    return-void
.end method

.method public setThumbEnabled(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 551
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->setFastScrollEnabled(Z)V

    return-void
.end method

.method public setThumbInactiveColor(I)V
    .locals 1

    .line 533
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setThumbInactiveColor(I)V

    return-void
.end method

.method public setThumbInactiveColor(Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 542
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->allowThumbInactiveColor(Z)V

    return-void
.end method

.method public setTrackColor(I)V
    .locals 1

    .line 496
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setTrackColor(I)V

    return-void
.end method

.method public showScrollbar()V
    .locals 1

    .line 488
    iget-object v0, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->show()V

    return-void
.end method

.method protected updateThumbPosition(Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;I)V
    .locals 4

    .line 215
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAdapter()Landroidx/recyclerview/widget/RecyclerView$Adapter;

    move-result-object v0

    instance-of v0, v0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$MeasurableAdapter;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 216
    invoke-direct {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->calculateAdapterHeight()I

    move-result p2

    invoke-virtual {p0, p2, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAvailableScrollHeight(II)I

    move-result p2

    .line 217
    iget v0, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowIndex:I

    invoke-direct {p0, v0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->calculateScrollDistanceToPosition(I)I

    move-result v0

    goto :goto_0

    .line 219
    :cond_0
    iget v0, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowHeight:I

    mul-int p2, p2, v0

    invoke-virtual {p0, p2, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAvailableScrollHeight(II)I

    move-result p2

    .line 220
    iget v0, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowIndex:I

    iget v2, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowHeight:I

    mul-int v0, v0, v2

    .line 223
    :goto_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getAvailableScrollBarHeight()I

    move-result v2

    if-gtz p2, :cond_1

    .line 227
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    const/4 p2, -0x1

    invoke-virtual {p1, p2, p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setThumbPosition(II)V

    return-void

    .line 234
    :cond_1
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getPaddingTop()I

    move-result v3

    add-int/2addr v3, v0

    invoke-static {p2, v3}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 235
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->isLayoutManagerReversed()Z

    move-result v3

    if-eqz v3, :cond_2

    .line 236
    iget p1, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowTopOffset:I

    add-int/2addr v0, p1

    sub-int/2addr v0, v2

    goto :goto_1

    .line 238
    :cond_2
    iget p1, p1, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView$ScrollPositionState;->rowTopOffset:I

    sub-int/2addr v0, p1

    :goto_1
    int-to-float p1, v0

    int-to-float p2, p2

    div-float/2addr p1, p2

    int-to-float p2, v2

    mul-float p1, p1, p2

    float-to-int p1, p1

    .line 241
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->isLayoutManagerReversed()Z

    move-result p2

    if-eqz p2, :cond_3

    sub-int/2addr v2, p1

    .line 242
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getPaddingBottom()I

    move-result p1

    add-int/2addr v2, p1

    goto :goto_2

    .line 244
    :cond_3
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getPaddingTop()I

    move-result p2

    add-int v2, p1, p2

    .line 249
    :goto_2
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/recyclerview_fastscroll/utils/Utils;->isRtl(Landroid/content/res/Resources;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_3

    .line 252
    :cond_4
    invoke-virtual {p0}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->getWidth()I

    move-result p1

    iget-object p2, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {p2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->getWidth()I

    move-result p2

    sub-int v1, p1, p2

    .line 254
    :goto_3
    iget-object p1, p0, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->mScrollbar:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;

    invoke-virtual {p1, v1, v2}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScroller;->setThumbPosition(II)V

    return-void
.end method

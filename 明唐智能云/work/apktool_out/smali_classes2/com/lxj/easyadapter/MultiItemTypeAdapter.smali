.class public Lcom/lxj/easyadapter/MultiItemTypeAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "MultiItemTypeAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;,
        Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/lxj/easyadapter/ViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field private static final BASE_ITEM_TYPE_FOOTER:I = 0x30d40

.field private static final BASE_ITEM_TYPE_HEADER:I = 0x186a0


# instance fields
.field protected mDatas:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field private mFootViews:Landroidx/collection/SparseArrayCompat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SparseArrayCompat<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private mHeaderViews:Landroidx/collection/SparseArrayCompat;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/collection/SparseArrayCompat<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field protected mItemViewDelegateManager:Lcom/lxj/easyadapter/ItemViewDelegateManager;

.field protected mOnItemClickListener:Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "TT;>;)V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 19
    new-instance v0, Landroidx/collection/SparseArrayCompat;

    invoke-direct {v0}, Landroidx/collection/SparseArrayCompat;-><init>()V

    iput-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mHeaderViews:Landroidx/collection/SparseArrayCompat;

    .line 20
    new-instance v0, Landroidx/collection/SparseArrayCompat;

    invoke-direct {v0}, Landroidx/collection/SparseArrayCompat;-><init>()V

    iput-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mFootViews:Landroidx/collection/SparseArrayCompat;

    .line 29
    iput-object p1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mDatas:Ljava/util/List;

    .line 30
    new-instance p1, Lcom/lxj/easyadapter/ItemViewDelegateManager;

    invoke-direct {p1}, Lcom/lxj/easyadapter/ItemViewDelegateManager;-><init>()V

    iput-object p1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mItemViewDelegateManager:Lcom/lxj/easyadapter/ItemViewDelegateManager;

    return-void
.end method

.method static synthetic access$000(Lcom/lxj/easyadapter/MultiItemTypeAdapter;)Landroidx/collection/SparseArrayCompat;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mHeaderViews:Landroidx/collection/SparseArrayCompat;

    return-object p0
.end method

.method static synthetic access$100(Lcom/lxj/easyadapter/MultiItemTypeAdapter;)Landroidx/collection/SparseArrayCompat;
    .locals 0

    .line 15
    iget-object p0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mFootViews:Landroidx/collection/SparseArrayCompat;

    return-object p0
.end method

.method private getRealItemCount()I
    .locals 2

    .line 156
    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getItemCount()I

    move-result v0

    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getHeadersCount()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getFootersCount()I

    move-result v1

    sub-int/2addr v0, v1

    return v0
.end method

.method private isFooterViewPos(I)Z
    .locals 2

    .line 152
    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getHeadersCount()I

    move-result v0

    invoke-direct {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getRealItemCount()I

    move-result v1

    add-int/2addr v0, v1

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private isHeaderViewPos(I)Z
    .locals 1

    .line 148
    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getHeadersCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method


# virtual methods
.method public addFootView(Landroid/view/View;)V
    .locals 3

    .line 163
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mFootViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0}, Landroidx/collection/SparseArrayCompat;->size()I

    move-result v1

    const v2, 0x30d40

    add-int/2addr v1, v2

    invoke-virtual {v0, v1, p1}, Landroidx/collection/SparseArrayCompat;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public addHeaderView(Landroid/view/View;)V
    .locals 3

    .line 159
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mHeaderViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0}, Landroidx/collection/SparseArrayCompat;->size()I

    move-result v1

    const v2, 0x186a0

    add-int/2addr v1, v2

    invoke-virtual {v0, v1, p1}, Landroidx/collection/SparseArrayCompat;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public addItemViewDelegate(ILcom/lxj/easyadapter/ItemViewDelegate;)Lcom/lxj/easyadapter/MultiItemTypeAdapter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/lxj/easyadapter/ItemViewDelegate<",
            "TT;>;)",
            "Lcom/lxj/easyadapter/MultiItemTypeAdapter;"
        }
    .end annotation

    .line 184
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mItemViewDelegateManager:Lcom/lxj/easyadapter/ItemViewDelegateManager;

    invoke-virtual {v0, p1, p2}, Lcom/lxj/easyadapter/ItemViewDelegateManager;->addDelegate(ILcom/lxj/easyadapter/ItemViewDelegate;)Lcom/lxj/easyadapter/ItemViewDelegateManager;

    return-object p0
.end method

.method public addItemViewDelegate(Lcom/lxj/easyadapter/ItemViewDelegate;)Lcom/lxj/easyadapter/MultiItemTypeAdapter;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lxj/easyadapter/ItemViewDelegate<",
            "TT;>;)",
            "Lcom/lxj/easyadapter/MultiItemTypeAdapter;"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mItemViewDelegateManager:Lcom/lxj/easyadapter/ItemViewDelegateManager;

    invoke-virtual {v0, p1}, Lcom/lxj/easyadapter/ItemViewDelegateManager;->addDelegate(Lcom/lxj/easyadapter/ItemViewDelegate;)Lcom/lxj/easyadapter/ItemViewDelegateManager;

    return-object p0
.end method

.method public convert(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/lxj/easyadapter/ViewHolder;",
            "TT;)V"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mItemViewDelegateManager:Lcom/lxj/easyadapter/ItemViewDelegateManager;

    invoke-virtual {p1}, Lcom/lxj/easyadapter/ViewHolder;->getAdapterPosition()I

    move-result v1

    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getHeadersCount()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, p1, p2, v1}, Lcom/lxj/easyadapter/ItemViewDelegateManager;->convert(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V

    return-void
.end method

.method public getDatas()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 175
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mDatas:Ljava/util/List;

    return-object v0
.end method

.method public getFootersCount()I
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mFootViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0}, Landroidx/collection/SparseArrayCompat;->size()I

    move-result v0

    return v0
.end method

.method public getHeadersCount()I
    .locals 1

    .line 167
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mHeaderViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0}, Landroidx/collection/SparseArrayCompat;->size()I

    move-result v0

    return v0
.end method

.method public getItemCount()I
    .locals 3

    .line 144
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mDatas:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 145
    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getHeadersCount()I

    move-result v1

    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getFootersCount()I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v1, v0

    return v1
.end method

.method public getItemViewType(I)I
    .locals 3

    .line 35
    invoke-direct {p0, p1}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->isHeaderViewPos(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 36
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mHeaderViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0, p1}, Landroidx/collection/SparseArrayCompat;->keyAt(I)I

    move-result p1

    return p1

    .line 37
    :cond_0
    invoke-direct {p0, p1}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->isFooterViewPos(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 38
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mFootViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getHeadersCount()I

    move-result v1

    sub-int/2addr p1, v1

    invoke-direct {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getRealItemCount()I

    move-result v1

    sub-int/2addr p1, v1

    invoke-virtual {v0, p1}, Landroidx/collection/SparseArrayCompat;->keyAt(I)I

    move-result p1

    return p1

    .line 40
    :cond_1
    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->useItemViewDelegateManager()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->getItemViewType(I)I

    move-result p1

    return p1

    .line 41
    :cond_2
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mItemViewDelegateManager:Lcom/lxj/easyadapter/ItemViewDelegateManager;

    iget-object v1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mDatas:Ljava/util/List;

    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getHeadersCount()I

    move-result v2

    sub-int v2, p1, v2

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getHeadersCount()I

    move-result v2

    sub-int/2addr p1, v2

    invoke-virtual {v0, v1, p1}, Lcom/lxj/easyadapter/ItemViewDelegateManager;->getItemViewType(Ljava/lang/Object;I)I

    move-result p1

    return p1
.end method

.method protected isEnabled(I)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 1

    .line 116
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 117
    new-instance v0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$3;

    invoke-direct {v0, p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter$3;-><init>(Lcom/lxj/easyadapter/MultiItemTypeAdapter;)V

    invoke-static {p1, v0}, Lcom/lxj/easyadapter/WrapperUtils;->onAttachedToRecyclerView(Landroidx/recyclerview/widget/RecyclerView;Lcom/lxj/easyadapter/WrapperUtils$SpanSizeCallback;)V

    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 15
    check-cast p1, Lcom/lxj/easyadapter/ViewHolder;

    invoke-virtual {p0, p1, p2}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->onBindViewHolder(Lcom/lxj/easyadapter/ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/lxj/easyadapter/ViewHolder;I)V
    .locals 2

    .line 105
    invoke-direct {p0, p2}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->isHeaderViewPos(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 108
    :cond_0
    invoke-direct {p0, p2}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->isFooterViewPos(I)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 111
    :cond_1
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mDatas:Ljava/util/List;

    invoke-virtual {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getHeadersCount()I

    move-result v1

    sub-int/2addr p2, v1

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->convert(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 15
    invoke-virtual {p0, p1, p2}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/lxj/easyadapter/ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/lxj/easyadapter/ViewHolder;
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mHeaderViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0, p2}, Landroidx/collection/SparseArrayCompat;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 48
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mHeaderViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0, p2}, Landroidx/collection/SparseArrayCompat;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-static {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->createViewHolder(Landroid/content/Context;Landroid/view/View;)Lcom/lxj/easyadapter/ViewHolder;

    move-result-object p1

    return-object p1

    .line 51
    :cond_0
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mFootViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0, p2}, Landroidx/collection/SparseArrayCompat;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 52
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mFootViews:Landroidx/collection/SparseArrayCompat;

    invoke-virtual {v0, p2}, Landroidx/collection/SparseArrayCompat;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/View;

    invoke-static {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->createViewHolder(Landroid/content/Context;Landroid/view/View;)Lcom/lxj/easyadapter/ViewHolder;

    move-result-object p1

    return-object p1

    .line 55
    :cond_1
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mItemViewDelegateManager:Lcom/lxj/easyadapter/ItemViewDelegateManager;

    invoke-virtual {v0, p2}, Lcom/lxj/easyadapter/ItemViewDelegateManager;->getItemViewDelegate(I)Lcom/lxj/easyadapter/ItemViewDelegate;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 p1, 0x0

    return-object p1

    .line 59
    :cond_2
    invoke-interface {v0}, Lcom/lxj/easyadapter/ItemViewDelegate;->getLayoutId()I

    move-result v0

    .line 60
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1, v0}, Lcom/lxj/easyadapter/ViewHolder;->createViewHolder(Landroid/content/Context;Landroid/view/ViewGroup;I)Lcom/lxj/easyadapter/ViewHolder;

    move-result-object v0

    .line 61
    invoke-virtual {v0}, Lcom/lxj/easyadapter/ViewHolder;->getConvertView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->onViewHolderCreated(Lcom/lxj/easyadapter/ViewHolder;Landroid/view/View;)V

    .line 62
    invoke-virtual {p0, p1, v0, p2}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->setListener(Landroid/view/ViewGroup;Lcom/lxj/easyadapter/ViewHolder;I)V

    return-object v0
.end method

.method public bridge synthetic onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V
    .locals 0

    .line 15
    check-cast p1, Lcom/lxj/easyadapter/ViewHolder;

    invoke-virtual {p0, p1}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->onViewAttachedToWindow(Lcom/lxj/easyadapter/ViewHolder;)V

    return-void
.end method

.method public onViewAttachedToWindow(Lcom/lxj/easyadapter/ViewHolder;)V
    .locals 2

    .line 135
    invoke-super {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$Adapter;->onViewAttachedToWindow(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    .line 136
    invoke-virtual {p1}, Lcom/lxj/easyadapter/ViewHolder;->getLayoutPosition()I

    move-result v0

    .line 137
    invoke-direct {p0, v0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->isHeaderViewPos(I)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-direct {p0, v0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->isFooterViewPos(I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 138
    :cond_0
    invoke-static {p1}, Lcom/lxj/easyadapter/WrapperUtils;->setFullSpan(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;)V

    :cond_1
    return-void
.end method

.method public onViewHolderCreated(Lcom/lxj/easyadapter/ViewHolder;Landroid/view/View;)V
    .locals 0

    return-void
.end method

.method protected setListener(Landroid/view/ViewGroup;Lcom/lxj/easyadapter/ViewHolder;I)V
    .locals 0

    .line 80
    invoke-virtual {p0, p3}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->isEnabled(I)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 81
    :cond_0
    invoke-virtual {p2}, Lcom/lxj/easyadapter/ViewHolder;->getConvertView()Landroid/view/View;

    move-result-object p1

    new-instance p3, Lcom/lxj/easyadapter/MultiItemTypeAdapter$1;

    invoke-direct {p3, p0, p2}, Lcom/lxj/easyadapter/MultiItemTypeAdapter$1;-><init>(Lcom/lxj/easyadapter/MultiItemTypeAdapter;Lcom/lxj/easyadapter/ViewHolder;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    invoke-virtual {p2}, Lcom/lxj/easyadapter/ViewHolder;->getConvertView()Landroid/view/View;

    move-result-object p1

    new-instance p3, Lcom/lxj/easyadapter/MultiItemTypeAdapter$2;

    invoke-direct {p3, p0, p2}, Lcom/lxj/easyadapter/MultiItemTypeAdapter$2;-><init>(Lcom/lxj/easyadapter/MultiItemTypeAdapter;Lcom/lxj/easyadapter/ViewHolder;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public setOnItemClickListener(Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;)V
    .locals 0

    .line 199
    iput-object p1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mOnItemClickListener:Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;

    return-void
.end method

.method protected useItemViewDelegateManager()Z
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mItemViewDelegateManager:Lcom/lxj/easyadapter/ItemViewDelegateManager;

    invoke-virtual {v0}, Lcom/lxj/easyadapter/ItemViewDelegateManager;->getItemViewDelegateCount()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

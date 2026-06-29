.class Lcom/lxj/easyadapter/MultiItemTypeAdapter$2;
.super Ljava/lang/Object;
.source "MultiItemTypeAdapter.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/lxj/easyadapter/MultiItemTypeAdapter;->setListener(Landroid/view/ViewGroup;Lcom/lxj/easyadapter/ViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

.field final synthetic val$viewHolder:Lcom/lxj/easyadapter/ViewHolder;


# direct methods
.method constructor <init>(Lcom/lxj/easyadapter/MultiItemTypeAdapter;Lcom/lxj/easyadapter/ViewHolder;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$2;->this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    iput-object p2, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$2;->val$viewHolder:Lcom/lxj/easyadapter/ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 3

    .line 94
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$2;->this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    iget-object v0, v0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mOnItemClickListener:Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;

    if-eqz v0, :cond_0

    .line 95
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$2;->val$viewHolder:Lcom/lxj/easyadapter/ViewHolder;

    invoke-virtual {v0}, Lcom/lxj/easyadapter/ViewHolder;->getAdapterPosition()I

    move-result v0

    iget-object v1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$2;->this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    invoke-virtual {v1}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getHeadersCount()I

    move-result v1

    sub-int/2addr v0, v1

    .line 96
    iget-object v1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$2;->this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    iget-object v1, v1, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mOnItemClickListener:Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;

    iget-object v2, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$2;->val$viewHolder:Lcom/lxj/easyadapter/ViewHolder;

    invoke-interface {v1, p1, v2, v0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;->onItemLongClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

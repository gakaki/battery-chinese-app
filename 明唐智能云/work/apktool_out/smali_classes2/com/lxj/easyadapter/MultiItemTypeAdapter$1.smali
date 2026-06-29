.class Lcom/lxj/easyadapter/MultiItemTypeAdapter$1;
.super Ljava/lang/Object;
.source "MultiItemTypeAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 81
    iput-object p1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$1;->this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    iput-object p2, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$1;->val$viewHolder:Lcom/lxj/easyadapter/ViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 84
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$1;->this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    iget-object v0, v0, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mOnItemClickListener:Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;

    if-eqz v0, :cond_0

    .line 85
    iget-object v0, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$1;->val$viewHolder:Lcom/lxj/easyadapter/ViewHolder;

    invoke-virtual {v0}, Lcom/lxj/easyadapter/ViewHolder;->getAdapterPosition()I

    move-result v0

    iget-object v1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$1;->this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    invoke-virtual {v1}, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->getHeadersCount()I

    move-result v1

    sub-int/2addr v0, v1

    .line 86
    iget-object v1, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$1;->this$0:Lcom/lxj/easyadapter/MultiItemTypeAdapter;

    iget-object v1, v1, Lcom/lxj/easyadapter/MultiItemTypeAdapter;->mOnItemClickListener:Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;

    iget-object v2, p0, Lcom/lxj/easyadapter/MultiItemTypeAdapter$1;->val$viewHolder:Lcom/lxj/easyadapter/ViewHolder;

    invoke-interface {v1, p1, v2, v0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;->onItemClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V

    :cond_0
    return-void
.end method

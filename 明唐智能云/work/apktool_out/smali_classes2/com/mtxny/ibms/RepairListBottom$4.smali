.class Lcom/mtxny/ibms/RepairListBottom$4;
.super Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;
.source "RepairListBottom.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/RepairListBottom;->initTitleView()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/RepairListBottom;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/RepairListBottom;)V
    .locals 0

    .line 126
    iput-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$4;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-direct {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 129
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$4;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-static {p1, p3}, Lcom/mtxny/ibms/RepairListBottom;->access$002(Lcom/mtxny/ibms/RepairListBottom;I)I

    .line 130
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$4;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-static {p1}, Lcom/mtxny/ibms/RepairListBottom;->access$100(Lcom/mtxny/ibms/RepairListBottom;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 131
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$4;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-static {p1}, Lcom/mtxny/ibms/RepairListBottom;->access$200(Lcom/mtxny/ibms/RepairListBottom;)Lcom/lxj/easyadapter/CommonAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lxj/easyadapter/CommonAdapter;->notifyDataSetChanged()V

    .line 132
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$4;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    iget-object p1, p1, Lcom/mtxny/ibms/RepairListBottom;->titleRV:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p2, p0, Lcom/mtxny/ibms/RepairListBottom$4;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-static {p2}, Lcom/mtxny/ibms/RepairListBottom;->access$000(Lcom/mtxny/ibms/RepairListBottom;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    return-void
.end method

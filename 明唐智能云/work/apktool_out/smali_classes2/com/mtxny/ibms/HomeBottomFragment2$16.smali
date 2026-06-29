.class Lcom/mtxny/ibms/HomeBottomFragment2$16;
.super Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;
.source "HomeBottomFragment2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->initTitleAdapter()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment2;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 0

    .line 712
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Lcom/lxj/easyadapter/MultiItemTypeAdapter$SimpleOnItemClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/view/View;Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 715
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1, p3}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$802(Lcom/mtxny/ibms/HomeBottomFragment2;I)I

    .line 716
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1100(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 717
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/lxj/easyadapter/CommonAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lxj/easyadapter/CommonAdapter;->notifyDataSetChanged()V

    .line 718
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->titleRV:Landroidx/recyclerview/widget/RecyclerView;

    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$800(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    return-void
.end method

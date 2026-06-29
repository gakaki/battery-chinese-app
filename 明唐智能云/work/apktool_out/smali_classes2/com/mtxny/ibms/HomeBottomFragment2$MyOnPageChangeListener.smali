.class public Lcom/mtxny/ibms/HomeBottomFragment2$MyOnPageChangeListener;
.super Ljava/lang/Object;
.source "HomeBottomFragment2.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MyOnPageChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment2;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 0

    .line 768
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 2

    .line 772
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$802(Lcom/mtxny/ibms/HomeBottomFragment2;I)I

    .line 773
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1200(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/lxj/easyadapter/CommonAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/lxj/easyadapter/CommonAdapter;->notifyDataSetChanged()V

    .line 774
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->titleRV:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$800(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    .line 775
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1300(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/ListBottomFragment;

    .line 776
    invoke-virtual {p1}, Lcom/mtxny/ibms/ListBottomFragment;->postGetAppList()V

    .line 777
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getListCount()V

    return-void
.end method

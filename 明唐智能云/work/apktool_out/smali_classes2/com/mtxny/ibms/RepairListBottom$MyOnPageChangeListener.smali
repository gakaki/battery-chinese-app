.class public Lcom/mtxny/ibms/RepairListBottom$MyOnPageChangeListener;
.super Ljava/lang/Object;
.source "RepairListBottom.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/RepairListBottom;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MyOnPageChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/RepairListBottom;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/RepairListBottom;)V
    .locals 0

    .line 174
    iput-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/RepairListBottom;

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
    .locals 1

    .line 178
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-static {v0, p1}, Lcom/mtxny/ibms/RepairListBottom;->access$002(Lcom/mtxny/ibms/RepairListBottom;I)I

    .line 179
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-static {p1}, Lcom/mtxny/ibms/RepairListBottom;->access$200(Lcom/mtxny/ibms/RepairListBottom;)Lcom/lxj/easyadapter/CommonAdapter;

    move-result-object p1

    invoke-virtual {p1}, Lcom/lxj/easyadapter/CommonAdapter;->notifyDataSetChanged()V

    .line 180
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    iget-object p1, p1, Lcom/mtxny/ibms/RepairListBottom;->titleRV:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom$MyOnPageChangeListener;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/RepairListBottom;->access$000(Lcom/mtxny/ibms/RepairListBottom;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->smoothScrollToPosition(I)V

    return-void
.end method

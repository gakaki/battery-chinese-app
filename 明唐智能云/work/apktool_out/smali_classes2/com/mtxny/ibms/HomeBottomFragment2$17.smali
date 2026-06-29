.class Lcom/mtxny/ibms/HomeBottomFragment2$17;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "HomeBottomFragment2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->refreshLeftMenu()V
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

    .line 805
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onResponse$0$HomeBottomFragment2$17(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/Object;)V
    .locals 3

    .line 843
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getNodeView()Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 846
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isLeaf()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 849
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 851
    :goto_0
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1700(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 852
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1700(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v2, 0x7f0600c1

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 854
    :cond_1
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1702(Lcom/mtxny/ibms/HomeBottomFragment2;Landroid/view/View;)Landroid/view/View;

    .line 856
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p2, p2, Lcom/mtxny/ibms/HomeBottomFragment2;->currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p2, p2, Lcom/mtxny/ibms/HomeBottomFragment2;->currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_1

    .line 859
    :cond_2
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iput-object p1, p2, Lcom/mtxny/ibms/HomeBottomFragment2;->currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 860
    invoke-static {}, Lcom/mtxny/ibms/ListBottomFragment;->resetListIndex()V

    .line 863
    :goto_1
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f080174

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 864
    invoke-virtual {v0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 866
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;

    .line 867
    iget-object p1, p1, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    .line 868
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1800(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    if-eqz p1, :cond_3

    .line 870
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p2, p2, Lcom/mtxny/ibms/HomeBottomFragment2;->tvLeftTitle:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 871
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1400(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    .line 873
    :cond_3
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1600(Lcom/mtxny/ibms/HomeBottomFragment2;Ljava/lang/String;Ljava/lang/String;)V

    .line 874
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->setTreeNodeHighlight(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 808
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 809
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 805
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2$17;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 4

    const-string v0, ""

    .line 815
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 817
    :try_start_0
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const-class v2, Lcom/mtxny/ibms/bean/LeftMenuBean;

    invoke-static {p1, v2}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/LeftMenuBean;

    invoke-static {v1, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$402(Lcom/mtxny/ibms/HomeBottomFragment2;Lcom/mtxny/ibms/bean/LeftMenuBean;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    .line 818
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 819
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 820
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getResult()Ljava/lang/String;

    move-result-object p1

    const-string v1, "1"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 823
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tvLeftTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 824
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1400(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    .line 826
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->btnNormal:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    .line 827
    invoke-static {v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getNum()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 826
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 829
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->loginType:Ljava/lang/String;

    .line 830
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->loginId:Ljava/lang/String;

    .line 831
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->loginName:Ljava/lang/String;

    .line 834
    invoke-static {}, Lcom/mtxny/ibms/treeview/model/TreeNode;->root()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object p1

    .line 835
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v3}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1500(Lcom/mtxny/ibms/HomeBottomFragment2;Ljava/util/List;Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;)Ljava/util/List;

    move-result-object v1

    .line 836
    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->addChildren(Ljava/util/Collection;)Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 837
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    new-instance v2, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v3}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v2, v3, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;-><init>(Landroid/content/Context;Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    iput-object v2, v1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    .line 841
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    const v1, 0x7f10018d

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->setDefaultContainerStyle(I)V

    .line 842
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    new-instance v1, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$17$ySCqFFgj7cWQl5DCbPhBBaykSnw;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$17$ySCqFFgj7cWQl5DCbPhBBaykSnw;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2$17;)V

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->setDefaultNodeClickListener(Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;)V

    .line 877
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    const-class v1, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->setDefaultViewHolder(Ljava/lang/Class;)V

    .line 878
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->rootTreeView:Landroid/view/ViewGroup;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v1, v1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-virtual {v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 879
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->setUseAutoToggle(Z)V

    .line 881
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandLevel(I)V

    .line 883
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1, v0, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1600(Lcom/mtxny/ibms/HomeBottomFragment2;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 886
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$17;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 889
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.class Lcom/mtxny/ibms/HomeBottomFragment2$18;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "HomeBottomFragment2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->getLeftMenu()V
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

    .line 917
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public synthetic lambda$onResponse$0$HomeBottomFragment2$18(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/Object;)V
    .locals 3

    .line 957
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getNodeView()Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 960
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isLeaf()Z

    move-result v0

    if-eqz v0, :cond_0

    move-object v0, p2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 963
    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 965
    :goto_0
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1700(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 966
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1700(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v2, 0x7f0600c1

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 968
    :cond_1
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1702(Lcom/mtxny/ibms/HomeBottomFragment2;Landroid/view/View;)Landroid/view/View;

    .line 970
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p2, p2, Lcom/mtxny/ibms/HomeBottomFragment2;->currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p2, p2, Lcom/mtxny/ibms/HomeBottomFragment2;->currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_1

    .line 973
    :cond_2
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iput-object p1, p2, Lcom/mtxny/ibms/HomeBottomFragment2;->currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 974
    invoke-static {}, Lcom/mtxny/ibms/ListBottomFragment;->resetListIndex()V

    .line 977
    :goto_1
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v1, 0x7f080174

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 978
    invoke-virtual {v0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 980
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;

    .line 981
    iget-object p1, p1, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    .line 982
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1800(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroidx/drawerlayout/widget/DrawerLayout;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    if-eqz p1, :cond_3

    .line 984
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p2, p2, Lcom/mtxny/ibms/HomeBottomFragment2;->tvLeftTitle:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 985
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1400(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    .line 987
    :cond_3
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-static {p2, v0, v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1600(Lcom/mtxny/ibms/HomeBottomFragment2;Ljava/lang/String;Ljava/lang/String;)V

    .line 988
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->setTreeNodeHighlight(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 920
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 921
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    .line 922
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1902(Lcom/mtxny/ibms/HomeBottomFragment2;Z)Z

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 917
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2$18;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 4

    .line 929
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 930
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1902(Lcom/mtxny/ibms/HomeBottomFragment2;Z)Z

    .line 932
    :try_start_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const-class v2, Lcom/mtxny/ibms/bean/LeftMenuBean;

    invoke-static {p1, v2}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/LeftMenuBean;

    invoke-static {v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$402(Lcom/mtxny/ibms/HomeBottomFragment2;Lcom/mtxny/ibms/bean/LeftMenuBean;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    .line 933
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object p1

    if-nez p1, :cond_0

    return-void

    .line 934
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object p1

    if-nez p1, :cond_1

    return-void

    .line 935
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getResult()Ljava/lang/String;

    move-result-object p1

    const-string v0, "1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 937
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tvLeftTitle:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 938
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1400(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    .line 940
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->btnNormal:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    .line 941
    invoke-static {v2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getNum()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 940
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 943
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->loginType:Ljava/lang/String;

    .line 944
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->loginId:Ljava/lang/String;

    .line 945
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->loginName:Ljava/lang/String;

    .line 948
    invoke-static {}, Lcom/mtxny/ibms/treeview/model/TreeNode;->root()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object p1

    .line 949
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v3}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v3

    invoke-static {v0, v2, v3}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1500(Lcom/mtxny/ibms/HomeBottomFragment2;Ljava/util/List;Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;)Ljava/util/List;

    move-result-object v0

    .line 950
    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->addChildren(Ljava/util/Collection;)Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 951
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    new-instance v2, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v3}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v2, v3, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;-><init>(Landroid/content/Context;Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    iput-object v2, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    .line 955
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    const v0, 0x7f10018d

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->setDefaultContainerStyle(I)V

    .line 956
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    new-instance v0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$18$Eeq3t5-TjPFc2Us-5KA9CBkU1Ik;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$18$Eeq3t5-TjPFc2Us-5KA9CBkU1Ik;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2$18;)V

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->setDefaultNodeClickListener(Lcom/mtxny/ibms/treeview/model/TreeNode$TreeNodeClickListener;)V

    .line 991
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    const-class v0, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->setDefaultViewHolder(Ljava/lang/Class;)V

    .line 992
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->rootTreeView:Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->getView()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 993
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->setUseAutoToggle(Z)V

    .line 995
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-virtual {p1, v1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandLevel(I)V

    goto :goto_0

    .line 997
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$18;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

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

    .line 1000
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

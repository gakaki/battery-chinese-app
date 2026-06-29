.class public Lcom/mtxny/ibms/HomeBottomFragment2;
.super Lcom/mtxny/ibms/base/BaseFragment;
.source "HomeBottomFragment2.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/HomeBottomFragment2$MyOnPageChangeListener;
    }
.end annotation


# static fields
.field public static navSearchText:Ljava/lang/String; = ""

.field public static searchText:Ljava/lang/String; = ""

.field public static selectNumber:Ljava/lang/String; = null

.field public static user_id:Ljava/lang/String; = ""

.field public static user_type:Ljava/lang/String; = ""


# instance fields
.field btnExpand:Landroid/widget/TextView;

.field btnNormal:Landroid/widget/TextView;

.field btn_fab:Landroid/widget/Button;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0900b8
    .end annotation
.end field

.field private checkNodeFlag:Z

.field private currIndex:I

.field public currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

.field etSearch:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090107
    .end annotation
.end field

.field et_nav_search:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09010b
    .end annotation
.end field

.field public expandToastFlag:Z

.field private fragmentArrayList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation
.end field

.field private fragmentManager:Landroidx/fragment/app/FragmentManager;

.field public highLight_id:Ljava/lang/String;

.field public highLight_type:Ljava/lang/String;

.field private isGettingLeftMenu:Z

.field ivListMore:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09016d
    .end annotation
.end field

.field iv_nav_del:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09017e
    .end annotation
.end field

.field iv_nav_refresh:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09017f
    .end annotation
.end field

.field iv_nav_search:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090180
    .end annotation
.end field

.field public loginId:Ljava/lang/String;

.field public loginName:Ljava/lang/String;

.field public loginType:Ljava/lang/String;

.field private mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field private mLeftMenuBean:Lcom/mtxny/ibms/bean/LeftMenuBean;

.field private mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

.field private mPopupWindow:Landroid/widget/PopupWindow;

.field private mTitleList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;",
            ">;"
        }
    .end annotation
.end field

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field mainRoot:Lcom/mtxny/ibms/widget/DispatchLinearLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901c5
    .end annotation
.end field

.field private navSearchList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            ">;"
        }
    .end annotation
.end field

.field private navSearchListIndex:I

.field nav_view:Lcom/google/android/material/navigation/NavigationView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901db
    .end annotation
.end field

.field private popupListView:Landroid/widget/ListView;

.field private popupStringList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private preView:Landroid/view/View;

.field rootTreeView:Landroid/view/ViewGroup;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09023a
    .end annotation
.end field

.field public scrollFlag:Z

.field public tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

.field text_16_2:Landroid/widget/RelativeLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0902c5
    .end annotation
.end field

.field private titleAdapter:Lcom/lxj/easyadapter/CommonAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/lxj/easyadapter/CommonAdapter<",
            "Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;",
            ">;"
        }
    .end annotation
.end field

.field titleRV:Landroidx/recyclerview/widget/RecyclerView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090309
    .end annotation
.end field

.field tvLeftTitle:Landroid/widget/TextView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0902c4
    .end annotation
.end field

.field private view:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 97
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseFragment;-><init>()V

    const/4 v0, 0x1

    .line 144
    iput-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->checkNodeFlag:Z

    const-string v0, ""

    .line 145
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->highLight_type:Ljava/lang/String;

    .line 146
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->highLight_id:Ljava/lang/String;

    const/4 v1, 0x0

    .line 149
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    const/4 v1, 0x0

    .line 155
    iput v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currIndex:I

    .line 162
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mTitleList:Ljava/util/List;

    .line 170
    iput-boolean v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->scrollFlag:Z

    .line 172
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    .line 173
    iput v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchListIndex:I

    .line 175
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->loginType:Ljava/lang/String;

    .line 176
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->loginId:Ljava/lang/String;

    .line 177
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->loginName:Ljava/lang/String;

    .line 183
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupStringList:Ljava/util/ArrayList;

    .line 895
    iput-boolean v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->isGettingLeftMenu:Z

    .line 1346
    iput-boolean v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->expandToastFlag:Z

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/HomeBottomFragment2;)I
    .locals 0

    .line 97
    iget p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchListIndex:I

    return p0
.end method

.method static synthetic access$002(Lcom/mtxny/ibms/HomeBottomFragment2;I)I
    .locals 0

    .line 97
    iput p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchListIndex:I

    return p1
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/HomeBottomFragment2;I)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->clearPreHighlightSearchWord(I)V

    return-void
.end method

.method static synthetic access$1000(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/widget/PopupWindow;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mPopupWindow:Landroid/widget/PopupWindow;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroidx/viewpager/widget/ViewPager;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/lxj/easyadapter/CommonAdapter;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->titleAdapter:Lcom/lxj/easyadapter/CommonAdapter;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->fragmentArrayList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 0

    .line 97
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->refreshPopupWindow()V

    return-void
.end method

.method static synthetic access$1500(Lcom/mtxny/ibms/HomeBottomFragment2;Ljava/util/List;Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;)Ljava/util/List;
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getChildNode(Ljava/util/List;Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1600(Lcom/mtxny/ibms/HomeBottomFragment2;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getUserTypeAndId(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$1700(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/view/View;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->preView:Landroid/view/View;

    return-object p0
.end method

.method static synthetic access$1702(Lcom/mtxny/ibms/HomeBottomFragment2;Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->preView:Landroid/view/View;

    return-object p1
.end method

.method static synthetic access$1800(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroidx/drawerlayout/widget/DrawerLayout;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    return-object p0
.end method

.method static synthetic access$1902(Lcom/mtxny/ibms/HomeBottomFragment2;Z)Z
    .locals 0

    .line 97
    iput-boolean p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->isGettingLeftMenu:Z

    return p1
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/HomeBottomFragment2;I)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->clearCurrHighlightSearchWord(I)V

    return-void
.end method

.method static synthetic access$2000(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/List;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mTitleList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2100(Lcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 0

    .line 97
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->initTitleView()V

    return-void
.end method

.method static synthetic access$2200(Lcom/mtxny/ibms/HomeBottomFragment2;Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->highlightSearchWord(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/adapter/PopupWindowAdapter;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    return-object p0
.end method

.method static synthetic access$2400(Lcom/mtxny/ibms/HomeBottomFragment2;Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 0

    .line 97
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->scrollNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    return-void
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/List;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mLeftMenuBean:Lcom/mtxny/ibms/bean/LeftMenuBean;

    return-object p0
.end method

.method static synthetic access$402(Lcom/mtxny/ibms/HomeBottomFragment2;Lcom/mtxny/ibms/bean/LeftMenuBean;)Lcom/mtxny/ibms/bean/LeftMenuBean;
    .locals 0

    .line 97
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mLeftMenuBean:Lcom/mtxny/ibms/bean/LeftMenuBean;

    return-object p1
.end method

.method static synthetic access$500(Lcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 0

    .line 97
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->refreshLeftMenu()V

    return-void
.end method

.method static synthetic access$600(Lcom/mtxny/ibms/HomeBottomFragment2;II)V
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->initPopupWindow(II)V

    return-void
.end method

.method static synthetic access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupStringList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$800(Lcom/mtxny/ibms/HomeBottomFragment2;)I
    .locals 0

    .line 97
    iget p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currIndex:I

    return p0
.end method

.method static synthetic access$802(Lcom/mtxny/ibms/HomeBottomFragment2;I)I
    .locals 0

    .line 97
    iput p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currIndex:I

    return p1
.end method

.method static synthetic access$900(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/view/View;
    .locals 0

    .line 97
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    return-object p0
.end method

.method private clearCurrHighlightSearchWord(I)V
    .locals 1

    if-ltz p1, :cond_0

    .line 1473
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 1474
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 1475
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getViewHolder()Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;

    .line 1476
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->getTextView()Landroid/widget/TextView;

    move-result-object p1

    .line 1477
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1478
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private clearPreHighlightSearchWord(I)V
    .locals 2

    const/4 v0, 0x1

    if-lez p1, :cond_0

    .line 1456
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    sub-int/2addr p1, v0

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 1457
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getViewHolder()Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;

    .line 1458
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->getTextView()Landroid/widget/TextView;

    move-result-object p1

    .line 1459
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1460
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    .line 1461
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, v0, :cond_1

    .line 1462
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 1463
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getViewHolder()Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;

    if-eqz p1, :cond_1

    .line 1465
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->getTextView()Landroid/widget/TextView;

    move-result-object p1

    .line 1466
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1467
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private getChildNode(Ljava/util/List;Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            ">;",
            "Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;",
            ")",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            ">;"
        }
    .end annotation

    .line 1022
    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getArray()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getArray()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 1026
    :cond_0
    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getArray()Ljava/util/List;

    move-result-object p2

    .line 1027
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    .line 1028
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getNum()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1030
    new-instance v2, Lcom/mtxny/ibms/treeview/model/TreeNode;

    new-instance v3, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v1, v0}, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;-><init>(ILjava/lang/String;Ljava/lang/Object;)V

    invoke-direct {v2, v3}, Lcom/mtxny/ibms/treeview/model/TreeNode;-><init>(Ljava/lang/Object;)V

    .line 1031
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1033
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1034
    invoke-direct {p0, v1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getChildNode(Ljava/util/List;Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->addChildren(Ljava/util/Collection;)Lcom/mtxny/ibms/treeview/model/TreeNode;

    goto :goto_0

    :cond_1
    :goto_1
    return-object p1
.end method

.method private getLeftMenu()V
    .locals 6

    .line 901
    iget-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->isGettingLeftMenu:Z

    const/4 v1, 0x0

    const/4 v2, 0x0

    const v3, 0x7f0f0249

    if-eqz v0, :cond_0

    .line 902
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0, v3, v2, v1}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    return-void

    .line 907
    :cond_0
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v0

    .line 908
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "token"

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 910
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    check-cast v4, Lcom/mtxny/ibms/HomeBottom;

    .line 911
    invoke-virtual {v4}, Lcom/mtxny/ibms/HomeBottom;->isUpdateDialogShowing()Z

    move-result v4

    if-nez v4, :cond_1

    .line 912
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    invoke-static {v4, v3, v2, v1}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    :cond_1
    const/4 v1, 0x1

    .line 915
    iput-boolean v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->isGettingLeftMenu:Z

    .line 917
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment2$18;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$18;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/applist/getLeftMenu"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private getUserTypeAndId(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const-string v0, ""

    .line 347
    :try_start_0
    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->user_type:Ljava/lang/String;

    .line 348
    sput-object p2, Lcom/mtxny/ibms/HomeBottomFragment2;->user_id:Ljava/lang/String;

    const/4 p2, -0x1

    .line 351
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "store"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :sswitch_1
    const-string v1, "operator"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :sswitch_2
    const-string v1, "maufacturer"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p2, 0x2

    goto :goto_0

    :sswitch_3
    const-string v1, "manufacturer"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p2, 0x3

    :cond_0
    :goto_0
    if-eqz p2, :cond_3

    if-eq p2, v4, :cond_2

    if-eq p2, v3, :cond_1

    if-eq p2, v2, :cond_1

    .line 363
    sput-object v0, Lcom/mtxny/ibms/HomeBottomFragment2;->user_type:Ljava/lang/String;

    .line 364
    sput-object v0, Lcom/mtxny/ibms/HomeBottomFragment2;->user_id:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const-string p1, "3"

    .line 360
    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->user_type:Ljava/lang/String;

    goto :goto_1

    :cond_2
    const-string p1, "2"

    .line 356
    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->user_type:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const-string p1, "1"

    .line 353
    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->user_type:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 369
    sput-object v0, Lcom/mtxny/ibms/HomeBottomFragment2;->user_type:Ljava/lang/String;

    .line 370
    sput-object v0, Lcom/mtxny/ibms/HomeBottomFragment2;->user_id:Ljava/lang/String;

    .line 371
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 373
    :goto_1
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getListAndTitle()V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7561dc2f -> :sswitch_3
        -0x2907a329 -> :sswitch_2
        -0x1dd5d75c -> :sswitch_1
        0x68af8e1 -> :sswitch_0
    .end sparse-switch
.end method

.method private highlightSearchWord(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V
    .locals 4

    .line 1440
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getViewHolder()Lcom/mtxny/ibms/treeview/model/TreeNode$BaseNodeViewHolder;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;

    .line 1441
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/holder/ArrowExpandSelectableHeaderHolder;->getTextView()Landroid/widget/TextView;

    move-result-object p1

    .line 1442
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1443
    invoke-virtual {v0, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 1444
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    add-int/2addr p2, v1

    .line 1446
    new-instance v2, Landroid/text/SpannableString;

    invoke-direct {v2, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 1448
    new-instance v0, Landroid/text/style/ForegroundColorSpan;

    const v3, -0xffff01

    invoke-direct {v0, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v3, 0x22

    .line 1450
    invoke-virtual {v2, v0, v1, p2, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 1451
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private initPopupWindow(II)V
    .locals 3

    .line 1498
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c007e

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 1499
    new-instance v0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupStringList:Ljava/util/ArrayList;

    invoke-direct {v0, v1, v2}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    .line 1500
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment2$24;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$24;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->setDismissListener(Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;)V

    .line 1506
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment2$25;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$25;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->setDelitemListener(Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;)V

    const v0, 0x7f0901c4

    .line 1516
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupListView:Landroid/widget/ListView;

    .line 1517
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1518
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupListView:Landroid/widget/ListView;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment2$26;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$26;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 1539
    new-instance v0, Landroid/widget/PopupWindow;

    const/4 v1, 0x1

    const/4 v2, -0x2

    invoke-direct {v0, p2, p1, v2, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mPopupWindow:Landroid/widget/PopupWindow;

    .line 1541
    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 1542
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, p2}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 1543
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, v1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    return-void
.end method

.method private initPopupWindowData()V
    .locals 3

    const-string v0, ""

    const-string v1, "str_search_list"

    .line 1487
    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, " "

    .line 1488
    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 1489
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, ","

    .line 1490
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1491
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupStringList:Ljava/util/ArrayList;

    goto :goto_0

    .line 1493
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupStringList:Ljava/util/ArrayList;

    :goto_0
    return-void
.end method

.method private initTitleAdapter()V
    .locals 3

    .line 696
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mTitleList:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 699
    :cond_0
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment2$15;

    const v2, 0x7f0c0020

    invoke-direct {v1, p0, v2, v0}, Lcom/mtxny/ibms/HomeBottomFragment2$15;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;ILjava/util/List;)V

    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->titleAdapter:Lcom/lxj/easyadapter/CommonAdapter;

    .line 712
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment2$16;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$16;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {v1, v0}, Lcom/lxj/easyadapter/CommonAdapter;->setOnItemClickListener(Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;)V

    .line 722
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 723
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 724
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->titleRV:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 726
    iput v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currIndex:I

    .line 727
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->titleRV:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 728
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->titleRV:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->titleAdapter:Lcom/lxj/easyadapter/CommonAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method private initTitleView()V
    .locals 4

    .line 679
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->fragmentArrayList:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    return-void

    .line 683
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->fragmentArrayList:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 684
    :goto_0
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mTitleList:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 685
    new-instance v1, Lcom/mtxny/ibms/ListBottomFragment;

    invoke-direct {v1}, Lcom/mtxny/ibms/ListBottomFragment;-><init>()V

    .line 686
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    const-string v3, "statu"

    .line 687
    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 688
    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/ListBottomFragment;->setArguments(Landroid/os/Bundle;)V

    .line 689
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->fragmentArrayList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 691
    :cond_1
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->initViewPager()V

    return-void
.end method

.method private initViewPager()V
    .locals 2

    .line 756
    new-instance v0, Lcom/mtxny/ibms/adapter/ViewPagerAdapter;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    invoke-direct {v0, v1}, Lcom/mtxny/ibms/adapter/ViewPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 757
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->fragmentArrayList:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/adapter/ViewPagerAdapter;->setFragmentList(Ljava/util/List;)V

    .line 758
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    return-void
.end method

.method private refreshLeftMenu()V
    .locals 5

    .line 791
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v0

    .line 792
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 794
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x0

    const v3, 0x7f0f0249

    const/4 v4, 0x0

    invoke-static {v1, v3, v4, v2}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 796
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->preView:Landroid/view/View;

    if-eqz v1, :cond_0

    .line 797
    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0600c1

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 799
    :cond_0
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->rootTreeView:Landroid/view/ViewGroup;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->removeAllViews()V

    .line 800
    iput-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    .line 801
    iput-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->preView:Landroid/view/View;

    const-string v1, ""

    .line 802
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->highLight_type:Ljava/lang/String;

    .line 803
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->highLight_id:Ljava/lang/String;

    .line 805
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment2$17;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$17;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/applist/getLeftMenu"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private refreshPopupWindow()V
    .locals 2

    .line 1548
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->tvLeftTitle:Landroid/widget/TextView;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment2$27;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$27;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public static resetIndex()V
    .locals 2

    const-string v0, ""

    .line 193
    sput-object v0, Lcom/mtxny/ibms/HomeBottomFragment2;->user_type:Ljava/lang/String;

    .line 194
    sput-object v0, Lcom/mtxny/ibms/HomeBottomFragment2;->user_id:Ljava/lang/String;

    .line 195
    sput-object v0, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    const/4 v1, 0x0

    .line 196
    sput-object v1, Lcom/mtxny/ibms/HomeBottomFragment2;->selectNumber:Ljava/lang/String;

    .line 197
    sput-object v0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchText:Ljava/lang/String;

    .line 198
    invoke-static {}, Lcom/mtxny/ibms/ListBottomFragment;->resetIndex()V

    return-void
.end method

.method private scrollNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 7

    .line 1401
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->rootTreeView:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    .line 1403
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 1404
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 1405
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->getLocalVisibleRect(Landroid/graphics/Rect;)Z

    .line 1406
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 1407
    iget v1, v2, Landroid/graphics/Rect;->top:I

    if-eqz p1, :cond_2

    .line 1409
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isExpanded()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x2

    new-array v3, v3, [I

    .line 1411
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getNodeView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 p1, 0x1

    .line 1413
    aget v4, v3, p1

    add-int/lit8 v4, v4, -0x3c

    iget v5, v2, Landroid/graphics/Rect;->bottom:I

    iget v6, v2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v5, v6

    if-ge v4, v5, :cond_0

    aget v4, v3, p1

    if-lez v4, :cond_0

    goto :goto_0

    .line 1416
    :cond_0
    aget v4, v3, p1

    if-gez v4, :cond_1

    .line 1417
    aget p1, v3, p1

    iget v1, v2, Landroid/graphics/Rect;->bottom:I

    iget v2, v2, Landroid/graphics/Rect;->top:I

    sub-int/2addr v1, v2

    sub-int/2addr p1, v1

    add-int/lit16 p1, p1, 0xc8

    .line 1419
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment2$22;

    invoke-direct {v1, p0, v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2$22;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;Landroid/widget/ScrollView;I)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 1426
    :cond_1
    aget p1, v3, p1

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getMeasuredHeight()I

    move-result v2

    sub-int/2addr p1, v2

    add-int/lit16 p1, p1, 0xc8

    add-int/2addr p1, v1

    .line 1428
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment2$23;

    invoke-direct {v1, p0, v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2$23;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;Landroid/widget/ScrollView;I)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private scrollNodeViewExt(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V
    .locals 8

    .line 1359
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->rootTreeView:Landroid/view/ViewGroup;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    .line 1361
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 1362
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 1363
    iget v2, v1, Landroid/graphics/Rect;->top:I

    if-eqz p1, :cond_2

    .line 1367
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getParent()Lcom/mtxny/ibms/treeview/model/TreeNode;

    move-result-object v3

    invoke-virtual {v3}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isExpanded()Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x2

    new-array v3, v3, [I

    .line 1369
    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getNodeView()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v4, 0x1

    .line 1371
    aget v5, v3, v4

    add-int/lit8 v5, v5, -0x3c

    iget v6, v1, Landroid/graphics/Rect;->bottom:I

    iget v7, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v6, v7

    if-ge v5, v6, :cond_0

    aget v5, v3, v4

    if-lez v5, :cond_0

    .line 1372
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->highlightSearchWord(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V

    .line 1373
    iget p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchListIndex:I

    invoke-direct {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->clearPreHighlightSearchWord(I)V

    goto :goto_0

    .line 1374
    :cond_0
    aget v5, v3, v4

    if-gez v5, :cond_1

    .line 1375
    aget v2, v3, v4

    iget v3, v1, Landroid/graphics/Rect;->bottom:I

    iget v1, v1, Landroid/graphics/Rect;->top:I

    sub-int/2addr v3, v1

    sub-int/2addr v2, v3

    add-int/lit16 v4, v2, 0xc8

    .line 1377
    new-instance v7, Lcom/mtxny/ibms/HomeBottomFragment2$20;

    move-object v1, v7

    move-object v2, p0

    move-object v3, v0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/mtxny/ibms/HomeBottomFragment2$20;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;Landroid/widget/ScrollView;ILcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 1386
    :cond_1
    aget v1, v3, v4

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getMeasuredHeight()I

    move-result v3

    sub-int/2addr v1, v3

    add-int/lit16 v1, v1, 0xc8

    add-int v4, v1, v2

    .line 1388
    new-instance v7, Lcom/mtxny/ibms/HomeBottomFragment2$21;

    move-object v1, v7

    move-object v2, p0

    move-object v3, v0

    move-object v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/mtxny/ibms/HomeBottomFragment2$21;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;Landroid/widget/ScrollView;ILcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private toRefreshFrg()V
    .locals 2

    .line 1267
    new-instance v0, Lcom/mtxny/ibms/bean/ListBottomEvent;

    invoke-direct {v0}, Lcom/mtxny/ibms/bean/ListBottomEvent;-><init>()V

    .line 1268
    sget-object v1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/ListBottomEvent;->setKeyword(Ljava/lang/String;)V

    .line 1269
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/ListBottomEvent;->setCurPosition(I)V

    .line 1270
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v1

    invoke-virtual {v1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public changeLeftMenu(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1066
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    iget-object v0, v0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object v0

    .line 1070
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->loginType:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->loginId:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1071
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->tvLeftTitle:Landroid/widget/TextView;

    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->loginName:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1072
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->refreshPopupWindow()V

    .line 1073
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->loginType:Ljava/lang/String;

    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->loginId:Ljava/lang/String;

    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->getUserTypeAndId(Ljava/lang/String;Ljava/lang/String;)V

    .line 1074
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->preView:Landroid/view/View;

    if-eqz p1, :cond_0

    .line 1075
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f0600c1

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getColor(I)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_0
    return-void

    :cond_1
    const/4 v1, 0x1

    .line 1080
    iput-boolean v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->checkNodeFlag:Z

    .line 1081
    invoke-virtual {p0, p1, p2, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->checkNodeList(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public checkNodeList(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            ">;)V"
        }
    .end annotation

    .line 1087
    invoke-interface {p3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :goto_0
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 1088
    iget-boolean v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->checkNodeFlag:Z

    if-nez v1, :cond_0

    return-void

    .line 1090
    :cond_0
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;

    .line 1091
    iget-object v1, v1, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    .line 1093
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "----111--"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-------"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "---"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "listtest"

    invoke-static {v3, v2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1094
    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 p3, 0x0

    .line 1095
    iput-boolean p3, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->checkNodeFlag:Z

    .line 1096
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->preView:Landroid/view/View;

    if-eqz v2, :cond_1

    .line 1097
    iget-object v4, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0600c1

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getColor(I)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1100
    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "---222---"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1102
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->tvLeftTitle:Landroid/widget/TextView;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1103
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->refreshPopupWindow()V

    .line 1104
    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v2, v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getUserTypeAndId(Ljava/lang/String;Ljava/lang/String;)V

    .line 1106
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getNodeView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 1109
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->isLeaf()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_1

    .line 1112
    :cond_2
    invoke-virtual {v1, p3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1114
    :goto_1
    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->preView:Landroid/view/View;

    if-eqz v1, :cond_3

    .line 1118
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f080174

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1119
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->preView:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1120
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->setCurrTreeNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    goto :goto_2

    .line 1123
    :cond_3
    invoke-virtual {p0, p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->setTreeNodeHighlight(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-void

    .line 1128
    :cond_4
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, p1, p2, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->checkNodeList(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    :cond_5
    return-void
.end method

.method public clearOtherSelectIndex(I)V
    .locals 2

    const/4 v0, 0x0

    .line 739
    :goto_0
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->fragmentArrayList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    if-ne v0, p1, :cond_0

    goto :goto_1

    .line 741
    :cond_0
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->fragmentArrayList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/ListBottomFragment;

    .line 743
    invoke-virtual {v1}, Lcom/mtxny/ibms/ListBottomFragment;->clearSelect()V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public clearSearch()V
    .locals 2

    .line 1279
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1280
    sput-object v1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    return-void
.end method

.method public getCurrIndex()I
    .locals 1

    .line 1483
    iget v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currIndex:I

    return v0
.end method

.method public getListAndTitle()V
    .locals 2

    .line 1134
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->fragmentArrayList:Ljava/util/ArrayList;

    if-nez v0, :cond_0

    return-void

    .line 1138
    :cond_0
    iget v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currIndex:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/ListBottomFragment;

    .line 1139
    invoke-virtual {v0}, Lcom/mtxny/ibms/ListBottomFragment;->toRefreshData()V

    return-void
.end method

.method public getListCount()V
    .locals 3

    .line 1152
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v0

    .line 1153
    sget-object v1, Lcom/mtxny/ibms/HomeBottomFragment2;->user_type:Ljava/lang/String;

    const-string v2, "user_type"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1154
    sget-object v1, Lcom/mtxny/ibms/HomeBottomFragment2;->user_id:Ljava/lang/String;

    const-string v2, "user_id"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1155
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1157
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment2$19;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$19;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/applist/getListCount"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public getListCountExt(I)I
    .locals 1

    .line 1214
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mTitleList:Ljava/util/List;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 1215
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mTitleList:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;

    .line 1216
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->getCount()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public getPreView()Landroid/view/View;
    .locals 1

    .line 1054
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->preView:Landroid/view/View;

    return-object v0
.end method

.method public getSelectNumber()Ljava/lang/String;
    .locals 1

    .line 1288
    sget-object v0, Lcom/mtxny/ibms/HomeBottomFragment2;->selectNumber:Ljava/lang/String;

    return-object v0
.end method

.method public getTreeNodeHighLightId()Ljava/lang/String;
    .locals 1

    .line 1050
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->highLight_id:Ljava/lang/String;

    return-object v0
.end method

.method public getTreeNodeHighlightType()Ljava/lang/String;
    .locals 1

    .line 1046
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->highLight_type:Ljava/lang/String;

    return-object v0
.end method

.method public synthetic lambda$onActivityCreated$0$HomeBottomFragment2(Landroid/view/View;)V
    .locals 1

    .line 259
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v0, 0x800003

    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(I)V

    .line 260
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    if-eqz p1, :cond_0

    .line 261
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandNodeParent(Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    .line 263
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->rootTreeView:Landroid/view/ViewGroup;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    .line 265
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment2$3;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$3;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 274
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mLeftMenuBean:Lcom/mtxny/ibms/bean/LeftMenuBean;

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object p1

    if-nez p1, :cond_2

    :cond_1
    const/4 p1, -0x1

    const-string v0, "key_login_identity"

    .line 275
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x4

    if-eq p1, v0, :cond_2

    .line 277
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getLeftMenu()V

    :cond_2
    return-void
.end method

.method public synthetic lambda$onActivityCreated$1$HomeBottomFragment2(Landroid/view/View;)V
    .locals 2

    .line 284
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v0}, Landroidx/drawerlayout/widget/DrawerLayout;->closeDrawers()V

    .line 287
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mLeftMenuBean:Lcom/mtxny/ibms/bean/LeftMenuBean;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 288
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->tvLeftTitle:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mLeftMenuBean:Lcom/mtxny/ibms/bean/LeftMenuBean;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 289
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->refreshPopupWindow()V

    .line 291
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->preView:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 292
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v1, 0x7f0600c1

    invoke-virtual {p1, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 294
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    .line 295
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    :cond_2
    const-string p1, ""

    .line 296
    invoke-direct {p0, p1, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getUserTypeAndId(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$onActivityCreated$2$HomeBottomFragment2(Landroid/view/MotionEvent;)V
    .locals 3

    .line 329
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    .line 330
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    .line 331
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 332
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 333
    invoke-virtual {v1, v0, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-nez p1, :cond_0

    .line 334
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    :cond_0
    const-string p1, "test"

    const-string v0, "onActivityCreated: "

    .line 336
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public synthetic lambda$onCreateView$3$HomeBottomFragment2(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 3

    const/4 p1, 0x0

    const/4 p3, 0x3

    if-ne p2, p3, :cond_3

    .line 480
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    const-string p3, ""

    const-string v0, " "

    .line 481
    invoke-virtual {p2, v0, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    .line 482
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x1

    if-lez p2, :cond_2

    .line 483
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupStringList:Ljava/util/ArrayList;

    sget-object v1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 484
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupStringList:Ljava/util/ArrayList;

    sget-object v1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {p2, p1, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 485
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupStringList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 p2, 0xa

    if-le p1, p2, :cond_1

    .line 486
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupStringList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    sub-int/2addr p2, v0

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 489
    :cond_0
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupStringList:Ljava/util/ArrayList;

    sget-object v1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 490
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupStringList:Ljava/util/ArrayList;

    sget-object v1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {p2, p1, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 492
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->popupStringList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\\[|\\]"

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "str_search_list"

    invoke-static {p2, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    .line 494
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->hideSoftKeyboard(Landroid/app/Activity;)V

    .line 495
    new-instance p1, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-class v1, Lcom/mtxny/ibms/ListSearchActivity;

    invoke-direct {p1, p2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 496
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 497
    iget v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currIndex:I

    const-string v2, "statu"

    invoke-virtual {p2, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 498
    sget-object v1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    const-string v2, "search_string"

    invoke-virtual {p2, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 499
    invoke-virtual {p1, p2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 500
    sput-object p3, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    .line 501
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    invoke-virtual {p2, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 502
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    :cond_2
    const p1, 0x7f0f02d5

    .line 504
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :goto_1
    return v0

    :cond_3
    return p1
.end method

.method public synthetic lambda$onCreateView$4$HomeBottomFragment2(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x3

    if-ne p2, p1, :cond_1

    .line 555
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->et_nav_search:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchText:Ljava/lang/String;

    const-string p2, " "

    const-string p3, ""

    .line 556
    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchText:Ljava/lang/String;

    .line 557
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_0

    .line 558
    sget-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchText:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->searchNavList(Ljava/lang/String;)V

    .line 559
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->hideSoftKeyboard(Landroid/app/Activity;)V

    goto :goto_0

    :cond_0
    const p1, 0x7f0f02d6

    .line 561
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :goto_0
    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method public navListCheckNode(Ljava/lang/String;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/treeview/model/TreeNode;",
            ">;)V"
        }
    .end annotation

    .line 1305
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 1306
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;

    .line 1307
    iget-object v1, v1, Lcom/mtxny/ibms/treeview/holder/IconTreeItemHolder$IconTreeItem;->text:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1308
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1310
    :cond_0
    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->navListCheckNode(Ljava/lang/String;Ljava/util/List;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 6

    .line 204
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 206
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    const v0, 0x7f0900fa

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const/4 v0, 0x1

    .line 208
    invoke-virtual {p1, v0}, Landroidx/drawerlayout/widget/DrawerLayout;->setDrawerLockMode(I)V

    .line 210
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment2$1;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$1;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->addDrawerListener(Landroidx/drawerlayout/widget/DrawerLayout$DrawerListener;)V

    const/4 p1, 0x0

    const-string v1, "key_login_identity"

    .line 226
    invoke-static {v1, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "key_login_company_id"

    .line 227
    invoke-static {v2, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "login_specialAuth"

    const-string v4, ""

    .line 229
    invoke-static {v3, v4}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x8

    if-eqz v1, :cond_3

    const/4 v5, 0x2

    if-ne v1, v5, :cond_0

    if-eq v2, v0, :cond_3

    :cond_0
    if-eq v1, v0, :cond_3

    if-ne v1, v5, :cond_1

    if-eq v2, v0, :cond_1

    const-string v0, "renew"

    .line 232
    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 235
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->btn_fab:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setVisibility(I)V

    .line 236
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getLanguage()Ljava/lang/String;

    move-result-object p1

    const-string v0, "en_US"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    .line 237
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->btn_fab:Landroid/widget/Button;

    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    goto :goto_1

    .line 239
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->btn_fab:Landroid/widget/Button;

    const/high16 v0, 0x41700000    # 15.0f

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextSize(F)V

    goto :goto_1

    .line 233
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->btn_fab:Landroid/widget/Button;

    invoke-virtual {p1, v4}, Landroid/widget/Button;->setVisibility(I)V

    .line 243
    :goto_1
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->btn_fab:Landroid/widget/Button;

    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment2$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$2;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 258
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->tvLeftTitle:Landroid/widget/TextView;

    new-instance v0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$o8avr0v5JcCRAw90WO3OePygNGo;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$o8avr0v5JcCRAw90WO3OePygNGo;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 282
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    const v0, 0x7f0900b2

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->btnNormal:Landroid/widget/TextView;

    .line 283
    new-instance v0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$lo6mI87zyoo_nISInbGEz3Iuh8E;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$lo6mI87zyoo_nISInbGEz3Iuh8E;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    const v0, 0x7f0900b1

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->btnExpand:Landroid/widget/TextView;

    .line 301
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment2$4;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$4;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 317
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->btnExpand:Landroid/widget/TextView;

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 320
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->iv_nav_refresh:Landroid/widget/ImageView;

    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment2$5;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$5;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 328
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mainRoot:Lcom/mtxny/ibms/widget/DispatchLinearLayout;

    new-instance v0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$Fv-BKp2VwYf-aGApCJoMkCQM5e4;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$Fv-BKp2VwYf-aGApCJoMkCQM5e4;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/widget/DispatchLinearLayout;->addDispatchTouchListener(Lcom/mtxny/ibms/widget/DispatchLinearLayout$DispatchTouchListener;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 188
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 380
    iget-object p3, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    if-nez p3, :cond_0

    const p3, 0x7f0c0047

    const/4 v0, 0x0

    .line 381
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    .line 382
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    .line 383
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 385
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    new-instance p2, Lcom/mtxny/ibms/HomeBottomFragment2$6;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$6;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 397
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    const p2, 0x7f09016e

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/mtxny/ibms/HomeBottomFragment2$7;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$7;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 409
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    const p2, 0x7f090149

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/mtxny/ibms/HomeBottomFragment2$8;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$8;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 443
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    const p2, 0x7f09016c

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance p2, Lcom/mtxny/ibms/HomeBottomFragment2$9;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$9;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 452
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    new-instance p2, Lcom/mtxny/ibms/HomeBottomFragment2$10;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$10;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 478
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    new-instance p2, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$c_bXNJAA9oMULnetPBb2ktAgMeM;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$c_bXNJAA9oMULnetPBb2ktAgMeM;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 526
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->et_nav_search:Landroid/widget/EditText;

    new-instance p2, Lcom/mtxny/ibms/HomeBottomFragment2$11;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$11;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 553
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->et_nav_search:Landroid/widget/EditText;

    new-instance p2, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$DfEOaRxkErGzU-4N0GyoOmZGjxI;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment2$DfEOaRxkErGzU-4N0GyoOmZGjxI;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 569
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->iv_nav_del:Landroid/widget/ImageView;

    new-instance p2, Lcom/mtxny/ibms/HomeBottomFragment2$12;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$12;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 580
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->iv_nav_search:Landroid/widget/ImageView;

    new-instance p2, Lcom/mtxny/ibms/HomeBottomFragment2$13;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$13;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 594
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->initPopupWindowData()V

    .line 595
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->ivListMore:Landroid/widget/ImageView;

    new-instance p2, Lcom/mtxny/ibms/HomeBottomFragment2$14;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$14;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 610
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    .line 611
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    const p2, 0x7f09036b

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    const/4 p2, 0x6

    .line 612
    invoke-virtual {p1, p2}, Landroidx/viewpager/widget/ViewPager;->setOffscreenPageLimit(I)V

    .line 614
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance p2, Lcom/mtxny/ibms/HomeBottomFragment2$MyOnPageChangeListener;

    invoke-direct {p2, p0}, Lcom/mtxny/ibms/HomeBottomFragment2$MyOnPageChangeListener;-><init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V

    invoke-virtual {p1, p2}, Landroidx/viewpager/widget/ViewPager;->setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 616
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currIndex:I

    invoke-virtual {p1, p2}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 619
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->nav_view:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {p1}, Lcom/google/android/material/navigation/NavigationView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 620
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    mul-int/lit8 p2, p2, 0x2

    div-int/lit8 p2, p2, 0x3

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 621
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->nav_view:Lcom/google/android/material/navigation/NavigationView;

    invoke-virtual {p2, p1}, Lcom/google/android/material/navigation/NavigationView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 623
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->view:Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .locals 1

    .line 649
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onDestroyView()V

    .line 650
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onReceiveSynStatusEvent(Lcom/mtxny/ibms/bean/ScanResultBean;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    if-eqz p1, :cond_0

    .line 1229
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ScanResultBean;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 1230
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ScanResultBean;->getResult()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    .line 1231
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1232
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    sget-object v0, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 1233
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->toRefreshFrg()V

    :cond_0
    return-void
.end method

.method public onResume()V
    .locals 0

    .line 655
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onResume()V

    .line 657
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->initPopupWindowData()V

    .line 658
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->refreshPopupWindow()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 0

    .line 639
    invoke-super {p0, p1, p2}, Lcom/mtxny/ibms/base/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 641
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->initTitleAdapter()V

    .line 642
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getLeftMenu()V

    .line 643
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getListCount()V

    return-void
.end method

.method public reflushCountList(Lcom/mtxny/ibms/bean/ListCountBean;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "kadun"

    const-string v1, "-------reflushCountList----"

    .line 1246
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 1248
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getListCount()V

    :cond_0
    return-void
.end method

.method public scrollNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V
    .locals 1

    .line 1349
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->nodeAllParentExpand(Lcom/mtxny/ibms/treeview/model/TreeNode;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1350
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-virtual {p2, p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandNodeParent(Lcom/mtxny/ibms/treeview/model/TreeNode;)V

    const/4 p1, 0x1

    .line 1351
    iput-boolean p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->expandToastFlag:Z

    const p1, 0x7f0f02de

    .line 1352
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    goto :goto_0

    .line 1354
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->scrollNodeViewExt(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public searchNavList(Ljava/lang/String;)V
    .locals 4

    .line 1316
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3

    .line 1317
    iget-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->expandToastFlag:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1318
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    iget v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchListIndex:I

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 1319
    invoke-virtual {p0, v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->scrollNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V

    .line 1320
    iput-boolean v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->expandToastFlag:Z

    goto :goto_1

    .line 1322
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    iget v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchListIndex:I

    if-nez v0, :cond_1

    return-void

    .line 1324
    :cond_1
    iget v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchListIndex:I

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v2

    if-ge v0, v3, :cond_2

    .line 1325
    iget v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchListIndex:I

    add-int/2addr v0, v2

    iput v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchListIndex:I

    goto :goto_0

    .line 1327
    :cond_2
    iput v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchListIndex:I

    .line 1329
    :goto_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    iget v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchListIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 1330
    invoke-virtual {p0, v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->scrollNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V

    goto :goto_1

    .line 1333
    :cond_3
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    if-nez v0, :cond_4

    return-void

    .line 1335
    :cond_4
    iget-object v0, v0, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->mRoot:Lcom/mtxny/ibms/treeview/model/TreeNode;

    invoke-virtual {v0}, Lcom/mtxny/ibms/treeview/model/TreeNode;->getChildren()Ljava/util/List;

    move-result-object v0

    .line 1336
    invoke-virtual {p0, p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->navListCheckNode(Ljava/lang/String;Ljava/util/List;)V

    .line 1337
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_5

    .line 1338
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchList:Ljava/util/List;

    iget v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->navSearchListIndex:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/treeview/model/TreeNode;

    .line 1339
    invoke-virtual {p0, v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->scrollNodeView(Lcom/mtxny/ibms/treeview/model/TreeNode;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    const p1, 0x7f0f030a

    .line 1341
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :goto_1
    return-void
.end method

.method public setCurrTreeNode(Lcom/mtxny/ibms/treeview/model/TreeNode;)V
    .locals 0

    .line 1062
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->currTreeNode:Lcom/mtxny/ibms/treeview/model/TreeNode;

    return-void
.end method

.method public setPreView(Landroid/view/View;)V
    .locals 0

    .line 1058
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->preView:Landroid/view/View;

    return-void
.end method

.method public setSelectNumber(Ljava/lang/String;)V
    .locals 0

    .line 1284
    sput-object p1, Lcom/mtxny/ibms/HomeBottomFragment2;->selectNumber:Ljava/lang/String;

    return-void
.end method

.method public setTreeNodeHighlight(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1041
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->highLight_type:Ljava/lang/String;

    .line 1042
    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2;->highLight_id:Ljava/lang/String;

    return-void
.end method

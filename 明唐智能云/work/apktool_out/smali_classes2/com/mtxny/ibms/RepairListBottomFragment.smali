.class public Lcom/mtxny/ibms/RepairListBottomFragment;
.super Lcom/mtxny/ibms/base/BaseFragment;
.source "RepairListBottomFragment.java"


# instance fields
.field adapter:Lcom/mtxny/ibms/FruitAdapter;

.field private dataBean:Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;

.field private fruitList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/RepairsInfoBean$DataBean$ItemBean;",
            ">;"
        }
    .end annotation
.end field

.field private mPage:I

.field qsNoDataView:Lcom/mtxny/ibms/widget/QSNotDataNetworkView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090211
    .end annotation
.end field

.field refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09021e
    .end annotation
.end field

.field view:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseFragment;-><init>()V

    const/4 v0, 0x1

    .line 46
    iput v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->mPage:I

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->fruitList:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;)V
    .locals 1

    .line 55
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseFragment;-><init>()V

    const/4 v0, 0x1

    .line 46
    iput v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->mPage:I

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->fruitList:Ljava/util/List;

    .line 56
    iput-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->dataBean:Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/RepairListBottomFragment;)Ljava/util/List;
    .locals 0

    .line 37
    iget-object p0, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->fruitList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/RepairListBottomFragment;)I
    .locals 0

    .line 37
    iget p0, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->mPage:I

    return p0
.end method

.method static synthetic access$108(Lcom/mtxny/ibms/RepairListBottomFragment;)I
    .locals 2

    .line 37
    iget v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->mPage:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->mPage:I

    return v0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/RepairListBottomFragment;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/mtxny/ibms/RepairListBottomFragment;->getRepairsIndex()V

    return-void
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/RepairListBottomFragment;)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/mtxny/ibms/RepairListBottomFragment;->toRefreshData()V

    return-void
.end method

.method private getRepairsIndex()V
    .locals 3

    .line 114
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 116
    iget v1, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->mPage:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "page"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "limit"

    const-string v2, "10"

    .line 117
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 118
    iget-object v1, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->dataBean:Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->getValue()Ljava/lang/String;

    move-result-object v1

    const-string v2, "status"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 120
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    new-instance v1, Lcom/mtxny/ibms/RepairListBottomFragment$3;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/RepairListBottomFragment$3;-><init>(Lcom/mtxny/ibms/RepairListBottomFragment;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/repairs/index"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private toRefreshData()V
    .locals 1

    const/4 v0, 0x1

    .line 108
    iput v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->mPage:I

    .line 109
    invoke-direct {p0}, Lcom/mtxny/ibms/RepairListBottomFragment;->getRepairsIndex()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 3

    .line 73
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 74
    new-instance p1, Lcom/mtxny/ibms/FruitAdapter;

    invoke-virtual {p0}, Lcom/mtxny/ibms/RepairListBottomFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->fruitList:Ljava/util/List;

    const v2, 0x7f0c0084

    invoke-direct {p1, v0, v2, v1}, Lcom/mtxny/ibms/FruitAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->adapter:Lcom/mtxny/ibms/FruitAdapter;

    .line 75
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->view:Landroid/view/View;

    const v0, 0x7f09019f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    .line 76
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->adapter:Lcom/mtxny/ibms/FruitAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 77
    new-instance v0, Lcom/mtxny/ibms/RepairListBottomFragment$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/RepairListBottomFragment$1;-><init>(Lcom/mtxny/ibms/RepairListBottomFragment;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 89
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->refreshLayout:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    new-instance v0, Lcom/mtxny/ibms/RepairListBottomFragment$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/RepairListBottomFragment$2;-><init>(Lcom/mtxny/ibms/RepairListBottomFragment;)V

    invoke-virtual {p1, v0}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->setOnRefreshLoadmoreListener(Lcom/scwang/smartrefresh/layout/listener/OnRefreshLoadmoreListener;)Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    .line 102
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->fruitList:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 103
    invoke-direct {p0}, Lcom/mtxny/ibms/RepairListBottomFragment;->toRefreshData()V

    :cond_0
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 0

    .line 63
    iget-object p2, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->view:Landroid/view/View;

    if-nez p2, :cond_0

    const p2, 0x7f0c0083

    const/4 p3, 0x0

    .line 64
    invoke-virtual {p1, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->view:Landroid/view/View;

    .line 65
    invoke-static {p0, p1}, Lbutterknife/ButterKnife;->bind(Ljava/lang/Object;Landroid/view/View;)Lbutterknife/Unbinder;

    .line 66
    invoke-virtual {p0}, Lcom/mtxny/ibms/RepairListBottomFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/CommonUtils;->switchLanguage(Landroid/content/Context;)V

    .line 68
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottomFragment;->view:Landroid/view/View;

    return-object p1
.end method

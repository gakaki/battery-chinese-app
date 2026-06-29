.class public Lcom/mtxny/ibms/ListSearchActivity;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "ListSearchActivity.java"


# instance fields
.field private adapter:Lcom/mtxny/ibms/AppListAdapter;

.field et_lsf_search:Landroid/widget/EditText;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09010a
    .end annotation
.end field

.field iv_lsf_back:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090178
    .end annotation
.end field

.field iv_lsf_del:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090179
    .end annotation
.end field

.field iv_lsf_more:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09017a
    .end annotation
.end field

.field iv_lsf_sacn:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09017b
    .end annotation
.end field

.field iv_lsf_search:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09017c
    .end annotation
.end field

.field protected mBinder:Lbutterknife/Unbinder;

.field private mPage:I

.field private mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

.field private mPopupWindow:Landroid/widget/PopupWindow;

.field private mStatus:I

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

.field qsNoDataView_lsf:Lcom/mtxny/ibms/widget/QSNotDataNetworkView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090212
    .end annotation
.end field

.field rl_lsf:Landroid/widget/RelativeLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090234
    .end annotation
.end field

.field rl_lsf1:Landroid/widget/RelativeLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090235
    .end annotation
.end field

.field private rowsDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bean/ApplistBeanForList$RowsData;",
            ">;"
        }
    .end annotation
.end field

.field ry_lsf:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09023d
    .end annotation
.end field

.field private searchStr:Ljava/lang/String;

.field smartRL_lsf:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090260
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 65
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    const/4 v0, 0x1

    .line 89
    iput v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPage:I

    const-string v0, ""

    .line 91
    iput-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    const/4 v0, -0x1

    .line 92
    iput v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->mStatus:I

    .line 96
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->rowsDataList:Ljava/util/List;

    .line 102
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/ListSearchActivity;)Ljava/util/ArrayList;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/ListSearchActivity;)Landroid/widget/PopupWindow;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPopupWindow:Landroid/widget/PopupWindow;

    return-object p0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/ListSearchActivity;II)V
    .locals 0

    .line 65
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/ListSearchActivity;->initPopupWindow(II)V

    return-void
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/ListSearchActivity;)Ljava/util/List;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/mtxny/ibms/ListSearchActivity;->rowsDataList:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$400(Lcom/mtxny/ibms/ListSearchActivity;)I
    .locals 0

    .line 65
    iget p0, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPage:I

    return p0
.end method

.method static synthetic access$402(Lcom/mtxny/ibms/ListSearchActivity;I)I
    .locals 0

    .line 65
    iput p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPage:I

    return p1
.end method

.method static synthetic access$408(Lcom/mtxny/ibms/ListSearchActivity;)I
    .locals 2

    .line 65
    iget v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPage:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPage:I

    return v0
.end method

.method static synthetic access$500(Lcom/mtxny/ibms/ListSearchActivity;)Lcom/mtxny/ibms/adapter/PopupWindowAdapter;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    return-object p0
.end method

.method static synthetic access$600(Lcom/mtxny/ibms/ListSearchActivity;)Lcom/mtxny/ibms/AppListAdapter;
    .locals 0

    .line 65
    iget-object p0, p0, Lcom/mtxny/ibms/ListSearchActivity;->adapter:Lcom/mtxny/ibms/AppListAdapter;

    return-object p0
.end method

.method private initPopupWindow(II)V
    .locals 3

    .line 273
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c007e

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 274
    new-instance v0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    invoke-direct {v0, p0, v1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    .line 275
    new-instance v1, Lcom/mtxny/ibms/ListSearchActivity$6;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/ListSearchActivity$6;-><init>(Lcom/mtxny/ibms/ListSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->setDismissListener(Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;)V

    .line 281
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    new-instance v1, Lcom/mtxny/ibms/ListSearchActivity$7;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/ListSearchActivity$7;-><init>(Lcom/mtxny/ibms/ListSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->setDelitemListener(Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;)V

    const v0, 0x7f0901c4

    .line 291
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    iput-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupListView:Landroid/widget/ListView;

    .line 292
    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPopupAdapter:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 293
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupListView:Landroid/widget/ListView;

    new-instance v1, Lcom/mtxny/ibms/ListSearchActivity$8;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/ListSearchActivity$8;-><init>(Lcom/mtxny/ibms/ListSearchActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 314
    new-instance v0, Landroid/widget/PopupWindow;

    const/4 v1, 0x1

    const/4 v2, -0x2

    invoke-direct {v0, p2, p1, v2, v1}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;IIZ)V

    iput-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPopupWindow:Landroid/widget/PopupWindow;

    .line 316
    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    .line 317
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, p2}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 318
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPopupWindow:Landroid/widget/PopupWindow;

    invoke-virtual {p1, v1}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    return-void
.end method


# virtual methods
.method public clearList()V
    .locals 1

    .line 435
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->rowsDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 436
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->adapter:Lcom/mtxny/ibms/AppListAdapter;

    invoke-virtual {v0}, Lcom/mtxny/ibms/AppListAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public getSearchList()V
    .locals 4

    .line 366
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 367
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/mtxny/ibms/ListSearchActivity;->mStatus:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "status"

    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "device_ion"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 372
    iget v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->mPage:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "page"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "limit"

    const-string v2, "20"

    .line 373
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 374
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 375
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    new-instance v1, Lcom/mtxny/ibms/ListSearchActivity$9;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/ListSearchActivity$9;-><init>(Lcom/mtxny/ibms/ListSearchActivity;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/applist/getListExt"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method public initEditSearch()V
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->et_lsf_search:Landroid/widget/EditText;

    new-instance v1, Lcom/mtxny/ibms/-$$Lambda$ListSearchActivity$K0ZPuJKTAEvfi8twVDOgBJIwrps;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/-$$Lambda$ListSearchActivity$K0ZPuJKTAEvfi8twVDOgBJIwrps;-><init>(Lcom/mtxny/ibms/ListSearchActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 185
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->et_lsf_search:Landroid/widget/EditText;

    new-instance v1, Lcom/mtxny/ibms/ListSearchActivity$3;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/ListSearchActivity$3;-><init>(Lcom/mtxny/ibms/ListSearchActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-void
.end method

.method public initPopupWindowData()V
    .locals 3

    const-string v0, ""

    const-string v1, "str_search_list"

    .line 264
    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, " "

    .line 265
    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 266
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, ","

    .line 267
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 268
    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    :cond_0
    return-void
.end method

.method public initSmartRefreshLayout()V
    .locals 3

    .line 211
    new-instance v0, Lcom/mtxny/ibms/AppListAdapter;

    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->rowsDataList:Ljava/util/List;

    const v2, 0x7f0c005e

    invoke-direct {v0, v2, v1}, Lcom/mtxny/ibms/AppListAdapter;-><init>(ILjava/util/List;)V

    iput-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->adapter:Lcom/mtxny/ibms/AppListAdapter;

    .line 212
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->ry_lsf:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 213
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->ry_lsf:Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;

    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->adapter:Lcom/mtxny/ibms/AppListAdapter;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/recyclerview_fastscroll/views/FastScrollRecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 216
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListSearchActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0c006c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 217
    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 219
    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->adapter:Lcom/mtxny/ibms/AppListAdapter;

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/AppListAdapter;->setEmptyView(Landroid/view/View;)V

    .line 221
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->adapter:Lcom/mtxny/ibms/AppListAdapter;

    new-instance v1, Lcom/mtxny/ibms/ListSearchActivity$4;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/ListSearchActivity$4;-><init>(Lcom/mtxny/ibms/ListSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/AppListAdapter;->setOnItemClickListener(Lcom/chad/library/adapter/base/listener/OnItemClickListener;)V

    .line 246
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->smartRL_lsf:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    new-instance v1, Lcom/mtxny/ibms/ListSearchActivity$5;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/ListSearchActivity$5;-><init>(Lcom/mtxny/ibms/ListSearchActivity;)V

    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->setOnRefreshLoadmoreListener(Lcom/scwang/smartrefresh/layout/listener/OnRefreshLoadmoreListener;)Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    .line 259
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->smartRL_lsf:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->setEnableRefresh(Z)Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    .line 260
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->smartRL_lsf:Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    invoke-virtual {v0, v1}, Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;->setEnableLoadmore(Z)Lcom/scwang/smartrefresh/layout/SmartRefreshLayout;

    return-void
.end method

.method public synthetic lambda$initEditSearch$0$ListSearchActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 p1, 0x0

    const/4 p3, 0x3

    if-ne p2, p3, :cond_3

    .line 161
    iget-object p2, p0, Lcom/mtxny/ibms/ListSearchActivity;->et_lsf_search:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    const-string p3, ""

    const-string v0, " "

    .line 162
    invoke-virtual {p2, v0, p3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    .line 163
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/4 v0, 0x1

    if-lez p2, :cond_2

    .line 164
    iget-object p2, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    .line 165
    iget-object p2, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    invoke-virtual {p2, p1, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 166
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 p2, 0xa

    if-le p1, p2, :cond_1

    .line 167
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    sub-int/2addr p2, v0

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 170
    :cond_0
    iget-object p2, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 171
    iget-object p2, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    invoke-virtual {p2, p1, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 173
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\\[|\\]"

    invoke-virtual {p1, p2, p3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "str_search_list"

    invoke-static {p2, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->hideSoftKeyboard(Landroid/app/Activity;)V

    .line 176
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListSearchActivity;->getSearchList()V

    goto :goto_1

    :cond_2
    const p1, 0x7f0f02d5

    .line 178
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ListSearchActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :goto_1
    return v0

    :cond_3
    return p1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3
    .annotation runtime Lbutterknife/OnClick;
        value = {
            0x7f090178,
            0x7f090179,
            0x7f09017b,
            0x7f09017c
        }
    .end annotation

    .line 326
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const-string v0, ""

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto/16 :goto_1

    .line 341
    :pswitch_1
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->et_lsf_search:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    const-string v1, " "

    .line 342
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    .line 343
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_2

    .line 344
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    .line 345
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 346
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v2, 0xa

    if-le p1, v2, :cond_1

    .line 347
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    .line 350
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 351
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    invoke-virtual {p1, v1, v2}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 353
    :cond_1
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->popupStringList:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "\\[|\\]"

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "str_search_list"

    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    const p1, 0x7f0f0249

    const/4 v0, 0x0

    .line 354
    invoke-static {p0, p1, v1, v0}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 355
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListSearchActivity;->getSearchList()V

    goto :goto_1

    :cond_2
    const p1, 0x7f0f02d5

    .line 357
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ListSearchActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    goto :goto_1

    .line 334
    :pswitch_2
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/mtxny/ibms/zxingnew/ScanActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 335
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "type"

    const-string v2, "searchlist"

    .line 336
    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 337
    invoke-virtual {p1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 338
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ListSearchActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_1

    .line 331
    :pswitch_3
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->et_lsf_search:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 328
    :pswitch_4
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListSearchActivity;->finish()V

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x7f090178
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 106
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0064

    .line 107
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ListSearchActivity;->setContentView(I)V

    .line 109
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->mBinder:Lbutterknife/Unbinder;

    .line 110
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 112
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListSearchActivity;->initEditSearch()V

    .line 113
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListSearchActivity;->initSmartRefreshLayout()V

    .line 115
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/ListSearchActivity;->addActivity(Landroid/app/Activity;)V

    .line 117
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListSearchActivity;->initPopupWindowData()V

    .line 118
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->iv_lsf_more:Landroid/widget/ImageView;

    new-instance v0, Lcom/mtxny/ibms/ListSearchActivity$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/ListSearchActivity$1;-><init>(Lcom/mtxny/ibms/ListSearchActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->iv_lsf_more:Landroid/widget/ImageView;

    new-instance v0, Lcom/mtxny/ibms/ListSearchActivity$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/ListSearchActivity$2;-><init>(Lcom/mtxny/ibms/ListSearchActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->post(Ljava/lang/Runnable;)Z

    .line 143
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListSearchActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, ""

    if-eqz p1, :cond_0

    const-string v2, "search_string"

    .line 145
    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    const-string v1, "statu"

    .line 146
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->mStatus:I

    .line 147
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_1

    .line 148
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->et_lsf_search:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    invoke-virtual {p1, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f0f0249

    const/4 v1, 0x0

    .line 149
    invoke-static {p0, p1, v0, v1}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 150
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListSearchActivity;->getSearchList()V

    goto :goto_0

    .line 153
    :cond_0
    iput-object v1, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    .line 154
    iput v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->mStatus:I

    :cond_1
    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 453
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onDestroy()V

    .line 454
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->mBinder:Lbutterknife/Unbinder;

    invoke-interface {v0}, Lbutterknife/Unbinder;->unbind()V

    .line 455
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onReceiveScanResultBean(Lcom/mtxny/ibms/bean/ScanResultBean;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    if-eqz p1, :cond_0

    .line 442
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ScanResultBean;->getType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 443
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ScanResultBean;->getResult()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    .line 444
    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->et_lsf_search:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 445
    iget-object p1, p0, Lcom/mtxny/ibms/ListSearchActivity;->et_lsf_search:Landroid/widget/EditText;

    iget-object v0, p0, Lcom/mtxny/ibms/ListSearchActivity;->searchStr:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 446
    invoke-virtual {p0}, Lcom/mtxny/ibms/ListSearchActivity;->getSearchList()V

    :cond_0
    return-void
.end method

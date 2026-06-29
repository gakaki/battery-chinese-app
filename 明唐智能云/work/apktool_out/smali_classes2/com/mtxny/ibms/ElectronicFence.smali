.class public Lcom/mtxny/ibms/ElectronicFence;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "ElectronicFence.java"

# interfaces
.implements Lcom/amap/api/services/geocoder/GeocodeSearch$OnGeocodeSearchListener;


# instance fields
.field private curLat:D

.field private curLng:D

.field private device_no:Ljava/lang/String;

.field private divice_id:Ljava/lang/String;

.field public existNums:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private geocoderSearch:Lcom/amap/api/services/geocoder/GeocodeSearch;

.field private lAdapter:Lcom/mtxny/ibms/ElectronicFenceAdapter;

.field private lRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

.field qsNoDataView:Lcom/mtxny/ibms/widget/QSNotDataNetworkView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090211
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFence;->existNums:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/ElectronicFence;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/mtxny/ibms/ElectronicFence;->divice_id:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/ElectronicFence;)Ljava/lang/String;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/mtxny/ibms/ElectronicFence;->device_no:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/ElectronicFence;)D
    .locals 2

    .line 38
    iget-wide v0, p0, Lcom/mtxny/ibms/ElectronicFence;->curLat:D

    return-wide v0
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/ElectronicFence;)D
    .locals 2

    .line 38
    iget-wide v0, p0, Lcom/mtxny/ibms/ElectronicFence;->curLng:D

    return-wide v0
.end method

.method static synthetic access$400(Lcom/mtxny/ibms/ElectronicFence;)Lcom/mtxny/ibms/ElectronicFenceAdapter;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/mtxny/ibms/ElectronicFence;->lAdapter:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    return-object p0
.end method

.method static synthetic access$500(Lcom/mtxny/ibms/ElectronicFence;)Lcom/amap/api/services/geocoder/GeocodeSearch;
    .locals 0

    .line 38
    iget-object p0, p0, Lcom/mtxny/ibms/ElectronicFence;->geocoderSearch:Lcom/amap/api/services/geocoder/GeocodeSearch;

    return-object p0
.end method

.method static synthetic access$502(Lcom/mtxny/ibms/ElectronicFence;Lcom/amap/api/services/geocoder/GeocodeSearch;)Lcom/amap/api/services/geocoder/GeocodeSearch;
    .locals 0

    .line 38
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFence;->geocoderSearch:Lcom/amap/api/services/geocoder/GeocodeSearch;

    return-object p1
.end method

.method private getElefenceIndex()V
    .locals 3

    .line 142
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 143
    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFence;->divice_id:Ljava/lang/String;

    const-string v2, "device_id"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 146
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 148
    new-instance v1, Lcom/mtxny/ibms/ElectronicFence$5;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/ElectronicFence$5;-><init>(Lcom/mtxny/ibms/ElectronicFence;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/elefence/index"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private initView()V
    .locals 1

    const v0, 0x7f09021c

    .line 114
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/ElectronicFence;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/mtxny/ibms/ElectronicFence;->lRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    return-void
.end method

.method private setAdapter()V
    .locals 3

    .line 122
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFence;->lRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v1, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 124
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFence;->lRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Lcom/mtxny/ibms/ElectronicFenceAdapter;

    new-instance v2, Lcom/mtxny/ibms/ElectronicFence$4;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/ElectronicFence$4;-><init>(Lcom/mtxny/ibms/ElectronicFence;)V

    invoke-direct {v1, p0, v2}, Lcom/mtxny/ibms/ElectronicFenceAdapter;-><init>(Landroid/content/Context;Lcom/mtxny/ibms/ElectronicFenceAdapter$OnItemClickListener;)V

    iput-object v1, p0, Lcom/mtxny/ibms/ElectronicFence;->lAdapter:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 137
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFence;->lRecyclerView:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/DefaultItemAnimator;

    invoke-direct {v1}, Landroidx/recyclerview/widget/DefaultItemAnimator;-><init>()V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/RecyclerView$ItemAnimator;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 58
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c003d

    .line 59
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFence;->setContentView(I)V

    .line 60
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 62
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFence;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "divice_id"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFence;->divice_id:Ljava/lang/String;

    .line 63
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFence;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "device_no"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFence;->device_no:Ljava/lang/String;

    .line 64
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFence;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    const-string v2, "curLat"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/mtxny/ibms/ElectronicFence;->curLat:D

    .line 65
    invoke-virtual {p0}, Lcom/mtxny/ibms/ElectronicFence;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v2, "curLng"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->getDoubleExtra(Ljava/lang/String;D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/mtxny/ibms/ElectronicFence;->curLng:D

    .line 67
    invoke-direct {p0}, Lcom/mtxny/ibms/ElectronicFence;->initView()V

    .line 68
    invoke-direct {p0}, Lcom/mtxny/ibms/ElectronicFence;->setAdapter()V

    const p1, 0x7f090096

    .line 70
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFence;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 71
    new-instance v0, Lcom/mtxny/ibms/ElectronicFence$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/ElectronicFence$1;-><init>(Lcom/mtxny/ibms/ElectronicFence;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 77
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFence;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/ElectronicFence$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/ElectronicFence$2;-><init>(Lcom/mtxny/ibms/ElectronicFence;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f0902a5

    .line 85
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFence;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 86
    new-instance v0, Lcom/mtxny/ibms/ElectronicFence$3;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/ElectronicFence$3;-><init>(Lcom/mtxny/ibms/ElectronicFence;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public onGeocodeSearched(Lcom/amap/api/services/geocoder/GeocodeResult;I)V
    .locals 0

    return-void
.end method

.method public onRegeocodeSearched(Lcom/amap/api/services/geocoder/RegeocodeResult;I)V
    .locals 0

    .line 207
    iget-object p2, p0, Lcom/mtxny/ibms/ElectronicFence;->lAdapter:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    if-eqz p2, :cond_0

    .line 208
    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeResult;->getRegeocodeAddress()Lcom/amap/api/services/geocoder/RegeocodeAddress;

    move-result-object p1

    invoke-virtual {p1}, Lcom/amap/api/services/geocoder/RegeocodeAddress;->getFormatAddress()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p2, Lcom/mtxny/ibms/ElectronicFenceAdapter;->address:Ljava/lang/String;

    .line 209
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence;->lAdapter:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 105
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onResume()V

    .line 106
    invoke-direct {p0}, Lcom/mtxny/ibms/ElectronicFence;->getElefenceIndex()V

    return-void
.end method

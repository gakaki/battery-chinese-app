.class public Lcom/mtxny/ibms/RepairListBottom;
.super Landroidx/fragment/app/FragmentActivity;
.source "RepairListBottom.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/RepairListBottom$MyOnPageChangeListener;
    }
.end annotation


# instance fields
.field private bmpW:I

.field public context:Landroid/content/Context;

.field private currIndex:I

.field private cursor:Landroid/widget/ImageView;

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


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lcom/mtxny/ibms/RepairListBottom;->currIndex:I

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/RepairListBottom;)I
    .locals 0

    .line 41
    iget p0, p0, Lcom/mtxny/ibms/RepairListBottom;->currIndex:I

    return p0
.end method

.method static synthetic access$002(Lcom/mtxny/ibms/RepairListBottom;I)I
    .locals 0

    .line 41
    iput p1, p0, Lcom/mtxny/ibms/RepairListBottom;->currIndex:I

    return p1
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/RepairListBottom;)Landroidx/viewpager/widget/ViewPager;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mtxny/ibms/RepairListBottom;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/RepairListBottom;)Lcom/lxj/easyadapter/CommonAdapter;
    .locals 0

    .line 41
    iget-object p0, p0, Lcom/mtxny/ibms/RepairListBottom;->titleAdapter:Lcom/lxj/easyadapter/CommonAdapter;

    return-object p0
.end method

.method static synthetic access$302(Lcom/mtxny/ibms/RepairListBottom;Ljava/util/List;)Ljava/util/List;
    .locals 0

    .line 41
    iput-object p1, p0, Lcom/mtxny/ibms/RepairListBottom;->mTitleList:Ljava/util/List;

    return-object p1
.end method

.method static synthetic access$400(Lcom/mtxny/ibms/RepairListBottom;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Lcom/mtxny/ibms/RepairListBottom;->initTitleView()V

    return-void
.end method

.method private getSatusCountlist()V
    .locals 3

    const v0, 0x7f0f0249

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 193
    invoke-static {p0, v0, v1, v2}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    .line 195
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 196
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 197
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    new-instance v1, Lcom/mtxny/ibms/RepairListBottom$5;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/RepairListBottom$5;-><init>(Lcom/mtxny/ibms/RepairListBottom;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/repairs/satusCountList"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private initTitleView()V
    .locals 4

    .line 110
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom;->mTitleList:Ljava/util/List;

    if-nez v0, :cond_0

    return-void

    .line 113
    :cond_0
    new-instance v1, Lcom/mtxny/ibms/RepairListBottom$3;

    const v2, 0x7f0c0020

    invoke-direct {v1, p0, v2, v0}, Lcom/mtxny/ibms/RepairListBottom$3;-><init>(Lcom/mtxny/ibms/RepairListBottom;ILjava/util/List;)V

    iput-object v1, p0, Lcom/mtxny/ibms/RepairListBottom;->titleAdapter:Lcom/lxj/easyadapter/CommonAdapter;

    .line 126
    new-instance v0, Lcom/mtxny/ibms/RepairListBottom$4;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/RepairListBottom$4;-><init>(Lcom/mtxny/ibms/RepairListBottom;)V

    invoke-virtual {v1, v0}, Lcom/lxj/easyadapter/CommonAdapter;->setOnItemClickListener(Lcom/lxj/easyadapter/MultiItemTypeAdapter$OnItemClickListener;)V

    .line 136
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 137
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->setOrientation(I)V

    .line 138
    iget-object v1, p0, Lcom/mtxny/ibms/RepairListBottom;->titleRV:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 140
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom;->titleRV:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setHasFixedSize(Z)V

    .line 141
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom;->titleRV:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/mtxny/ibms/RepairListBottom;->titleAdapter:Lcom/lxj/easyadapter/CommonAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 144
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/RepairListBottom;->fragmentArrayList:Ljava/util/ArrayList;

    .line 145
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom;->mTitleList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;

    .line 146
    iget-object v2, p0, Lcom/mtxny/ibms/RepairListBottom;->fragmentArrayList:Ljava/util/ArrayList;

    new-instance v3, Lcom/mtxny/ibms/RepairListBottomFragment;

    invoke-direct {v3, v1}, Lcom/mtxny/ibms/RepairListBottomFragment;-><init>(Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;)V

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 148
    :cond_1
    invoke-virtual {p0}, Lcom/mtxny/ibms/RepairListBottom;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/RepairListBottom;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    .line 150
    invoke-direct {p0}, Lcom/mtxny/ibms/RepairListBottom;->initViewPager()V

    return-void
.end method

.method private initViewPager()V
    .locals 4

    const v0, 0x7f09036a

    .line 158
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/RepairListBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Lcom/mtxny/ibms/RepairListBottom;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    const/4 v1, 0x3

    .line 159
    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setOffscreenPageLimit(I)V

    .line 160
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lcom/mtxny/ibms/adapter/ViewPagerAdapter;

    iget-object v2, p0, Lcom/mtxny/ibms/RepairListBottom;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    iget-object v3, p0, Lcom/mtxny/ibms/RepairListBottom;->fragmentArrayList:Ljava/util/ArrayList;

    invoke-direct {v1, v2, v3}, Lcom/mtxny/ibms/adapter/ViewPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 162
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lcom/mtxny/ibms/RepairListBottom$MyOnPageChangeListener;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/RepairListBottom$MyOnPageChangeListener;-><init>(Lcom/mtxny/ibms/RepairListBottom;)V

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 165
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 68
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0081

    .line 70
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/RepairListBottom;->setContentView(I)V

    .line 71
    iput-object p0, p0, Lcom/mtxny/ibms/RepairListBottom;->context:Landroid/content/Context;

    .line 72
    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->switchLanguage(Landroid/content/Context;)V

    .line 73
    sget-object p1, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    invoke-virtual {p1, p0}, Lcom/mtxny/ibms/BaseApplication;->addActivity(Landroid/app/Activity;)V

    .line 74
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    const/4 p1, 0x1

    .line 75
    invoke-static {p0, p1}, Lcom/mtxny/ibms/util/StatusBarUtil;->darkMode(Landroid/app/Activity;Z)V

    const p1, 0x7f09009e

    .line 77
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/RepairListBottom;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    .line 79
    new-instance v0, Lcom/mtxny/ibms/RepairListBottom$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/RepairListBottom$1;-><init>(Lcom/mtxny/ibms/RepairListBottom;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090114

    .line 85
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/RepairListBottom;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/RepairListBottom$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/RepairListBottom$2;-><init>(Lcom/mtxny/ibms/RepairListBottom;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    invoke-direct {p0}, Lcom/mtxny/ibms/RepairListBottom;->getSatusCountlist()V

    return-void
.end method

.method public onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 0

    .line 98
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentActivity;->onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method protected onResume()V
    .locals 0

    .line 103
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    return-void
.end method

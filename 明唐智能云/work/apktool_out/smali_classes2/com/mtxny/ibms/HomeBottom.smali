.class public Lcom/mtxny/ibms/HomeBottom;
.super Landroidx/fragment/app/FragmentActivity;
.source "HomeBottom.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;,
        Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;
    }
.end annotation


# static fields
.field public static final TAG:Ljava/lang/String; = "MainActivity"


# instance fields
.field private bmpW:I

.field public context:Landroid/content/Context;

.field private currIndex:I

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

.field ivBottom1:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090163
    .end annotation
.end field

.field ivBottom2:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090164
    .end annotation
.end field

.field ivBottom3:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090165
    .end annotation
.end field

.field ivBottom4:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090166
    .end annotation
.end field

.field ivBottom5:Landroid/widget/ImageView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090167
    .end annotation
.end field

.field llBottom1:Landroid/widget/LinearLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901a2
    .end annotation
.end field

.field llBottom2:Landroid/widget/LinearLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901a3
    .end annotation
.end field

.field llBottom3:Landroid/widget/LinearLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901a4
    .end annotation
.end field

.field llBottom4:Landroid/widget/LinearLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901a5
    .end annotation
.end field

.field llBottom5:Landroid/widget/LinearLayout;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f0901a6
    .end annotation
.end field

.field private mDialog:Lcom/mtxny/ibms/widget/IosDialog;

.field mPackName:Ljava/lang/String;

.field mPermissionDialog:Landroidx/appcompat/app/AlertDialog;

.field mPermissionList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mRequestCode:I

.field public mViewPager:Lcom/mtxny/ibms/widget/NoSlidingViewPager;

.field permissions:[Ljava/lang/String;

.field private textView1:Landroid/widget/TextView;

.field private textView2:Landroid/widget/TextView;

.field private textView3:Landroid/widget/TextView;

.field private textView4:Landroid/widget/TextView;

.field private textView5:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 10

    .line 64
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const/4 v0, 0x0

    .line 105
    iput v0, p0, Lcom/mtxny/ibms/HomeBottom;->currIndex:I

    const-string v1, "android.permission.ACCESS_COARSE_LOCATION"

    const-string v2, "android.permission.ACCESS_WIFI_STATE"

    const-string v3, "android.permission.ACCESS_FINE_LOCATION"

    const-string v4, "android.permission.CALL_PHONE"

    const-string v5, "android.permission.CAMERA"

    const-string v6, "android.permission.BLUETOOTH"

    const-string v7, "android.permission.READ_EXTERNAL_STORAGE"

    const-string v8, "android.permission.WRITE_EXTERNAL_STORAGE"

    const-string v9, "android.permission.REQUEST_INSTALL_PACKAGES"

    .line 398
    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->permissions:[Ljava/lang/String;

    .line 410
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mPermissionList:Ljava/util/List;

    const/16 v0, 0x64

    .line 411
    iput v0, p0, Lcom/mtxny/ibms/HomeBottom;->mRequestCode:I

    const-string v0, "com.example.aaaaaa"

    .line 460
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mPackName:Ljava/lang/String;

    const/4 v0, 0x0

    .line 577
    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mDialog:Lcom/mtxny/ibms/widget/IosDialog;

    return-void
.end method

.method private InitFragment()V
    .locals 2

    .line 242
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->fragmentArrayList:Ljava/util/ArrayList;

    .line 243
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {v1}, Lcom/mtxny/ibms/HomeBottomFragment1;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 244
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->fragmentArrayList:Ljava/util/ArrayList;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 245
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->fragmentArrayList:Ljava/util/ArrayList;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-direct {v1}, Lcom/mtxny/ibms/HomeBottomFragment3;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 247
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->fragmentArrayList:Ljava/util/ArrayList;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-direct {v1}, Lcom/mtxny/ibms/HomeBottomFragment4;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 248
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->fragmentArrayList:Ljava/util/ArrayList;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment5;

    invoke-direct {v1}, Lcom/mtxny/ibms/HomeBottomFragment5;-><init>()V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 250
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    return-void
.end method

.method private InitTextView()V
    .locals 3

    const v0, 0x7f09028b

    .line 203
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView1:Landroid/widget/TextView;

    const v0, 0x7f090290

    .line 204
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView2:Landroid/widget/TextView;

    const v0, 0x7f090295

    .line 205
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView3:Landroid/widget/TextView;

    const v0, 0x7f09029b

    .line 206
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView4:Landroid/widget/TextView;

    const v0, 0x7f0902a6

    .line 207
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView5:Landroid/widget/TextView;

    .line 210
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->llBottom1:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;-><init>(Lcom/mtxny/ibms/HomeBottom;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 211
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->llBottom2:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;-><init>(Lcom/mtxny/ibms/HomeBottom;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->llBottom3:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;-><init>(Lcom/mtxny/ibms/HomeBottom;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 213
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->llBottom4:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;

    const/4 v2, 0x3

    invoke-direct {v1, p0, v2}, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;-><init>(Lcom/mtxny/ibms/HomeBottom;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->llBottom5:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2}, Lcom/mtxny/ibms/HomeBottom$MyOnClickListener;-><init>(Lcom/mtxny/ibms/HomeBottom;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private InitViewPager()V
    .locals 4

    const v0, 0x7f090369

    .line 221
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottom;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/widget/NoSlidingViewPager;

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mViewPager:Lcom/mtxny/ibms/widget/NoSlidingViewPager;

    .line 222
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragmentPagerAdapter;

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottom;->fragmentManager:Landroidx/fragment/app/FragmentManager;

    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottom;->fragmentArrayList:Ljava/util/ArrayList;

    invoke-direct {v1, v2, v3}, Lcom/mtxny/ibms/HomeBottomFragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/NoSlidingViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 225
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mViewPager:Lcom/mtxny/ibms/widget/NoSlidingViewPager;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/NoSlidingViewPager;->setOffscreenPageLimit(I)V

    .line 227
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mViewPager:Lcom/mtxny/ibms/widget/NoSlidingViewPager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/NoSlidingViewPager;->setCurrentItem(I)V

    .line 230
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom;->resetTextViewTextColor()V

    .line 231
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView1:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060069

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 232
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->ivBottom1:Landroid/widget/ImageView;

    const v1, 0x7f080118

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 233
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mViewPager:Lcom/mtxny/ibms/widget/NoSlidingViewPager;

    new-instance v1, Lcom/mtxny/ibms/transformation/ZoomOutPageTransformer;

    invoke-direct {v1}, Lcom/mtxny/ibms/transformation/ZoomOutPageTransformer;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Lcom/mtxny/ibms/widget/NoSlidingViewPager;->setPageTransformer(ZLandroidx/viewpager/widget/ViewPager$PageTransformer;)V

    .line 235
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mViewPager:Lcom/mtxny/ibms/widget/NoSlidingViewPager;

    new-instance v1, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottom$MyOnPageChangeListener;-><init>(Lcom/mtxny/ibms/HomeBottom;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/NoSlidingViewPager;->setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/HomeBottom;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom;->resetTextViewTextColor()V

    return-void
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/HomeBottom;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom;->resetOtherIconColor()V

    return-void
.end method

.method static synthetic access$1000(Lcom/mtxny/ibms/HomeBottom;)Lcom/mtxny/ibms/widget/IosDialog;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottom;->mDialog:Lcom/mtxny/ibms/widget/IosDialog;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/mtxny/ibms/HomeBottom;Lcom/mtxny/ibms/bean/VersionBean;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/HomeBottom;->download(Lcom/mtxny/ibms/bean/VersionBean;)V

    return-void
.end method

.method static synthetic access$202(Lcom/mtxny/ibms/HomeBottom;I)I
    .locals 0

    .line 64
    iput p1, p0, Lcom/mtxny/ibms/HomeBottom;->currIndex:I

    return p1
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/HomeBottom;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottom;->textView1:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/mtxny/ibms/HomeBottom;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottom;->textView2:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$500(Lcom/mtxny/ibms/HomeBottom;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottom;->textView3:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$600(Lcom/mtxny/ibms/HomeBottom;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottom;->textView4:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$700(Lcom/mtxny/ibms/HomeBottom;)Landroid/widget/TextView;
    .locals 0

    .line 64
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottom;->textView5:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$800(Lcom/mtxny/ibms/HomeBottom;)V
    .locals 0

    .line 64
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom;->cancelPermissionDialog()V

    return-void
.end method

.method static synthetic access$900(Lcom/mtxny/ibms/HomeBottom;Lcom/mtxny/ibms/bean/VersionBean;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/HomeBottom;->showUpdateDialog(Lcom/mtxny/ibms/bean/VersionBean;)V

    return-void
.end method

.method private cancelPermissionDialog()V
    .locals 1

    .line 489
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mPermissionDialog:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->cancel()V

    return-void
.end method

.method private download(Lcom/mtxny/ibms/bean/VersionBean;)V
    .locals 4

    const v0, 0x7f0f0039

    .line 569
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottom;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    .line 570
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/VersionBean;->getData()Lcom/mtxny/ibms/bean/VersionBean$DataBean;

    move-result-object v2

    invoke-virtual {v2}, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->getVersion()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    aput-object v2, v1, v3

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f0f0030

    .line 571
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottom;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f0f0038

    .line 572
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/HomeBottom;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 573
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/VersionBean;->getData()Lcom/mtxny/ibms/bean/VersionBean$DataBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->getAndroid()Ljava/lang/String;

    move-result-object p1

    .line 574
    invoke-static {p0, p1, v1, v0, v2}, Lcom/mtxny/ibms/appupdate/AppInnerDownLoder;->downLoadApk(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private initPermission()V
    .locals 3

    .line 415
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mPermissionList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 417
    :goto_0
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottom;->permissions:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    .line 418
    aget-object v1, v1, v0

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_0

    .line 419
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottom;->mPermissionList:Ljava/util/List;

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottom;->permissions:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 423
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mPermissionList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 424
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->permissions:[Ljava/lang/String;

    const/16 v1, 0x64

    invoke-static {p0, v0, v1}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    :cond_2
    return-void
.end method

.method private postPushCheck()V
    .locals 3

    .line 507
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 508
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 509
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "token"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    new-instance v1, Lcom/mtxny/ibms/HomeBottom$3;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottom$3;-><init>(Lcom/mtxny/ibms/HomeBottom;)V

    const-string v2, "https://app.mtbms.com:883/index.php/app/v1.0/push/check"

    invoke-static {v2, v0, v1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private resetOtherIconColor()V
    .locals 3

    .line 358
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView1:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f06003b

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 359
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->ivBottom1:Landroid/widget/ImageView;

    const v1, 0x7f080117

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 361
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView2:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 362
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->ivBottom2:Landroid/widget/ImageView;

    const v1, 0x7f080115

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 364
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView3:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 365
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->ivBottom3:Landroid/widget/ImageView;

    const v1, 0x7f08011d

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 367
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView4:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 368
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->ivBottom4:Landroid/widget/ImageView;

    const v1, 0x7f08011b

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 370
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView5:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 371
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->ivBottom5:Landroid/widget/ImageView;

    const v1, 0x7f080119

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private resetText()V
    .locals 2

    .line 180
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView1:Landroid/widget/TextView;

    const v1, 0x7f0f008e

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 181
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView2:Landroid/widget/TextView;

    const v1, 0x7f0f0248

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 182
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView3:Landroid/widget/TextView;

    const v1, 0x7f0f0026

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 183
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView4:Landroid/widget/TextView;

    const v1, 0x7f0f003b

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 184
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView5:Landroid/widget/TextView;

    const v1, 0x7f0f0250

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method private resetTextViewTextColor()V
    .locals 3

    .line 349
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView1:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f060068

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 350
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView2:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 351
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView3:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 352
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView4:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 353
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->textView5:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private showPermissionDialog()V
    .locals 3

    .line 463
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mPermissionDialog:Landroidx/appcompat/app/AlertDialog;

    if-nez v0, :cond_0

    .line 464
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5df2\u7981\u7528\u6743\u9650\uff0c\u8bf7\u624b\u52a8\u6388\u4e88"

    .line 465
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mtxny/ibms/HomeBottom$2;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottom$2;-><init>(Lcom/mtxny/ibms/HomeBottom;)V

    const-string v2, "\u8bbe\u7f6e"

    .line 466
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/mtxny/ibms/HomeBottom$1;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottom$1;-><init>(Lcom/mtxny/ibms/HomeBottom;)V

    const-string v2, "\u53d6\u6d88"

    .line 475
    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 482
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mPermissionDialog:Landroidx/appcompat/app/AlertDialog;

    .line 484
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mPermissionDialog:Landroidx/appcompat/app/AlertDialog;

    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method private showUpdateDialog(Lcom/mtxny/ibms/bean/VersionBean;)V
    .locals 2

    .line 579
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mDialog:Lcom/mtxny/ibms/widget/IosDialog;

    if-eqz v0, :cond_0

    return-void

    .line 582
    :cond_0
    new-instance v0, Lcom/mtxny/ibms/widget/IosDialog;

    const v1, 0x7f100217

    invoke-direct {v0, p0, v1}, Lcom/mtxny/ibms/widget/IosDialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mDialog:Lcom/mtxny/ibms/widget/IosDialog;

    const v1, 0x7f0f02ef

    .line 583
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottom;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setTv(Ljava/lang/String;)V

    .line 584
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mDialog:Lcom/mtxny/ibms/widget/IosDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setCanceledOnTouchOutside(Z)V

    .line 585
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mDialog:Lcom/mtxny/ibms/widget/IosDialog;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setCancelable(Z)V

    .line 587
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mDialog:Lcom/mtxny/ibms/widget/IosDialog;

    const v1, 0x7f0f031a

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottom;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setButton_confirm(Ljava/lang/String;)V

    .line 588
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mDialog:Lcom/mtxny/ibms/widget/IosDialog;

    new-instance v1, Lcom/mtxny/ibms/HomeBottom$5;

    invoke-direct {v1, p0, p1}, Lcom/mtxny/ibms/HomeBottom$5;-><init>(Lcom/mtxny/ibms/HomeBottom;Lcom/mtxny/ibms/bean/VersionBean;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setOnConfirmListener(Landroid/view/View$OnClickListener;)V

    .line 595
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottom;->mDialog:Lcom/mtxny/ibms/widget/IosDialog;

    invoke-virtual {p1}, Lcom/mtxny/ibms/widget/IosDialog;->show()V

    return-void
.end method


# virtual methods
.method public checkUpdate()V
    .locals 2

    .line 526
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mtxny/ibms/HomeBottom$4;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottom$4;-><init>(Lcom/mtxny/ibms/HomeBottom;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 565
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public getCurrIndex()I
    .locals 1

    .line 651
    iget v0, p0, Lcom/mtxny/ibms/HomeBottom;->currIndex:I

    return v0
.end method

.method public getFourGProductString()V
    .locals 2

    .line 605
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/mtxny/ibms/HomeBottom$6;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottom$6;-><init>(Lcom/mtxny/ibms/HomeBottom;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 646
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public getFragmentList()Ljava/util/ArrayList;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation

    .line 522
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->fragmentArrayList:Ljava/util/ArrayList;

    return-object v0
.end method

.method public isUpdateDialogShowing()Z
    .locals 1

    .line 599
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom;->mDialog:Lcom/mtxny/ibms/widget/IosDialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/widget/IosDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 189
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 116
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0045

    .line 118
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottom;->setContentView(I)V

    .line 119
    iput-object p0, p0, Lcom/mtxny/ibms/HomeBottom;->context:Landroid/content/Context;

    const-string p1, "========="

    const-string v0, "HomeBottom "

    .line 121
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    invoke-static {p0}, Lcom/mtxny/ibms/util/StatusBarUtil;->immersive(Landroid/app/Activity;)V

    const/4 p1, 0x1

    .line 124
    invoke-static {p0, p1}, Lcom/mtxny/ibms/util/StatusBarUtil;->darkMode(Landroid/app/Activity;Z)V

    .line 126
    sget-object p1, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    invoke-virtual {p1, p0}, Lcom/mtxny/ibms/BaseApplication;->addActivity(Landroid/app/Activity;)V

    .line 127
    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->switchLanguage(Landroid/content/Context;)V

    .line 128
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 129
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    .line 132
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom;->InitTextView()V

    .line 138
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom;->InitFragment()V

    .line 141
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom;->InitViewPager()V

    .line 144
    invoke-static {}, Lcom/mtxny/ibms/HomeBottomFragment2;->resetIndex()V

    .line 148
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottom;->checkUpdate()V

    .line 152
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x17

    if-lt p1, v0, :cond_0

    .line 153
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom;->initPermission()V

    .line 156
    :cond_0
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom;->postPushCheck()V

    const-string p1, "test"

    const-string v0, "-----clearCache----"

    .line 158
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    invoke-static {}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->getInstance()Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;

    move-result-object p1

    invoke-virtual {p1}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->clearCache()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 194
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onDestroy()V

    .line 195
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 379
    iget p1, p0, Lcom/mtxny/ibms/HomeBottom;->currIndex:I

    const/4 p2, 0x2

    const/4 v0, 0x1

    if-ne p1, p2, :cond_0

    .line 380
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    new-instance p2, Lcom/mtxny/ibms/bean/AlarmWebBackBean;

    invoke-direct {p2}, Lcom/mtxny/ibms/bean/AlarmWebBackBean;-><init>()V

    invoke-virtual {p1, p2}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    return v0

    .line 383
    :cond_0
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottom;->moveTaskToBack(Z)Z

    .line 385
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.MAIN"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 p2, 0x10000000

    .line 386
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string p2, "android.intent.category.HOME"

    .line 387
    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 388
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottom;->startActivity(Landroid/content/Intent;)V

    return v0

    .line 391
    :cond_1
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/FragmentActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onReceiveSynStatusEvent(Lcom/mtxny/ibms/bean/BaseResponse;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "============"

    const-string v1, "\u7edf\u4e00\u5904\u7406-200 sid\u5931\u6548\u8df3\u8f6c\u767b\u5f55"

    .line 495
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 497
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/BaseResponse;->getCode()Ljava/lang/String;

    move-result-object p1

    const-string v0, "-200"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 498
    sget-object p1, Lcom/mtxny/ibms/BaseApplication;->instance:Lcom/mtxny/ibms/BaseApplication;

    invoke-virtual {p1}, Lcom/mtxny/ibms/BaseApplication;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0f024c

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    .line 499
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->postPushUnbind()V

    .line 500
    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->logoutToLogin(Landroid/content/Context;)V

    .line 501
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    .line 437
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/FragmentActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    const/16 p2, 0x64

    if-ne p2, p1, :cond_0

    const/4 p1, 0x0

    .line 440
    :goto_0
    array-length p2, p3

    if-ge p1, p2, :cond_0

    .line 441
    aget p2, p3, p1

    const/4 v0, -0x1

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected onRestart()V
    .locals 0

    .line 164
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onRestart()V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 169
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    .line 170
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottom;->resetText()V

    return-void
.end method

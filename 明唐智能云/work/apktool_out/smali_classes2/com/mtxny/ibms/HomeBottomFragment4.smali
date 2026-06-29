.class public Lcom/mtxny/ibms/HomeBottomFragment4;
.super Lcom/mtxny/ibms/base/BaseFragment;
.source "HomeBottomFragment4.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;
    }
.end annotation


# static fields
.field private static TAG:Ljava/lang/String; = "bletest"


# instance fields
.field private adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

.field private anim:Landroid/animation/ValueAnimator;

.field private bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

.field private btn_connect:Landroid/widget/ImageView;

.field private client:Lcom/mtxny/ibms/bluetooth/ChatClient;

.field public count:I

.field private curConnectDevice:Landroid/bluetooth/BluetoothDevice;

.field private etSearch:Landroid/widget/EditText;

.field private hasConnecting:Z

.field isBleScaning:Z

.field private volatile isDiscovering:Z

.field private lv_bluetooth:Landroid/widget/ListView;

.field public mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

.field public mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

.field private receiver:Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;

.field private rl_bluetooth:Landroid/widget/FrameLayout;

.field scanCallback:Landroid/bluetooth/le/ScanCallback;

.field private searchResult:Landroid/widget/ListView;

.field public showTip:Z

.field private timer:Ljava/util/Timer;

.field private timerScan:Ljava/util/Timer;

.field private tv_discovery:Landroid/widget/TextView;

.field public twoGPro:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 32

    move-object/from16 v0, p0

    .line 89
    invoke-direct/range {p0 .. p0}, Lcom/mtxny/ibms/base/BaseFragment;-><init>()V

    .line 112
    invoke-static {}, Lcom/mtxny/ibms/bean/BmsInfo;->getInstance()Lcom/mtxny/ibms/bean/BmsInfo;

    move-result-object v1

    iput-object v1, v0, Lcom/mtxny/ibms/HomeBottomFragment4;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    const/4 v1, 0x0

    .line 114
    iput-boolean v1, v0, Lcom/mtxny/ibms/HomeBottomFragment4;->isBleScaning:Z

    const-string v2, "B101N"

    const-string v3, "B104N"

    const-string v4, "B105N"

    const-string v5, "B108N"

    const-string v6, "B109N"

    const-string v7, "B121"

    const-string v8, "B128N"

    const-string v9, "B201N"

    const-string v10, "B202N"

    const-string v11, "B203N"

    const-string v12, "B205N"

    const-string v13, "B301N"

    const-string v14, "B302N"

    const-string v15, "B303N"

    const-string v16, "B312N"

    const-string v17, "B321N"

    const-string v18, "B501N"

    const-string v19, "B506N"

    const-string v20, "B507N"

    const-string v21, "B508N"

    const-string v22, "B516N"

    const-string v23, "B518N"

    const-string v24, "B526N"

    const-string v25, "B528N"

    const-string v26, "B529N"

    const-string v27, "B530N"

    const-string v28, "B534N"

    const-string v29, "B536N"

    const-string v30, "B556N"

    const-string v31, "B558N"

    .line 363
    filled-new-array/range {v2 .. v31}, [Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/mtxny/ibms/HomeBottomFragment4;->twoGPro:[Ljava/lang/String;

    .line 476
    iput v1, v0, Lcom/mtxny/ibms/HomeBottomFragment4;->count:I

    .line 477
    iput-boolean v1, v0, Lcom/mtxny/ibms/HomeBottomFragment4;->showTip:Z

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/widget/ListView;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->searchResult:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/widget/ListView;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->lv_bluetooth:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/mtxny/ibms/HomeBottomFragment4;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->closeBlueAfter()V

    return-void
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/HomeBottomFragment4;Ljava/lang/String;)V
    .locals 0

    .line 89
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->filterSearchList(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/HomeBottomFragment4;)Z
    .locals 0

    .line 89
    iget-boolean p0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->hasConnecting:Z

    return p0
.end method

.method static synthetic access$302(Lcom/mtxny/ibms/HomeBottomFragment4;Z)Z
    .locals 0

    .line 89
    iput-boolean p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->hasConnecting:Z

    return p1
.end method

.method static synthetic access$402(Lcom/mtxny/ibms/HomeBottomFragment4;Lcom/mtxny/ibms/bluetooth/ChatClient;)Lcom/mtxny/ibms/bluetooth/ChatClient;
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->client:Lcom/mtxny/ibms/bluetooth/ChatClient;

    return-object p1
.end method

.method static synthetic access$500(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/bluetooth/BluetoothDevice;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->curConnectDevice:Landroid/bluetooth/BluetoothDevice;

    return-object p0
.end method

.method static synthetic access$502(Lcom/mtxny/ibms/HomeBottomFragment4;Landroid/bluetooth/BluetoothDevice;)Landroid/bluetooth/BluetoothDevice;
    .locals 0

    .line 89
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->curConnectDevice:Landroid/bluetooth/BluetoothDevice;

    return-object p1
.end method

.method static synthetic access$600(Lcom/mtxny/ibms/HomeBottomFragment4;Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 0

    .line 89
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment4;->deviceNameInArry(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Lcom/mtxny/ibms/HomeBottomFragment4;)Z
    .locals 0

    .line 89
    iget-boolean p0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->isDiscovering:Z

    return p0
.end method

.method static synthetic access$800(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/bluetooth/BluetoothAdapter;
    .locals 0

    .line 89
    iget-object p0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    return-object p0
.end method

.method static synthetic access$900(Lcom/mtxny/ibms/HomeBottomFragment4;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->showBtTips()V

    return-void
.end method

.method private addBroadcast()V
    .locals 3

    .line 552
    new-instance v0, Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->receiver:Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;

    .line 554
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.bluetooth.device.action.FOUND"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.device.action.BOND_STATE_CHANGED"

    .line 556
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    .line 558
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    .line 560
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.bluetooth.device.action.PAIRING_REQUEST"

    .line 562
    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 564
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->receiver:Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private closeBlueAfter()V
    .locals 2

    const-string v0, "test"

    const-string v1, "-----closeBlueAfter----"

    .line 294
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 295
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->anim:Landroid/animation/ValueAnimator;

    if-eqz v0, :cond_0

    .line 296
    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 298
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->rl_bluetooth:Landroid/widget/FrameLayout;

    const v1, 0x7f0800d8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 299
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->btn_connect:Landroid/widget/ImageView;

    const v1, 0x7f08009b

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 300
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->tv_discovery:Landroid/widget/TextView;

    const v1, 0x7f0f003e

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    .line 302
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->timer:Ljava/util/Timer;

    if-eqz v0, :cond_1

    .line 303
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    :cond_1
    const/4 v0, 0x0

    .line 304
    iput-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->isDiscovering:Z

    .line 305
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->timerScan:Ljava/util/Timer;

    if-eqz v0, :cond_2

    .line 306
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    :cond_2
    return-void
.end method

.method private delayCancel()V
    .locals 4

    .line 538
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->timer:Ljava/util/Timer;

    .line 539
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment4$7;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment4$7;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V

    const-wide/32 v2, 0x1d4c0

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method

.method private deviceNameInArry(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 3

    .line 704
    array-length v0, p2

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 707
    :goto_0
    array-length v2, p2

    if-ge v0, v2, :cond_2

    .line 708
    aget-object v2, p2, v0

    invoke-virtual {p1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v1
.end method

.method private filterSearchList(Ljava/lang/String;)V
    .locals 2

    .line 435
    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 438
    :cond_0
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->getFilterList(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 441
    new-instance v0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;-><init>(Ljava/util/ArrayList;Landroid/content/Context;)V

    .line 442
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->searchResult:Landroid/widget/ListView;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 443
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->searchResult:Landroid/widget/ListView;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;

    invoke-direct {v1, p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;Lcom/mtxny/ibms/bluetooth/BlueListAdapter;)V

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :cond_1
    return-void
.end method

.method private getFilterList(Ljava/lang/String;)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;",
            ">;"
        }
    .end annotation

    .line 449
    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 453
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 455
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    if-eqz v2, :cond_4

    const/4 v1, 0x0

    .line 456
    :goto_0
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    invoke-virtual {v2}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->getmBlueList()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 457
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    invoke-virtual {v2}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->getmBlueList()Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;

    .line 458
    invoke-virtual {v2}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v3

    if-eqz v3, :cond_2

    .line 459
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 460
    invoke-virtual {v2}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v3

    invoke-virtual {v3}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    if-eqz v3, :cond_2

    .line 463
    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 464
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    :goto_1
    return-object v0

    :cond_4
    return-object v1
.end method

.method private initAdapter()V
    .locals 5

    .line 343
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v1}, Landroid/bluetooth/BluetoothAdapter;->getBondedDevices()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 345
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/BluetoothDevice;

    .line 347
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 348
    invoke-virtual {v2}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "(B)\\d{3}[A-Z]{1}\\d{7}"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 349
    invoke-static {v2}, Lcom/mtxny/ibms/bluetooth/BluetoothUtil;->removeBond(Landroid/bluetooth/BluetoothDevice;)Z

    goto :goto_0

    .line 354
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 356
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 358
    new-instance v1, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getContext()Landroid/content/Context;

    move-result-object v2

    check-cast v0, Ljava/util/ArrayList;

    invoke-direct {v1, v2, v0}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    .line 359
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->lv_bluetooth:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 360
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->lv_bluetooth:Landroid/widget/ListView;

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    invoke-direct {v1, p0, v2}, Lcom/mtxny/ibms/HomeBottomFragment4$AdapListener;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;Lcom/mtxny/ibms/bluetooth/BlueListAdapter;)V

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method private isGPSEnable()Z
    .locals 2

    .line 230
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "location_providers_allowed"

    invoke-static {v0, v1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, "gps"

    .line 234
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private itentnWeb(Landroid/bluetooth/BluetoothDevice;)V
    .locals 3

    const/4 v0, 0x0

    .line 625
    iput-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->hasConnecting:Z

    .line 627
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Lcom/mtxny/ibms/Web;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x20000000

    .line 628
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 629
    invoke-virtual {p1}, Landroid/bluetooth/BluetoothDevice;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v1, "title"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "url"

    const-string v1, "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/BMSWrapper?isBlueTooth=true"

    .line 630
    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const p1, 0x7f0f003b

    .line 631
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-string v1, "righttitle"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 632
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private openBlueAfter()V
    .locals 2

    .line 310
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->rl_bluetooth:Landroid/widget/FrameLayout;

    const v1, 0x7f0800d9

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundResource(I)V

    .line 311
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->btn_connect:Landroid/widget/ImageView;

    const v1, 0x7f08009c

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 312
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->startAnim()V

    .line 313
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->tv_discovery:Landroid/widget/TextView;

    const v1, 0x7f0f0292

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    return-void
.end method

.method private showBtTips()V
    .locals 2

    .line 519
    iget v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->count:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->count:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_1

    .line 521
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-----showBtTips---"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->isVisible()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "test"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 522
    iget-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->showTip:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->getmBlueList()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 523
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment4$6;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/HomeBottomFragment4$6;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    const/4 v0, 0x0

    .line 530
    iput v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->count:I

    :cond_1
    return-void
.end method

.method private showGpsDialog()V
    .locals 3

    .line 242
    new-instance v0, Lcom/mtxny/ibms/widget/IosDialog;

    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x7f100217

    invoke-direct {v0, v1, v2}, Lcom/mtxny/ibms/widget/IosDialog;-><init>(Landroid/content/Context;I)V

    const-string v1, "\u8bf7\u6253\u5f00\u4f4d\u7f6e\u4fe1\u606f"

    .line 243
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setTv(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 244
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setCanceledOnTouchOutside(Z)V

    .line 245
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setCancelable(Z)V

    const v2, 0x7f0900b4

    .line 247
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/IosDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    const v2, 0x7f0900f0

    .line 248
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/IosDialog;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    const-string v1, "\u53d6\u6d88"

    .line 249
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setButton_cancel(Ljava/lang/String;)V

    const-string v1, "\u6253\u5f00"

    .line 250
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setButton_confirm(Ljava/lang/String;)V

    .line 251
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment4$3;

    invoke-direct {v1, p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment4$3;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;Lcom/mtxny/ibms/widget/IosDialog;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setOnCancelListener(Landroid/view/View$OnClickListener;)V

    .line 257
    new-instance v1, Lcom/mtxny/ibms/HomeBottomFragment4$4;

    invoke-direct {v1, p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment4$4;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;Lcom/mtxny/ibms/widget/IosDialog;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/widget/IosDialog;->setOnConfirmListener(Landroid/view/View$OnClickListener;)V

    .line 266
    invoke-virtual {v0}, Lcom/mtxny/ibms/widget/IosDialog;->show()V

    return-void
.end method

.method private startAnim()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 317
    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v0

    const-wide/16 v1, 0xbb8

    .line 318
    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->anim:Landroid/animation/ValueAnimator;

    const/4 v1, -0x1

    .line 319
    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 320
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 321
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->anim:Landroid/animation/ValueAnimator;

    new-instance v1, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$7XnDCJY5ncQVFg2ssUZL6zEi__U;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$7XnDCJY5ncQVFg2ssUZL6zEi__U;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 325
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    return-void

    :array_0
    .array-data 4
        0x0
        0x168
    .end array-data
.end method

.method private startBluetooth()V
    .locals 7

    .line 479
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/HomeBottom;

    .line 481
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/mtxny/ibms/util/CommonUtils;->isLocationEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottom;->getCurrIndex()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 482
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-string v1, "\u8bf7\u6253\u5f00\u4f4d\u7f6e\u4fe1\u606f"

    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    .line 485
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->isDiscovering()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 486
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    .line 488
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    if-eqz v0, :cond_2

    .line 489
    invoke-virtual {v0}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->clearList()V

    :cond_2
    const-string v0, "bletest"

    const-string v1, "--startBluetooth--"

    .line 491
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 492
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleDestory()V

    .line 494
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->startDiscovery()Z

    const/4 v0, 0x1

    .line 495
    iput-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->isDiscovering:Z

    const/4 v0, 0x0

    .line 496
    iput-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->hasConnecting:Z

    .line 498
    new-instance v0, Lcom/mtxny/ibms/bluetooth/SocketThread;

    invoke-direct {v0}, Lcom/mtxny/ibms/bluetooth/SocketThread;-><init>()V

    invoke-virtual {v0}, Lcom/mtxny/ibms/bluetooth/SocketThread;->start()V

    .line 499
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->startBleScan()V

    .line 500
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->delayCancel()V

    .line 502
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->timerScan:Ljava/util/Timer;

    .line 503
    new-instance v2, Lcom/mtxny/ibms/HomeBottomFragment4$5;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/HomeBottomFragment4$5;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x2710

    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method private syncSetStatus(I)V
    .locals 2

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 685
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->getString(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 686
    :goto_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->curConnectDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v1, p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->updateConnectState(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    .line 687
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->searchResult:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 688
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->searchResult:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    .line 689
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->curConnectDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {v0, v1, p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->updateConnectState(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    :cond_1
    return-void
.end method


# virtual methods
.method public Init()V
    .locals 3

    .line 330
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    if-nez v0, :cond_0

    .line 332
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "\u672c\u8bbe\u5907\u6ca1\u6709\u84dd\u7259\u6a21\u5757"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 335
    :cond_0
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->initAdapter()V

    return-void
.end method

.method public addAdapDevice(Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;)V
    .locals 1

    .line 429
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter$BlueToothWapper;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->add(Landroid/bluetooth/BluetoothDevice;)V

    .line 431
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->etSearch:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->filterSearchList(Ljava/lang/String;)V

    return-void
.end method

.method public clearList()V
    .locals 1

    .line 283
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    if-eqz v0, :cond_0

    .line 284
    invoke-virtual {v0}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->clearList()V

    .line 286
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->searchResult:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 287
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->searchResult:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    .line 288
    invoke-virtual {v0}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->clearList()V

    :cond_1
    return-void
.end method

.method public connect(Landroid/bluetooth/BluetoothDevice;)V
    .locals 1

    .line 601
    new-instance v0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$J7nPNpI97UshzQSPvcjLUkg1eCE;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$J7nPNpI97UshzQSPvcjLUkg1eCE;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;Landroid/bluetooth/BluetoothDevice;)V

    invoke-static {p1, v0}, Lcom/mtxny/ibms/bluetooth/SocketThread;->getClient(Landroid/bluetooth/BluetoothDevice;Lcom/mtxny/ibms/bluetooth/SocketThread$CallObj;)V

    return-void
.end method

.method public display()V
    .locals 1

    .line 270
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/bluetooth/BluetoothUtil;->getBlueToothStatus(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 271
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->openBlueAfter()V

    .line 272
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->Init()V

    const/4 v0, 0x0

    .line 273
    iput v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->count:I

    .line 274
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->startBluetooth()V

    goto :goto_0

    .line 277
    :cond_0
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->closeBlueAfter()V

    :goto_0
    return-void
.end method

.method public synthetic lambda$connect$3$HomeBottomFragment4(Landroid/bluetooth/BluetoothDevice;)V
    .locals 3

    .line 605
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/bluetooth/BluetoothUtil;->getBlueToothStatus(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 606
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->client:Lcom/mtxny/ibms/bluetooth/ChatClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/mtxny/ibms/bluetooth/ChatClient;->getDevice()Landroid/bluetooth/BluetoothDevice;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 607
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    const v1, 0x7f0f0054

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment4;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->updateConnectState(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    .line 608
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->searchResult:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 609
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->searchResult:Landroid/widget/ListView;

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    .line 610
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment4;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->updateConnectState(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    .line 612
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->client:Lcom/mtxny/ibms/bluetooth/ChatClient;

    invoke-static {v0}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil;->getInstance(Lcom/mtxny/ibms/bluetooth/ChatClient;)Lcom/mtxny/ibms/util/BlueBaseCommandUtil;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil;->init()V

    .line 613
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->itentnWeb(Landroid/bluetooth/BluetoothDevice;)V

    goto :goto_0

    :cond_1
    const v0, 0x7f0f0053

    .line 615
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->upldateCnnectionStateInfo(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V

    const/4 p1, 0x0

    .line 616
    iput-boolean p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->hasConnecting:Z

    :cond_2
    :goto_0
    return-void
.end method

.method public synthetic lambda$connect$4$HomeBottomFragment4(Landroid/bluetooth/BluetoothDevice;Ljava/lang/Object;)V
    .locals 3

    .line 602
    check-cast p2, Lcom/mtxny/ibms/bluetooth/ChatClient;

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->client:Lcom/mtxny/ibms/bluetooth/ChatClient;

    .line 603
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->rl_bluetooth:Landroid/widget/FrameLayout;

    new-instance v0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$764qKbolyaM7UadZc8k2J3ItuV4;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$764qKbolyaM7UadZc8k2J3ItuV4;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;Landroid/bluetooth/BluetoothDevice;)V

    const-wide/16 v1, 0xc8

    invoke-virtual {p2, v0, v1, v2}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public synthetic lambda$onViewCreated$0$HomeBottomFragment4(Landroid/view/View;)V
    .locals 1

    .line 196
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/bluetooth/BluetoothUtil;->getBlueToothStatus(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 197
    iget-boolean p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->isDiscovering:Z

    if-eqz p1, :cond_0

    .line 199
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->bluetoothAdapter:Landroid/bluetooth/BluetoothAdapter;

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothAdapter;->cancelDiscovery()Z

    .line 200
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->closeBlueAfter()V

    .line 201
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->stopBleScan()V

    goto :goto_0

    .line 203
    :cond_0
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->initAdapter()V

    .line 204
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->openBlueAfter()V

    const/4 p1, 0x0

    .line 205
    iput p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->count:I

    .line 206
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->startBluetooth()V

    goto :goto_0

    .line 210
    :cond_1
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/mtxny/ibms/bluetooth/BluetoothUtil;->setBlueToothStatus(Landroid/content/Context;Z)V

    :goto_0
    return-void
.end method

.method public synthetic lambda$onViewCreated$1$HomeBottomFragment4(Landroid/view/MotionEvent;)V
    .locals 3

    .line 215
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    .line 216
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    float-to-int p1, p1

    .line 217
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 218
    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->etSearch:Landroid/widget/EditText;

    invoke-virtual {v2, v1}, Landroid/widget/EditText;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    .line 219
    invoke-virtual {v1, v0, p1}, Landroid/graphics/Rect;->contains(II)Z

    move-result p1

    if-nez p1, :cond_0

    .line 220
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->etSearch:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->clearFocus()V

    :cond_0
    return-void
.end method

.method public synthetic lambda$startAnim$2$HomeBottomFragment4(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 322
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 323
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->rl_bluetooth:Landroid/widget/FrameLayout;

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setRotation(F)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 118
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 124
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-static {p3}, Lcom/mtxny/ibms/util/CommonUtils;->switchLanguage(Landroid/content/Context;)V

    const p3, 0x7f0c004a

    const/4 v0, 0x0

    .line 125
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 126
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p2

    invoke-virtual {p2, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 570
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onDestroy()V

    const-string v0, "bttest"

    const-string v1, "----fragment4  onDestroy-----"

    .line 571
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 572
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 573
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->receiver:Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;

    if-eqz v0, :cond_0

    .line 575
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->receiver:Lcom/mtxny/ibms/bluetooth/BluetoothReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 578
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->timer:Ljava/util/Timer;

    if-eqz v0, :cond_1

    .line 579
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    :cond_1
    const/4 v0, 0x0

    .line 580
    iput-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->isDiscovering:Z

    .line 581
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->timerScan:Ljava/util/Timer;

    if-eqz v0, :cond_2

    .line 582
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    :cond_2
    return-void
.end method

.method public onResume()V
    .locals 3

    .line 659
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onResume()V

    const-string v0, "bletest"

    const-string v1, "-----onResume---"

    .line 660
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 661
    iget-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->isDiscovering:Z

    if-eqz v0, :cond_0

    .line 662
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->startBleScan()V

    :cond_0
    const/4 v0, 0x0

    const-string v1, "blueFlush"

    .line 665
    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->getBoolean(Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 667
    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitBoolean(Ljava/lang/String;Z)V

    .line 668
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->curConnectDevice:Landroid/bluetooth/BluetoothDevice;

    if-eqz v0, :cond_3

    .line 669
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->client:Lcom/mtxny/ibms/bluetooth/ChatClient;

    const/4 v1, -0x1

    if-eqz v0, :cond_2

    .line 670
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onResume: ==="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->client:Lcom/mtxny/ibms/bluetooth/ChatClient;

    invoke-virtual {v2}, Lcom/mtxny/ibms/bluetooth/ChatClient;->isConnected()Z

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "test"

    invoke-static {v2, v0}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 671
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->client:Lcom/mtxny/ibms/bluetooth/ChatClient;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bluetooth/ChatClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f0f0054

    .line 672
    invoke-direct {p0, v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->syncSetStatus(I)V

    goto :goto_0

    .line 674
    :cond_1
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment4;->syncSetStatus(I)V

    goto :goto_0

    .line 678
    :cond_2
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/HomeBottomFragment4;->syncSetStatus(I)V

    :cond_3
    :goto_0
    return-void
.end method

.method public onStop()V
    .locals 2

    .line 647
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseFragment;->onStop()V

    .line 648
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "-----onStop---"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-boolean v1, v1, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleConnecting:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bletest"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 649
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleConnecting:Z

    .line 650
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->stopBleScan()V

    return-void
.end method

.method public onUpdateBtStateEvent(Lcom/mtxny/ibms/bean/UpdateBtStateEventBean;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    .line 587
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "---UpdateBtStateEventBean-----"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/mtxny/ibms/bean/UpdateBtStateEventBean;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "bletest"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 588
    iget p1, p1, Lcom/mtxny/ibms/bean/UpdateBtStateEventBean;->what:I

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const p1, 0x7f0f0053

    .line 593
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-object v0, v0, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleConnectDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p0, p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->upldateCnnectionStateInfo(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V

    .line 594
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleDestory()V

    goto :goto_0

    :cond_1
    const p1, 0x7f0f0054

    .line 590
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    iget-object v0, v0, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleConnectDevice:Landroid/bluetooth/BluetoothDevice;

    invoke-virtual {p0, p1, v0}, Lcom/mtxny/ibms/HomeBottomFragment4;->upldateCnnectionStateInfo(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V

    :goto_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    .line 132
    invoke-super {p0, p1, p2}, Lcom/mtxny/ibms/base/BaseFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    const p2, 0x7f090232

    .line 133
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->rl_bluetooth:Landroid/widget/FrameLayout;

    const p2, 0x7f0900d2

    .line 134
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->tv_discovery:Landroid/widget/TextView;

    const p2, 0x7f0901c3

    .line 135
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->lv_bluetooth:Landroid/widget/ListView;

    const p2, 0x7f0900b5

    .line 136
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageView;

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->btn_connect:Landroid/widget/ImageView;

    const p2, 0x7f090249

    .line 137
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ListView;

    iput-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->searchResult:Landroid/widget/ListView;

    const p2, 0x7f0901c5

    .line 138
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/mtxny/ibms/widget/DispatchLinearLayout;

    .line 140
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/bluetooth/BleUtil;->getInstance(Landroid/content/Context;)Lcom/mtxny/ibms/bluetooth/BleUtil;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    .line 141
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment4$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment4$1;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V

    iput-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->scanCallback:Landroid/bluetooth/le/ScanCallback;

    const v0, 0x7f090107

    .line 162
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->etSearch:Landroid/widget/EditText;

    .line 163
    new-instance v0, Lcom/mtxny/ibms/HomeBottomFragment4$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/HomeBottomFragment4$2;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 189
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->display()V

    .line 190
    invoke-direct {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->addBroadcast()V

    .line 195
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->rl_bluetooth:Landroid/widget/FrameLayout;

    new-instance v0, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$AUkggqWsDO5wzNz9YeHvHA68hsc;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$AUkggqWsDO5wzNz9YeHvHA68hsc;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 214
    new-instance p1, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$ZdUHWhoNXwjj4FFbmoy6QYVaCeQ;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/-$$Lambda$HomeBottomFragment4$ZdUHWhoNXwjj4FFbmoy6QYVaCeQ;-><init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V

    invoke-virtual {p2, p1}, Lcom/mtxny/ibms/widget/DispatchLinearLayout;->addDispatchTouchListener(Lcom/mtxny/ibms/widget/DispatchLinearLayout$DispatchTouchListener;)V

    return-void
.end method

.method public setUserVisibleHint(Z)V
    .locals 1

    .line 719
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseFragment;->setUserVisibleHint(Z)V

    .line 720
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->getUserVisibleHint()Z

    move-result p1

    const-string v0, "test"

    if-eqz p1, :cond_0

    const-string p1, "fragment4-------true"

    .line 721
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 722
    iput-boolean p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->showTip:Z

    .line 723
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->startBleScan()V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 725
    iput-boolean p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->showTip:Z

    .line 726
    invoke-virtual {p0}, Lcom/mtxny/ibms/HomeBottomFragment4;->stopBleScan()V

    const-string p1, "fragment4-------false"

    .line 727
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public startBleScan()V
    .locals 4

    .line 732
    iget-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->isBleScaning:Z

    const-string v1, "bletest"

    if-nez v0, :cond_0

    const-string v0, "----startBleScan----"

    .line 733
    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 734
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    .line 736
    new-instance v1, Landroid/bluetooth/le/ScanSettings$Builder;

    invoke-direct {v1}, Landroid/bluetooth/le/ScanSettings$Builder;-><init>()V

    const/4 v2, 0x2

    .line 737
    invoke-virtual {v1, v2}, Landroid/bluetooth/le/ScanSettings$Builder;->setScanMode(I)Landroid/bluetooth/le/ScanSettings$Builder;

    move-result-object v1

    .line 738
    invoke-virtual {v1}, Landroid/bluetooth/le/ScanSettings$Builder;->build()Landroid/bluetooth/le/ScanSettings;

    move-result-object v1

    if-eqz v0, :cond_1

    const/4 v2, 0x0

    .line 741
    iget-object v3, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->scanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v0, v2, v1, v3}, Landroid/bluetooth/le/BluetoothLeScanner;->startScan(Ljava/util/List;Landroid/bluetooth/le/ScanSettings;Landroid/bluetooth/le/ScanCallback;)V

    const/4 v0, 0x1

    .line 742
    iput-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->isBleScaning:Z

    goto :goto_0

    :cond_0
    const-string v0, "----startBleScan   fail----"

    .line 745
    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public stopBleScan()V
    .locals 2

    const-string v0, "bletest"

    const-string v1, "----stopBleScan----"

    .line 749
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 750
    invoke-static {}, Landroid/bluetooth/BluetoothAdapter;->getDefaultAdapter()Landroid/bluetooth/BluetoothAdapter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/bluetooth/BluetoothAdapter;->getBluetoothLeScanner()Landroid/bluetooth/le/BluetoothLeScanner;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 752
    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->scanCallback:Landroid/bluetooth/le/ScanCallback;

    invoke-virtual {v0, v1}, Landroid/bluetooth/le/BluetoothLeScanner;->stopScan(Landroid/bluetooth/le/ScanCallback;)V

    const/4 v0, 0x0

    .line 753
    iput-boolean v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->isBleScaning:Z

    :cond_0
    return-void
.end method

.method public upldateCnnectionStateInfo(Ljava/lang/String;Landroid/bluetooth/BluetoothDevice;)V
    .locals 1

    .line 700
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment4;->adapter:Lcom/mtxny/ibms/bluetooth/BlueListAdapter;

    invoke-virtual {v0, p2, p1}, Lcom/mtxny/ibms/bluetooth/BlueListAdapter;->updateSingleConnectState(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    return-void
.end method

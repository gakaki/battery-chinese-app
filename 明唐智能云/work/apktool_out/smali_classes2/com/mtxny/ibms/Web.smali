.class public Lcom/mtxny/ibms/Web;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "Web.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/Web$CallBack;
    }
.end annotation


# static fields
.field private static final CMD_READ_PARA:Ljava/lang/String; = "PARAREAD"

.field private static final CMD_READ_STATE:Ljava/lang/String; = "STATEREAD"

.field public static final METHOD_PROFIX:Ljava/lang/String; = "javascript:"


# instance fields
.field private bleFlag:Z

.field public fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

.field private h5MethodNameCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private hasLoadDevicePermission:Z

.field private html:Ljava/lang/String;

.field private locations:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "[B>;"
        }
    .end annotation
.end field

.field public mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

.field public mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

.field private mIosDialog:Lcom/mtxny/ibms/widget/IosDialog;

.field private mlocationClient:Lcom/amap/api/location/AMapLocationClient;

.field private pluseTask:Ljava/util/TimerTask;

.field private pluseTimer:Ljava/util/Timer;

.field progressBar:Landroid/widget/ProgressBar;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f09020e
    .end annotation
.end field

.field qsTitleNavi:Lcom/mtxny/ibms/widget/QSTitleNavigationView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090213
    .end annotation
.end field

.field private rightTitle:Ljava/lang/String;

.field private ruleUrl:Ljava/lang/String;

.field private timerCount:I

.field private title:Ljava/lang/String;

.field private uploadTimer:Ljava/util/Timer;

.field private uploadTimerTask:Ljava/util/TimerTask;

.field private url:Ljava/lang/String;

.field webview:Landroid/webkit/WebView;
    .annotation runtime Lbutterknife/BindView;
        value = 0x7f090372
    .end annotation
.end field

.field private zDialog:Lcom/zyao89/view/zloading/ZLoadingDialog;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 90
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    const-string v0, ""

    .line 103
    iput-object v0, p0, Lcom/mtxny/ibms/Web;->rightTitle:Ljava/lang/String;

    const/4 v0, 0x0

    .line 104
    iput-boolean v0, p0, Lcom/mtxny/ibms/Web;->bleFlag:Z

    const/4 v1, 0x0

    .line 105
    iput-object v1, p0, Lcom/mtxny/ibms/Web;->zDialog:Lcom/zyao89/view/zloading/ZLoadingDialog;

    .line 142
    iput-object v1, p0, Lcom/mtxny/ibms/Web;->mIosDialog:Lcom/mtxny/ibms/widget/IosDialog;

    .line 686
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Lcom/mtxny/ibms/Web;->h5MethodNameCache:Ljava/util/Map;

    .line 720
    invoke-static {}, Lcom/mtxny/ibms/bluetooth/BleUtil;->getInstance()Lcom/mtxny/ibms/bluetooth/BleUtil;

    move-result-object v2

    iput-object v2, p0, Lcom/mtxny/ibms/Web;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    .line 781
    invoke-static {}, Lcom/mtxny/ibms/bean/BmsInfo;->getInstance()Lcom/mtxny/ibms/bean/BmsInfo;

    move-result-object v2

    iput-object v2, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    .line 917
    iput-object v1, p0, Lcom/mtxny/ibms/Web;->uploadTimer:Ljava/util/Timer;

    .line 918
    iput-object v1, p0, Lcom/mtxny/ibms/Web;->uploadTimerTask:Ljava/util/TimerTask;

    .line 919
    iput v0, p0, Lcom/mtxny/ibms/Web;->timerCount:I

    .line 996
    iput-object v1, p0, Lcom/mtxny/ibms/Web;->pluseTimer:Ljava/util/Timer;

    .line 997
    iput-object v1, p0, Lcom/mtxny/ibms/Web;->pluseTask:Ljava/util/TimerTask;

    .line 1132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->locations:Ljava/util/ArrayList;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->noPermissionDialog()V

    return-void
.end method

.method static synthetic access$1000(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->sendBmsAddinfo()V

    return-void
.end method

.method static synthetic access$102(Lcom/mtxny/ibms/Web;Z)Z
    .locals 0

    .line 90
    iput-boolean p1, p0, Lcom/mtxny/ibms/Web;->hasLoadDevicePermission:Z

    return p1
.end method

.method static synthetic access$1100(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->sendBmsLocate()V

    return-void
.end method

.method static synthetic access$1200(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->sendBmsInfoE9()V

    return-void
.end method

.method static synthetic access$1300(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->sendBmsInfoEE()V

    return-void
.end method

.method static synthetic access$1400(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->sendPulse()V

    return-void
.end method

.method static synthetic access$1500(Lcom/mtxny/ibms/Web;Lcom/amap/api/location/AMapLocation;Z)V
    .locals 0

    .line 90
    invoke-direct {p0, p1, p2}, Lcom/mtxny/ibms/Web;->reportMapLocation(Lcom/amap/api/location/AMapLocation;Z)V

    return-void
.end method

.method static synthetic access$1600(Lcom/mtxny/ibms/Web;)Lcom/amap/api/location/AMapLocationClient;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/mtxny/ibms/Web;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    return-object p0
.end method

.method static synthetic access$200(Lcom/mtxny/ibms/Web;)Z
    .locals 0

    .line 90
    iget-boolean p0, p0, Lcom/mtxny/ibms/Web;->bleFlag:Z

    return p0
.end method

.method static synthetic access$300(Lcom/mtxny/ibms/Web;Landroid/net/Uri;)Z
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/Web;->parseParm(Landroid/net/Uri;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$400(Lcom/mtxny/ibms/Web;)Lcom/zyao89/view/zloading/ZLoadingDialog;
    .locals 0

    .line 90
    iget-object p0, p0, Lcom/mtxny/ibms/Web;->zDialog:Lcom/zyao89/view/zloading/ZLoadingDialog;

    return-object p0
.end method

.method static synthetic access$500(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->sendRegister()V

    return-void
.end method

.method static synthetic access$600(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->pluseTimerStop()V

    return-void
.end method

.method static synthetic access$700(Lcom/mtxny/ibms/Web;[B)V
    .locals 0

    .line 90
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/Web;->onReadResponse([B)V

    return-void
.end method

.method static synthetic access$800(Lcom/mtxny/ibms/Web;)I
    .locals 0

    .line 90
    iget p0, p0, Lcom/mtxny/ibms/Web;->timerCount:I

    return p0
.end method

.method static synthetic access$802(Lcom/mtxny/ibms/Web;I)I
    .locals 0

    .line 90
    iput p1, p0, Lcom/mtxny/ibms/Web;->timerCount:I

    return p1
.end method

.method static synthetic access$808(Lcom/mtxny/ibms/Web;)I
    .locals 2

    .line 90
    iget v0, p0, Lcom/mtxny/ibms/Web;->timerCount:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/mtxny/ibms/Web;->timerCount:I

    return v0
.end method

.method static synthetic access$900(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 90
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->sendBmsVerno()V

    return-void
.end method

.method private bleInitDeviceListener()V
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    if-eqz v0, :cond_0

    .line 147
    new-instance v1, Lcom/mtxny/ibms/-$$Lambda$Web$PQ-0KBRZQKlQFnDWLgpTb_GEyB4;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/-$$Lambda$Web$PQ-0KBRZQKlQFnDWLgpTb_GEyB4;-><init>(Lcom/mtxny/ibms/Web;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->setListener(Lcom/mtxny/ibms/bluetooth/BleUtil$GetMase;)V

    :cond_0
    return-void
.end method

.method private getDeviceId(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, "E1"

    .line 252
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "D1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    const/4 v0, 0x2

    .line 253
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 254
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    const/4 v1, 0x0

    const/4 v2, 0x4

    .line 255
    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x6

    .line 256
    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x10

    invoke-static {v2, v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v3

    .line 257
    invoke-virtual {p1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const-string v4, "003A"

    .line 259
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 260
    invoke-static {v3}, Lcom/mtxny/ibms/util/StringUtil;->hexStr2Str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 263
    :cond_1
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const-string p1, ""

    return-object p1
.end method

.method private initDeviceListener()V
    .locals 2

    .line 183
    invoke-static {}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil;->getInstance()Lcom/mtxny/ibms/util/BlueBaseCommandUtil;

    move-result-object v0

    new-instance v1, Lcom/mtxny/ibms/-$$Lambda$Web$FUY-5ln4Hdxghcq3ddXIHm3hepM;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/-$$Lambda$Web$FUY-5ln4Hdxghcq3ddXIHm3hepM;-><init>(Lcom/mtxny/ibms/Web;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil;->setListener(Lcom/mtxny/ibms/bluetooth/ChatClient$GetMase;)V

    return-void
.end method

.method private initFastSocketClient()V
    .locals 2

    .line 807
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    new-instance v1, Lcom/mtxny/ibms/Web$4;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Web$4;-><init>(Lcom/mtxny/ibms/Web;)V

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->setOnSocketClientCallBackList(Lcom/mtxny/ibms/fastsocketclient/OnSocketClientCallBackList;)V

    return-void
.end method

.method static synthetic lambda$callJs$5(Lcom/mtxny/ibms/Web$CallBack;Ljava/lang/String;)V
    .locals 2

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "callJs: \u56de\u8c03\u7ed3\u679c"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "btlog_param"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p0, :cond_0

    .line 333
    invoke-interface {p0, p1}, Lcom/mtxny/ibms/Web$CallBack;->result(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private loadDEviceList(Ljava/lang/String;)V
    .locals 3

    .line 272
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "0"

    const-string v2, "status"

    .line 273
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "device_ion"

    .line 274
    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "page"

    .line 275
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "limit"

    const-string v1, "10"

    .line 276
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCommonParams()Ljava/util/Map;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 279
    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getToken(Ljava/util/Map;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "token"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    new-instance p1, Lcom/mtxny/ibms/Web$1;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/Web$1;-><init>(Lcom/mtxny/ibms/Web;)V

    const-string v1, "https://app.mtbms.com:883/index.php/app/v1.0/applist/getListExt"

    invoke-static {v1, v0, p1}, Lcom/mtxny/ibms/okhttp/OkhttpUtil;->okHttpPost(Ljava/lang/String;Ljava/util/Map;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V

    return-void
.end method

.method private noPermissionDialog()V
    .locals 4

    .line 302
    iget-boolean v0, p0, Lcom/mtxny/ibms/Web;->hasLoadDevicePermission:Z

    if-eqz v0, :cond_0

    return-void

    .line 304
    :cond_0
    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 305
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    const v2, 0x7f0c0068

    const/4 v3, 0x0

    .line 306
    invoke-static {p0, v2, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 307
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 308
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    const v1, 0x7f0901d0

    .line 309
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0f025e

    .line 310
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/Web;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f09027b

    .line 311
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/mtxny/ibms/-$$Lambda$Web$_ejicJE_X0TKtADX2JqTMSilPh8;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/-$$Lambda$Web$_ejicJE_X0TKtADX2JqTMSilPh8;-><init>(Lcom/mtxny/ibms/Web;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private onReadResponse([B)V
    .locals 7

    const-string v0, "nettest"

    const-string v1, "----onReadResponse---"

    .line 852
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 853
    invoke-static {p1}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->check808Data([B)[B

    move-result-object p1

    if-eqz p1, :cond_5

    .line 855
    invoke-static {p1}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->resolve808([B)Lcom/mtxny/ibms/jt808/bean/JTT808Bean;

    move-result-object v1

    .line 857
    invoke-virtual {v1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getMsgBodyAttributes()I

    move-result v2

    .line 860
    invoke-virtual {v1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getMsgId()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x4

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string v3, "----8900---"

    .line 894
    invoke-static {v0, v3}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    and-int/lit16 v0, v2, 0x2000

    if-lez v0, :cond_0

    .line 896
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getSocketHeadLength()I

    move-result v0

    and-int/lit8 v2, v2, 0x3f

    invoke-static {p1, v0, v2}, Lcom/mtxny/ibms/util/ByteUtil;->subBytes([BII)[B

    move-result-object p1

    goto :goto_0

    .line 898
    :cond_0
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getSocketHeadLength()I

    move-result v0

    sub-int/2addr v0, v6

    and-int/lit8 v2, v2, 0x3f

    invoke-static {p1, v0, v2}, Lcom/mtxny/ibms/util/ByteUtil;->subBytes([BII)[B

    move-result-object p1

    .line 899
    :goto_0
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/Web;->parseResponseData([B)V

    .line 900
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/Web;->sendCommonRsp(Lcom/mtxny/ibms/jt808/bean/JTT808Bean;)V

    goto/16 :goto_2

    :sswitch_1
    const-string v3, "----8300---"

    .line 903
    invoke-static {v0, v3}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    and-int/lit16 v0, v2, 0x2000

    if-lez v0, :cond_1

    .line 905
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getSocketHeadLength()I

    move-result v0

    and-int/lit8 v2, v2, 0x3f

    invoke-static {p1, v0, v2}, Lcom/mtxny/ibms/util/ByteUtil;->subBytes([BII)[B

    move-result-object p1

    goto :goto_1

    .line 907
    :cond_1
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getSocketHeadLength()I

    move-result v0

    sub-int/2addr v0, v6

    and-int/lit8 v2, v2, 0x3f

    invoke-static {p1, v0, v2}, Lcom/mtxny/ibms/util/ByteUtil;->subBytes([BII)[B

    move-result-object p1

    :goto_1
    const-string v0, "updateNetLog"

    const-string v2, "recvTextCmd"

    .line 908
    invoke-virtual {p0, v0, v2, v4}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    .line 909
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/Web;->sendTextCmd([B)V

    .line 910
    invoke-direct {p0, v1}, Lcom/mtxny/ibms/Web;->sendCommonRsp(Lcom/mtxny/ibms/jt808/bean/JTT808Bean;)V

    goto :goto_2

    :sswitch_2
    const-string p1, "----8100---"

    .line 862
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 863
    invoke-virtual {v1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getReplyResult()I

    move-result p1

    if-nez p1, :cond_2

    .line 865
    invoke-virtual {v1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getAuthenticationCode()[B

    move-result-object p1

    .line 866
    invoke-static {p1}, Lcom/mtxny/ibms/util/HexUtil;->byte2HexStrNoSpace([B)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->setJT808AuthCode(Ljava/lang/String;)V

    .line 867
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->sendAuthCode()V

    .line 868
    invoke-virtual {p0, v5}, Lcom/mtxny/ibms/Web;->startAutoUpload(Z)V

    .line 869
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->pluseTimerStart()V

    const-string p1, "updateH5NetState"

    const-string v0, "connected"

    .line 870
    invoke-virtual {p0, p1, v0, v4}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    goto :goto_2

    .line 873
    :cond_2
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->sendRegister()V

    goto :goto_2

    :sswitch_3
    const-string p1, "----8001---"

    .line 877
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 878
    invoke-virtual {v1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getReplyResult()I

    move-result p1

    if-nez p1, :cond_3

    .line 879
    invoke-virtual {v1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getReturnMsgId()I

    goto :goto_2

    .line 887
    :cond_3
    invoke-virtual {v1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getReplyResult()I

    move-result p1

    if-ne p1, v5, :cond_4

    goto :goto_2

    .line 889
    :cond_4
    invoke-virtual {v1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getReplyResult()I

    move-result p1

    :cond_5
    :goto_2
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x8001 -> :sswitch_3
        0x8100 -> :sswitch_2
        0x8300 -> :sswitch_1
        0x8900 -> :sswitch_0
    .end sparse-switch
.end method

.method private parseParm(Landroid/net/Uri;)Z
    .locals 7

    .line 579
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "js"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 581
    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    .line 582
    invoke-virtual {p1}, Landroid/net/Uri;->getQueryParameterNames()Ljava/util/Set;

    move-result-object v1

    .line 586
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 588
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, "btlog_parseParm"

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 589
    invoke-virtual {p1, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 590
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "key= "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " : value= "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const-string p1, "======================================="

    .line 592
    invoke-static {v4, p1}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "btConnectNet"

    .line 594
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    .line 595
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->connectNet()V

    return v1

    .line 600
    :cond_1
    :try_start_0
    invoke-virtual {p0, v0, v2}, Lcom/mtxny/ibms/Web;->callNative(Ljava/lang/String;Ljava/util/HashMap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 603
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return v1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method private parseResponseData([B)V
    .locals 4

    .line 1257
    invoke-static {p1}, Lcom/mtxny/ibms/util/HexUtil;->byte2HexStr([B)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x5

    .line 1258
    aget-byte v1, p1, v1

    const/4 v2, 0x6

    aget-byte v2, p1, v2

    invoke-static {v1, v2}, Lcom/mtxny/ibms/util/ByteUtil;->twoBytes2IntSigned(BB)I

    move-result v1

    const/4 v2, 0x7

    .line 1259
    invoke-static {p1, v2, v1}, Lcom/mtxny/ibms/util/ByteUtil;->subBytes([BII)[B

    move-result-object p1

    const-string v1, "D2"

    .line 1261
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const-string v2, "settingread"

    if-eqz v1, :cond_3

    const-string v1, "E2"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "DA"

    .line 1272
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const-string v3, "PARAREAD"

    if-nez v1, :cond_2

    .line 1273
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    const-string v1, "STATEREAD"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "stateread"

    .line 1275
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Web;->sendMsg(Ljava/lang/String;)V

    goto :goto_1

    .line 1276
    :cond_1
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1278
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/Web;->sendMsg(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    const-string v1, "DB"

    .line 1280
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_4

    .line 1281
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 1282
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/Web;->sendMsg(Ljava/lang/String;)V

    goto :goto_1

    .line 1263
    :cond_3
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "settingset"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/mtxny/ibms/util/HexUtil;->ByteToString([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Web;->sendMsg(Ljava/lang/String;)V

    const/4 p1, 0x0

    const-string v0, "updateNetLog"

    const-string v1, "recvSetSetting"

    .line 1264
    invoke-virtual {p0, v0, v1, p1}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    const-wide/16 v0, 0x12c

    .line 1267
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    .line 1268
    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/Web;->sendMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 1270
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_4
    :goto_1
    return-void
.end method

.method private pluseTimerStart()V
    .locals 7

    .line 1000
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->pluseTimer:Ljava/util/Timer;

    if-nez v0, :cond_0

    .line 1001
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->pluseTimer:Ljava/util/Timer;

    .line 1003
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->pluseTask:Ljava/util/TimerTask;

    if-nez v0, :cond_1

    .line 1004
    new-instance v0, Lcom/mtxny/ibms/Web$6;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Web$6;-><init>(Lcom/mtxny/ibms/Web;)V

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->pluseTask:Ljava/util/TimerTask;

    .line 1013
    :cond_1
    iget-object v1, p0, Lcom/mtxny/ibms/Web;->pluseTimer:Ljava/util/Timer;

    iget-object v2, p0, Lcom/mtxny/ibms/Web;->pluseTask:Ljava/util/TimerTask;

    const-wide/16 v3, 0xbb8

    const-wide/32 v5, 0x1d4c0

    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    const-string v0, "nettest"

    const-string v1, "-----pluseTimerStart---"

    .line 1014
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private pluseTimerStop()V
    .locals 2

    .line 1018
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->pluseTimer:Ljava/util/Timer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 1019
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 1020
    iput-object v1, p0, Lcom/mtxny/ibms/Web;->pluseTimer:Ljava/util/Timer;

    .line 1022
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->pluseTask:Ljava/util/TimerTask;

    if-eqz v0, :cond_1

    .line 1023
    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    .line 1024
    iput-object v1, p0, Lcom/mtxny/ibms/Web;->pluseTask:Ljava/util/TimerTask;

    :cond_1
    return-void
.end method

.method private reportMapLocation(Lcom/amap/api/location/AMapLocation;Z)V
    .locals 13

    if-eqz p1, :cond_2

    .line 1184
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    if-nez v0, :cond_1

    .line 1185
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yy-MM-dd-HH-mm-ss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    .line 1186
    new-instance v1, Ljava/util/Date;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    .line 1189
    new-instance v2, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    invoke-direct {v2}, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;-><init>()V

    .line 1190
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLatitude()D

    move-result-wide v3

    iput-wide v3, v2, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    .line 1191
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v3

    iput-wide v3, v2, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    .line 1192
    invoke-static {v2}, Lcom/mtxny/ibms/util/GPSTransformer;->gcj02towgs84(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    move-result-object v2

    .line 1194
    iget-wide v3, v2, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    iget-wide v5, v2, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    .line 1196
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAltitude()D

    move-result-wide v7

    .line 1197
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v9

    .line 1198
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getBearing()F

    move-result v10

    .line 1199
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v11

    .line 1200
    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v12

    .line 1194
    invoke-static/range {v3 .. v12}, Lcom/mtxny/ibms/jt808/coding/JT808Directive;->reportLocation(DDDFFFLjava/lang/String;)[B

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "updateLocate"

    const-string v2, "updateNetLog"

    if-eqz p2, :cond_0

    .line 1202
    iget-object p2, p0, Lcom/mtxny/ibms/Web;->locations:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1203
    iget-object p1, p0, Lcom/mtxny/ibms/Web;->locations:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p2, 0x3

    if-lt p1, p2, :cond_2

    .line 1204
    iget-object p1, p0, Lcom/mtxny/ibms/Web;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->stopLocation()V

    .line 1205
    iget-object p1, p0, Lcom/mtxny/ibms/Web;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->onDestroy()V

    .line 1206
    iget-object p1, p0, Lcom/mtxny/ibms/Web;->locations:Ljava/util/ArrayList;

    invoke-static {p1}, Lcom/mtxny/ibms/jt808/coding/JT808Directive;->batchReportLocation(Ljava/util/List;)[B

    move-result-object p1

    const/16 p2, 0x704

    .line 1207
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3, p1}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[B)[B

    move-result-object p1

    .line 1208
    iget-object p2, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {p2, p1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V

    .line 1210
    invoke-virtual {p0, v2, v1, v0}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    goto :goto_0

    :cond_0
    const/16 p2, 0x200

    .line 1213
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v3

    invoke-static {p2, v3, p1}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[B)[B

    move-result-object p1

    .line 1214
    iget-object p2, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {p2, p1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V

    .line 1216
    invoke-virtual {p0, v2, v1, v0}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    goto :goto_0

    .line 1221
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ErrCode:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorCode()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", errInfo:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getErrorInfo()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "AmapError"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    :goto_0
    return-void
.end method

.method private sendAuthCode()V
    .locals 3

    const-string v0, "nettest"

    const-string v1, "----sendAuthCode---"

    .line 1039
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1040
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1041
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getJT808AuthCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1042
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->sendRegister()V

    goto :goto_0

    .line 1044
    :cond_0
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getJT808AuthCode()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/util/HexUtil;->hexStringToByte(Ljava/lang/String;)[B

    move-result-object v0

    const/16 v1, 0x102

    .line 1045
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[B)[B

    move-result-object v0

    .line 1046
    iget-object v1, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V

    :cond_1
    :goto_0
    return-void
.end method

.method private sendBmsAddinfo()V
    .locals 9

    .line 1096
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    iget-object v0, v0, Lcom/mtxny/ibms/bean/BmsInfo;->strBtCode:Ljava/lang/String;

    const-string v1, ""

    if-ne v0, v1, :cond_0

    return-void

    .line 1098
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1099
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ":-0-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    iget-object v1, v1, Lcom/mtxny/ibms/bean/BmsInfo;->strBtCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-mu"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, 0x8883

    .line 1100
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v3

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v8}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[BIJJ)[B

    move-result-object v0

    .line 1101
    iget-object v1, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V

    const/4 v0, 0x0

    const-string v1, "updateNetLog"

    const-string v2, "updateAddinfo"

    .line 1102
    invoke-virtual {p0, v1, v2, v0}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    :cond_1
    return-void
.end method

.method private sendBmsInfoE9()V
    .locals 9

    .line 1120
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1121
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/BmsInfo;->getBmsStateInfoE9()[B

    move-result-object v3

    .line 1122
    array-length v0, v3

    const/4 v1, 0x7

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    const/16 v1, 0x900

    .line 1125
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v8}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[BIJJ)[B

    move-result-object v0

    .line 1126
    iget-object v1, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V

    .line 1127
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "----sendBmsInfoE9---"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/mtxny/ibms/util/HexUtil;->byte2HexStr([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "nettest"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    const-string v1, "updateNetLog"

    const-string v2, "updateState"

    .line 1128
    invoke-virtual {p0, v1, v2, v0}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    :cond_1
    return-void
.end method

.method private sendBmsInfoEE()V
    .locals 9

    .line 1107
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1108
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/BmsInfo;->getBmsStateInfoEE()[B

    move-result-object v3

    .line 1109
    array-length v0, v3

    const/4 v1, 0x7

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    const/16 v1, 0x900

    .line 1112
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v8}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[BIJJ)[B

    move-result-object v0

    .line 1113
    iget-object v1, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V

    .line 1114
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "----sendBmsInfoEE---"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lcom/mtxny/ibms/util/HexUtil;->byte2HexStr([B)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "nettest"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    const-string v1, "updateNetLog"

    const-string v2, "updateState"

    .line 1115
    invoke-virtual {p0, v1, v2, v0}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    :cond_1
    return-void
.end method

.method private sendBmsLocate()V
    .locals 3

    .line 1136
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1137
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->locations:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    .line 1138
    invoke-virtual {p0, v0, v1, p0, v2}, Lcom/mtxny/ibms/Web;->getLocationListener(JLandroid/content/Context;Z)V

    :cond_0
    return-void
.end method

.method private sendBmsVerno()V
    .locals 9

    .line 1085
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1086
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    iget-object v3, v0, Lcom/mtxny/ibms/bean/BmsInfo;->version:[B

    const v1, 0x8881

    .line 1087
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v8}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[BIJJ)[B

    move-result-object v0

    .line 1088
    iget-object v1, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V

    const/4 v0, 0x0

    const-string v1, "updateNetLog"

    const-string v2, "updateVerno"

    .line 1089
    invoke-virtual {p0, v1, v2, v0}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    :cond_0
    return-void
.end method

.method private sendCommonRsp(Lcom/mtxny/ibms/jt808/bean/JTT808Bean;)V
    .locals 9

    .line 1227
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    new-array v3, v0, [B

    .line 1229
    invoke-virtual {p1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getMsgFlowNumber()I

    move-result v0

    shr-int/lit8 v0, v0, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-byte v0, v0

    const/4 v1, 0x0

    aput-byte v0, v3, v1

    const/4 v0, 0x1

    .line 1230
    invoke-virtual {p1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getMsgFlowNumber()I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v3, v0

    const/4 v0, 0x2

    .line 1231
    invoke-virtual {p1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getMsgId()I

    move-result v2

    shr-int/lit8 v2, v2, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v3, v0

    const/4 v0, 0x3

    .line 1232
    invoke-virtual {p1}, Lcom/mtxny/ibms/jt808/bean/JTT808Bean;->getMsgId()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    int-to-byte p1, p1

    aput-byte p1, v3, v0

    const/4 p1, 0x4

    aput-byte v1, v3, p1

    const/4 v1, 0x1

    .line 1234
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getSocketMsgCount()I

    move-result p1

    int-to-long v7, p1

    invoke-static/range {v1 .. v8}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[BIJJ)[B

    move-result-object p1

    .line 1235
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V

    :cond_0
    return-void
.end method

.method private sendPulse()V
    .locals 9

    .line 1052
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x2

    .line 1053
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v8}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[BIJJ)[B

    move-result-object v0

    .line 1054
    iget-object v1, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V

    const/4 v0, 0x0

    const-string v1, "updateNetLog"

    const-string v2, "updateHeart"

    .line 1056
    invoke-virtual {p0, v1, v2, v0}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    :cond_0
    return-void
.end method

.method private sendRegister()V
    .locals 3

    .line 1030
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1031
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "----sendRegister---"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "nettest"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1032
    sget-object v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->mManufacturerId:Ljava/lang/String;

    sget-object v1, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->mTerminalModel:Ljava/lang/String;

    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmTerminalId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2}, Lcom/mtxny/ibms/jt808/coding/JT808Directive;->register(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    const/16 v1, 0x100

    .line 1033
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[B)[B

    move-result-object v0

    .line 1034
    iget-object v1, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V

    :cond_0
    return-void
.end method

.method private sendTextCmd([B)V
    .locals 3

    .line 1240
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1241
    array-length v0, p1

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .line 1242
    invoke-static {p1, v1, v0}, Lcom/mtxny/ibms/util/ByteUtil;->subBytes([BII)[B

    move-result-object p1

    .line 1243
    new-instance v0, Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/lang/String;-><init>([B)V

    .line 1245
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendTextCmd  msg="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "bttest"

    invoke-static {v2, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1246
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "nettest"

    invoke-static {v1, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1247
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "textcmd"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Web;->sendMsg(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private setContent(Ljava/lang/String;)V
    .locals 8

    .line 612
    :try_start_0
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const-string v1, "<html><head><meta http-equiv=\'content-type\' content=\'text/html; charset=utf-8\'>"

    .line 614
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v1, "<meta charset=\'utf-8\'  content=\'1\'></head><body style=\'color: black\'><p></p>"

    .line 615
    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 618
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string p1, "</body></html>"

    .line 621
    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 624
    iget-object p1, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    invoke-virtual {p1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p1

    const-string v1, "utf-8"

    invoke-virtual {p1, v1}, Landroid/webkit/WebSettings;->setDefaultTextEncodingName(Ljava/lang/String;)V

    .line 625
    iget-object v2, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    const/4 v3, 0x0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "text/html"

    const-string v6, "utf-8"

    const/4 v7, 0x0

    invoke-virtual/range {v2 .. v7}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 627
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public bindPhone(Ljava/util/HashMap;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "value"

    .line 676
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    const-string v0, "key_login_bind_phone"

    .line 678
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public bleCallNative(Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;
        }
    .end annotation

    .line 757
    const-class v0, Lcom/mtxny/ibms/bluetooth/BleUtil;

    const-string v1, ""

    .line 758
    invoke-virtual {p2, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "method"

    .line 759
    invoke-virtual {p2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 760
    iget-object v2, p0, Lcom/mtxny/ibms/Web;->h5MethodNameCache:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "goback"

    .line 764
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 765
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->finish()V

    return-void

    .line 769
    :cond_0
    invoke-virtual {p2}, Ljava/util/HashMap;->size()I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    new-array v2, v1, [Ljava/lang/Class;

    .line 770
    const-class v4, Ljava/lang/String;

    aput-object v4, v2, v3

    invoke-virtual {v0, p1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 771
    invoke-virtual {p1, v1}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 772
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {p2}, Lcom/mtxny/ibms/util/GsonUtil;->GsonString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v3

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    new-array p2, v3, [Ljava/lang/Class;

    .line 774
    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 775
    iget-object p2, p0, Lcom/mtxny/ibms/Web;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    new-array v0, v3, [Ljava/lang/Object;

    invoke-virtual {p1, p2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public bleParseParams(Landroid/net/Uri;)Z
    .locals 6

    .line 722
    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "js"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 724
    invoke-virtual {p1}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    .line 725
    invoke-virtual {p1}, Landroid/net/Uri;->getQueryParameterNames()Ljava/util/Set;

    move-result-object v1

    .line 729
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 731
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 732
    invoke-virtual {p1, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 733
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "key= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " : value= "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "bletest"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    const-string p1, "btConnectNet"

    .line 736
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    .line 737
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->connectNet()V

    return v1

    .line 743
    :cond_1
    :try_start_0
    invoke-virtual {p0, v0, v2}, Lcom/mtxny/ibms/Web;->bleCallNative(Ljava/lang/String;Ljava/util/HashMap;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    const-string v0, "webtest"

    const-string v2, "------err goback-----"

    .line 745
    invoke-static {v0, v2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 746
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->finish()V

    .line 747
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_1
    return v1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public callJs(Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V
    .locals 3

    .line 327
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "--------callJs----------------"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "btlog_web_param"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 328
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    .line 329
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x13

    const-string v2, "javascript:"

    if-lt v0, v1, :cond_0

    .line 330
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Lcom/mtxny/ibms/-$$Lambda$Web$BgZGqDfDth6HBZBwB7LmjA8u51M;

    invoke-direct {v1, p2}, Lcom/mtxny/ibms/-$$Lambda$Web$BgZGqDfDth6HBZBwB7LmjA8u51M;-><init>(Lcom/mtxny/ibms/Web$CallBack;)V

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    goto :goto_0

    .line 338
    :cond_0
    invoke-static {}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->getInstance()Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;

    move-result-object p2

    iget-object v0, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v0, p1}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->loadUrl(Landroid/webkit/WebView;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public callJs(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V
    .locals 3

    const-string v0, "btlog_web_calljs"

    const-string v1, "-----------"

    .line 345
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 346
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "----callmenthod=-------"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "(\'"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\')"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lcom/mtxny/ibms/Web;->callJs(Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    return-void
.end method

.method public callNative(Ljava/lang/String;Ljava/util/HashMap;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/NoSuchMethodException;,
            Ljava/lang/reflect/InvocationTargetException;,
            Ljava/lang/IllegalAccessException;,
            Ljava/lang/InstantiationException;
        }
    .end annotation

    .line 643
    const-class v0, Lcom/mtxny/ibms/util/BlueBaseCommandUtil;

    const-string v1, ""

    .line 644
    invoke-virtual {p2, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "method"

    .line 645
    invoke-virtual {p2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 646
    iget-object v2, p0, Lcom/mtxny/ibms/Web;->h5MethodNameCache:Ljava/util/Map;

    invoke-interface {v2, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "goback"

    .line 649
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 650
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->finish()V

    .line 651
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1a

    if-lt p1, p2, :cond_0

    .line 652
    invoke-virtual {p0, v4}, Lcom/mtxny/ibms/Web;->setRequestedOrientation(I)V

    :cond_0
    return-void

    :cond_1
    const-string v2, "bindPhoneCallbk"

    .line 657
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 p1, -0x1

    const-string v0, "key_login_identity"

    .line 658
    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/PreferenceUtil;->getInt(Ljava/lang/String;I)I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    .line 660
    invoke-virtual {p0, p2}, Lcom/mtxny/ibms/Web;->bindPhone(Ljava/util/HashMap;)V

    :cond_2
    return-void

    .line 665
    :cond_3
    invoke-virtual {p2}, Ljava/util/HashMap;->size()I

    move-result v2

    const/4 v3, 0x0

    if-lez v2, :cond_4

    if-nez v1, :cond_4

    new-array v1, v4, [Ljava/lang/Class;

    .line 666
    const-class v2, Ljava/lang/String;

    aput-object v2, v1, v3

    invoke-virtual {v0, p1, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 667
    invoke-virtual {p1, v4}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    .line 668
    invoke-static {}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil;->getInstance()Lcom/mtxny/ibms/util/BlueBaseCommandUtil;

    move-result-object v0

    new-array v1, v4, [Ljava/lang/Object;

    invoke-static {p2}, Lcom/mtxny/ibms/util/GsonUtil;->GsonString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    aput-object p2, v1, v3

    invoke-virtual {p1, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_4
    new-array p2, v3, [Ljava/lang/Class;

    .line 670
    invoke-virtual {v0, p1, p2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    .line 671
    invoke-static {}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil;->getInstance()Lcom/mtxny/ibms/util/BlueBaseCommandUtil;

    move-result-object p2

    new-array v0, v3, [Ljava/lang/Object;

    invoke-virtual {p1, p2, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    return-void
.end method

.method public connectNet()V
    .locals 3

    const-string v0, "nettest"

    const-string v1, "----web connectNet---"

    .line 785
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 787
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 788
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->close()V

    const/4 v0, 0x0

    .line 789
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Web;->startAutoUpload(Z)V

    .line 790
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->pluseTimerStop()V

    goto :goto_0

    .line 793
    :cond_0
    sget-object v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->IP2:Ljava/lang/String;

    invoke-static {v0}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->setIP(Ljava/lang/String;)V

    .line 794
    sget-object v0, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->PORT2:Ljava/lang/String;

    invoke-static {v0}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->setPORT(Ljava/lang/String;)V

    .line 795
    new-instance v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    iget-object v1, v1, Lcom/mtxny/ibms/bean/BmsInfo;->deviceId:[B

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>([B)V

    const-string v1, "\u0000"

    .line 796
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f0f02d1

    .line 797
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Web;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    const-string v0, "stateread"

    .line 798
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Web;->sendMsg(Ljava/lang/String;)V

    const/4 v0, 0x0

    const-string v1, "updateH5NetState"

    const-string v2, "unknowDevice"

    .line 799
    invoke-virtual {p0, v1, v2, v0}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    goto :goto_0

    .line 801
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->connect()V

    :goto_0
    return-void
.end method

.method public getLocationListener(JLandroid/content/Context;Z)V
    .locals 4

    .line 1145
    :try_start_0
    new-instance v0, Lcom/amap/api/location/AMapLocationClient;

    invoke-direct {v0, p3}, Lcom/amap/api/location/AMapLocationClient;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p3

    .line 1147
    invoke-virtual {p3}, Ljava/lang/Exception;->printStackTrace()V

    .line 1149
    :goto_0
    new-instance p3, Lcom/amap/api/location/AMapLocationClientOption;

    invoke-direct {p3}, Lcom/amap/api/location/AMapLocationClientOption;-><init>()V

    const-wide/16 v0, 0x0

    const/4 v2, 0x1

    cmp-long v3, p1, v0

    if-gtz v3, :cond_0

    .line 1151
    invoke-virtual {p3, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocation(Z)Lcom/amap/api/location/AMapLocationClientOption;

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    .line 1153
    invoke-virtual {p3, v0}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocation(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 1154
    invoke-virtual {p3, p1, p2}, Lcom/amap/api/location/AMapLocationClientOption;->setInterval(J)Lcom/amap/api/location/AMapLocationClientOption;

    .line 1159
    :goto_1
    invoke-virtual {p3, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setOnceLocationLatest(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 1161
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    new-instance v1, Lcom/mtxny/ibms/Web$7;

    invoke-direct {v1, p0, p4, p1, p2}, Lcom/mtxny/ibms/Web$7;-><init>(Lcom/mtxny/ibms/Web;ZJ)V

    invoke-virtual {v0, v1}, Lcom/amap/api/location/AMapLocationClient;->setLocationListener(Lcom/amap/api/location/AMapLocationListener;)V

    .line 1173
    sget-object p1, Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;->Hight_Accuracy:Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;

    invoke-virtual {p3, p1}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationMode(Lcom/amap/api/location/AMapLocationClientOption$AMapLocationMode;)Lcom/amap/api/location/AMapLocationClientOption;

    .line 1174
    invoke-virtual {p3, v2}, Lcom/amap/api/location/AMapLocationClientOption;->setLocationCacheEnable(Z)Lcom/amap/api/location/AMapLocationClientOption;

    .line 1176
    iget-object p1, p0, Lcom/mtxny/ibms/Web;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1, p3}, Lcom/amap/api/location/AMapLocationClient;->setLocationOption(Lcom/amap/api/location/AMapLocationClientOption;)V

    .line 1178
    iget-object p1, p0, Lcom/mtxny/ibms/Web;->mlocationClient:Lcom/amap/api/location/AMapLocationClient;

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocationClient;->startLocation()V

    return-void
.end method

.method public initData()V
    .locals 6

    .line 354
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->title:Ljava/lang/String;

    invoke-static {v0}, Lcom/alibaba/motu/tbrest/utils/StringUtils;->isEmpty(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ""

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->title:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Lcom/mtxny/ibms/Web;->title:Ljava/lang/String;

    .line 356
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->ruleUrl:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const v0, 0x7f0f02d3

    .line 357
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Web;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->rightTitle:Ljava/lang/String;

    .line 360
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->rightTitle:Ljava/lang/String;

    const v2, 0x7f0f003b

    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/Web;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 361
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->qsTitleNavi:Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->getInstance()Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setAutoFinish(Landroid/app/Activity;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    const/4 v2, 0x4

    .line 362
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setTitleRightTextVisible(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    const v2, 0x7f080177

    .line 363
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setTitleRightImage(I)Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    iget-object v2, p0, Lcom/mtxny/ibms/Web;->title:Ljava/lang/String;

    .line 364
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setTitleCenterText(Ljava/lang/String;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    goto :goto_1

    .line 365
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->rightTitle:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 366
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->qsTitleNavi:Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->getInstance()Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setAutoFinish(Landroid/app/Activity;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mtxny/ibms/Web;->rightTitle:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 367
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setTitleRightText(Ljava/lang/String;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    iget-object v2, p0, Lcom/mtxny/ibms/Web;->title:Ljava/lang/String;

    .line 368
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setTitleCenterText(Ljava/lang/String;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    new-instance v2, Lcom/mtxny/ibms/-$$Lambda$Web$9zMtx6OvxwW_Qjop_UkwYbfRnVM;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/-$$Lambda$Web$9zMtx6OvxwW_Qjop_UkwYbfRnVM;-><init>(Lcom/mtxny/ibms/Web;)V

    .line 369
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setOnTitleClickListener(Lcom/mtxny/ibms/widget/QSTitleNavigationView$OnTitleClickListener;)V

    goto :goto_1

    .line 379
    :cond_3
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->qsTitleNavi:Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->getInstance()Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setAutoFinish(Landroid/app/Activity;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/mtxny/ibms/Web;->rightTitle:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 380
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setTitleRightText(Ljava/lang/String;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    iget-object v2, p0, Lcom/mtxny/ibms/Web;->title:Ljava/lang/String;

    .line 381
    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setTitleCenterText(Ljava/lang/String;)Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    :goto_1
    const v0, 0x7f090171

    .line 383
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Web;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v2, Lcom/mtxny/ibms/-$$Lambda$Web$-DYdwB2y_TugNml1JBmDPgGzwoo;

    invoke-direct {v2, p0}, Lcom/mtxny/ibms/-$$Lambda$Web$-DYdwB2y_TugNml1JBmDPgGzwoo;-><init>(Lcom/mtxny/ibms/Web;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 389
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->title:Ljava/lang/String;

    const v2, 0x7f0f02bb

    invoke-virtual {p0, v2}, Lcom/mtxny/ibms/Web;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/mtxny/ibms/Web;->title:Ljava/lang/String;

    const v4, 0x7f0f02ac

    invoke-virtual {p0, v4}, Lcom/mtxny/ibms/Web;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    .line 405
    :cond_4
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->title:Ljava/lang/String;

    const v4, 0x7f0f02f6

    invoke-virtual {p0, v4}, Lcom/mtxny/ibms/Web;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 406
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->qsTitleNavi:Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->getInstance()Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setVisibility(I)V

    goto :goto_3

    .line 390
    :cond_5
    :goto_2
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->qsTitleNavi:Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->getInstance()Lcom/mtxny/ibms/widget/QSTitleNavigationView;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/mtxny/ibms/widget/QSTitleNavigationView;->setVisibility(I)V

    .line 391
    invoke-virtual {p0, v3}, Lcom/mtxny/ibms/Web;->setRequestedOrientation(I)V

    .line 392
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v2, 0x400

    invoke-virtual {v0, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 394
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->zDialog:Lcom/zyao89/view/zloading/ZLoadingDialog;

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    .line 395
    iput-object v0, p0, Lcom/mtxny/ibms/Web;->zDialog:Lcom/zyao89/view/zloading/ZLoadingDialog;

    .line 397
    :cond_6
    new-instance v0, Lcom/zyao89/view/zloading/ZLoadingDialog;

    invoke-direct {v0, p0}, Lcom/zyao89/view/zloading/ZLoadingDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->zDialog:Lcom/zyao89/view/zloading/ZLoadingDialog;

    .line 398
    sget-object v2, Lcom/zyao89/view/zloading/Z_TYPE;->DOUBLE_CIRCLE:Lcom/zyao89/view/zloading/Z_TYPE;

    invoke-virtual {v0, v2}, Lcom/zyao89/view/zloading/ZLoadingDialog;->setLoadingBuilder(Lcom/zyao89/view/zloading/Z_TYPE;)Lcom/zyao89/view/zloading/ZLoadingDialog;

    move-result-object v0

    .line 399
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f060039

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/zyao89/view/zloading/ZLoadingDialog;->setLoadingColor(I)Lcom/zyao89/view/zloading/ZLoadingDialog;

    move-result-object v0

    .line 400
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f0f02df

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/zyao89/view/zloading/ZLoadingDialog;->setHintText(Ljava/lang/String;)Lcom/zyao89/view/zloading/ZLoadingDialog;

    move-result-object v0

    const/high16 v2, -0x1000000

    .line 401
    invoke-virtual {v0, v2}, Lcom/zyao89/view/zloading/ZLoadingDialog;->setHintTextColor(I)Lcom/zyao89/view/zloading/ZLoadingDialog;

    move-result-object v0

    const/high16 v2, 0x41600000    # 14.0f

    .line 402
    invoke-virtual {v0, v2}, Lcom/zyao89/view/zloading/ZLoadingDialog;->setHintTextSize(F)Lcom/zyao89/view/zloading/ZLoadingDialog;

    move-result-object v0

    .line 403
    invoke-virtual {v0, v3}, Lcom/zyao89/view/zloading/ZLoadingDialog;->setCanceledOnTouchOutside(Z)Lcom/zyao89/view/zloading/ZLoadingDialog;

    move-result-object v0

    .line 404
    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ZLoadingDialog;->show()V

    .line 409
    :cond_7
    :goto_3
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearHistory()V

    .line 410
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->clearFormData()V

    .line 411
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/webkit/WebView;->clearCache(Z)V

    .line 413
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    .line 414
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 415
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 416
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 417
    sget-object v4, Landroid/webkit/WebSettings$LayoutAlgorithm;->SINGLE_COLUMN:Landroid/webkit/WebSettings$LayoutAlgorithm;

    invoke-virtual {v0, v4}, Landroid/webkit/WebSettings;->setLayoutAlgorithm(Landroid/webkit/WebSettings$LayoutAlgorithm;)V

    .line 418
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    .line 419
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 420
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setBuiltInZoomControls(Z)V

    .line 421
    invoke-virtual {v0, v3}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    .line 422
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 423
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    const/16 v2, 0x64

    .line 424
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    const/4 v2, -0x1

    .line 425
    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 427
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    if-lt v0, v2, :cond_8

    .line 428
    invoke-static {p0}, Lcom/mtxny/ibms/util/CommonUtils;->getProcessName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 429
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 430
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    .line 431
    invoke-static {v0}, Landroid/webkit/WebView;->setDataDirectorySuffix(Ljava/lang/String;)V

    .line 436
    :cond_8
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    invoke-static {v0}, Lcom/mtxny/ibms/util/StringUtil;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 437
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    const-string v2, "?"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v3, "&key="

    const-string v4, "key_user_userkey"

    const-string v5, "&userkey="

    if-nez v0, :cond_9

    .line 438
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "?lang="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCellphoneKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    goto :goto_4

    .line 439
    :cond_9
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 440
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "lang="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCellphoneKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    goto :goto_4

    .line 442
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&lang="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getLanguage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v4, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/mtxny/ibms/util/CommonUtils;->getCellphoneKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    .line 446
    :cond_b
    :goto_4
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    const-string v1, "\u7f51\u9875\u8bf7\u6c42url : "

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 448
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->html:Ljava/lang/String;

    invoke-static {v0}, Lcom/mtxny/ibms/util/StringUtil;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 449
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->html:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/mtxny/ibms/Web;->setContent(Ljava/lang/String;)V

    goto :goto_5

    .line 450
    :cond_c
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    invoke-static {v0}, Lcom/mtxny/ibms/util/StringUtil;->isNotEmpty(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 500
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    new-instance v1, Lcom/mtxny/ibms/Web$2;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Web$2;-><init>(Lcom/mtxny/ibms/Web;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 558
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    new-instance v1, Lcom/mtxny/ibms/Web$3;

    invoke-direct {v1, p0}, Lcom/mtxny/ibms/Web$3;-><init>(Lcom/mtxny/ibms/Web;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    .line 573
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    const-string v1, "webtest-----url="

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 574
    invoke-static {}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->getInstance()Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->loadUrl(Landroid/webkit/WebView;Ljava/lang/String;)V

    :cond_d
    :goto_5
    return-void
.end method

.method public synthetic lambda$bleInitDeviceListener$0$Web(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 154
    iget-boolean v0, p0, Lcom/mtxny/ibms/Web;->hasLoadDevicePermission:Z

    if-nez v0, :cond_0

    .line 155
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 156
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/Web;->loadDEviceList(Ljava/lang/String;)V

    .line 158
    :cond_0
    invoke-virtual {p3}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    const/4 p3, 0x0

    invoke-virtual {p0, p2, p1, p3}, Lcom/mtxny/ibms/Web;->callJs(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    return-void
.end method

.method public synthetic lambda$bleInitDeviceListener$1$Web(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 149
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->h5MethodNameCache:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 150
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/Web;->getDeviceId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 152
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Web;->parseRecvMsg(Ljava/lang/String;)V

    .line 153
    new-instance v1, Lcom/mtxny/ibms/-$$Lambda$Web$yhHXUrhg1s13Z3xGUDjWqkljyac;

    invoke-direct {v1, p0, v0, p2, p1}, Lcom/mtxny/ibms/-$$Lambda$Web$yhHXUrhg1s13Z3xGUDjWqkljyac;-><init>(Lcom/mtxny/ibms/Web;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Web;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public synthetic lambda$initData$6$Web(I)V
    .locals 2

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    .line 372
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/mtxny/ibms/Web;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v0, 0x7f0f02d3

    .line 373
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Web;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 374
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->ruleUrl:Ljava/lang/String;

    const-string v1, "url"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 375
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Web;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public synthetic lambda$initData$7$Web(Landroid/view/View;)V
    .locals 1

    const-string p1, "webtest"

    const-string v0, "----iv_back----"

    .line 384
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/LogUtil;->w(Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->finish()V

    const-string p1, "blueFlush"

    const/4 v0, 0x1

    .line 386
    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method public synthetic lambda$initDeviceListener$2$Web(Lcom/mtxny/ibms/util/BlueBaseCommandUtil$BaseResp;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 197
    iget-boolean v0, p0, Lcom/mtxny/ibms/Web;->hasLoadDevicePermission:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    .line 198
    :goto_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$BaseResp;->getCommands()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 199
    invoke-virtual {p1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$BaseResp;->getCommands()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;

    .line 200
    invoke-virtual {v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->getCommand()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    const-string v3, "003A"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 201
    invoke-virtual {v1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil$ItemCommand;->getContentDesc()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mtxny/ibms/Web;->loadDEviceList(Ljava/lang/String;)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    .line 204
    invoke-virtual {p0, p2, p3, p1}, Lcom/mtxny/ibms/Web;->callJs(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    return-void
.end method

.method public synthetic lambda$initDeviceListener$3$Web(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 184
    invoke-static {p1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil;->parseStr(Ljava/lang/String;)Lcom/mtxny/ibms/util/BlueBaseCommandUtil$BaseResp;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 187
    invoke-static {v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 189
    iget-object v2, p0, Lcom/mtxny/ibms/Web;->h5MethodNameCache:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 194
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Web;->parseRecvMsg(Ljava/lang/String;)V

    .line 196
    new-instance p1, Lcom/mtxny/ibms/-$$Lambda$Web$FUtHQ2DEnNBGO0m434ovclegHs4;

    invoke-direct {p1, p0, v0, p2, v1}, Lcom/mtxny/ibms/-$$Lambda$Web$FUtHQ2DEnNBGO0m434ovclegHs4;-><init>(Lcom/mtxny/ibms/Web;Lcom/mtxny/ibms/util/BlueBaseCommandUtil$BaseResp;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Web;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public synthetic lambda$noPermissionDialog$4$Web(Landroid/view/View;)V
    .locals 0

    .line 311
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->finish()V

    return-void
.end method

.method public onBackPressed()V
    .locals 2

    .line 690
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onBackPressed()V

    const-string v0, "blueFlush"

    const/4 v1, 0x1

    .line 691
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 110
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c00a4

    .line 111
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Web;->setContentView(I)V

    .line 112
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 113
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, p0}, Lorg/greenrobot/eventbus/EventBus;->register(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 115
    iput-boolean p1, p0, Lcom/mtxny/ibms/Web;->hasLoadDevicePermission:Z

    .line 116
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->url:Ljava/lang/String;

    .line 117
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "html"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->html:Ljava/lang/String;

    .line 118
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->title:Ljava/lang/String;

    .line 119
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "ruleUrl"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->ruleUrl:Ljava/lang/String;

    .line 120
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "righttitle"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->rightTitle:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, ""

    .line 122
    iput-object v0, p0, Lcom/mtxny/ibms/Web;->rightTitle:Ljava/lang/String;

    .line 125
    :cond_0
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/Web;->addActivity(Landroid/app/Activity;)V

    const/4 v0, 0x1

    .line 126
    invoke-static {p0, v0}, Lcom/mtxny/ibms/util/StatusBarUtil;->darkMode(Landroid/app/Activity;Z)V

    .line 128
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->initData()V

    .line 130
    invoke-static {}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->getInstance()Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    move-result-object v0

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    .line 131
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->initFastSocketClient()V

    .line 133
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "bleFlag"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/mtxny/ibms/Web;->bleFlag:Z

    if-eqz p1, :cond_1

    .line 135
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->bleInitDeviceListener()V

    goto :goto_0

    .line 136
    :cond_1
    invoke-static {}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil;->getInstance()Lcom/mtxny/ibms/util/BlueBaseCommandUtil;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 137
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->initDeviceListener()V

    :cond_2
    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 2

    .line 696
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onDestroy()V

    .line 697
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object v0

    invoke-virtual {v0, p0}, Lorg/greenrobot/eventbus/EventBus;->unregister(Ljava/lang/Object;)V

    .line 698
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->webview:Landroid/webkit/WebView;

    if-eqz v0, :cond_0

    .line 699
    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 701
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    if-eqz v0, :cond_1

    .line 702
    invoke-virtual {v0}, Lcom/mtxny/ibms/bluetooth/BleUtil;->bleDestory()V

    .line 704
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 705
    iput-boolean v1, v0, Lcom/mtxny/ibms/bean/BmsInfo;->isBtConnect:Z

    .line 706
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    iput-boolean v1, v0, Lcom/mtxny/ibms/bean/BmsInfo;->isBleConnect:Z

    .line 709
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->zDialog:Lcom/zyao89/view/zloading/ZLoadingDialog;

    if-eqz v0, :cond_3

    .line 710
    invoke-virtual {v0}, Lcom/zyao89/view/zloading/ZLoadingDialog;->dismiss()V

    const/4 v0, 0x0

    .line 711
    iput-object v0, p0, Lcom/mtxny/ibms/Web;->zDialog:Lcom/zyao89/view/zloading/ZLoadingDialog;

    .line 713
    :cond_3
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_4

    .line 714
    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->close()V

    .line 715
    :cond_4
    invoke-virtual {p0, v1}, Lcom/mtxny/ibms/Web;->startAutoUpload(Z)V

    .line 716
    invoke-direct {p0}, Lcom/mtxny/ibms/Web;->pluseTimerStop()V

    return-void
.end method

.method public onRecvMsgEvent(Lcom/mtxny/ibms/bean/RecvMsgEventBean;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "bttest"

    const-string v1, "------web  onRecvMsgEvent----"

    .line 1319
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1320
    iget p1, p1, Lcom/mtxny/ibms/bean/RecvMsgEventBean;->what:I

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "\u84dd\u7259\u8fde\u63a5\u5df2\u65ad\u5f00"

    .line 1322
    invoke-static {p0, p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onUpdateBtStateEvent(Lcom/mtxny/ibms/bean/UpdateBtStateEventBean;)V
    .locals 2
    .annotation runtime Lorg/greenrobot/eventbus/Subscribe;
        threadMode = .enum Lorg/greenrobot/eventbus/ThreadMode;->MAIN:Lorg/greenrobot/eventbus/ThreadMode;
    .end annotation

    const-string v0, "bletest"

    const-string v1, "------web  onUpdateBtStateEvent----"

    .line 1307
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1308
    iget p1, p1, Lcom/mtxny/ibms/bean/UpdateBtStateEventBean;->what:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "\u84dd\u7259\u8fde\u63a5\u5df2\u65ad\u5f00"

    .line 1310
    invoke-static {p0, p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public parseRecvMsg(Ljava/lang/String;)V
    .locals 3

    .line 165
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "------bleUtil parseRecvMsg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "nettest"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    invoke-virtual {p1}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object p1

    .line 167
    invoke-static {p1}, Lcom/mtxny/ibms/util/HexUtil;->hexStringToByte(Ljava/lang/String;)[B

    move-result-object v0

    const-string v2, "E1"

    .line 168
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-nez v2, :cond_0

    const-string p1, "---parseRecvMsg   E1"

    .line 169
    invoke-static {v1, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 170
    iget-object p1, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    array-length v1, v0

    invoke-virtual {p1, v0, v1}, Lcom/mtxny/ibms/bean/BmsInfo;->setBmsStateInfo([BI)V

    .line 171
    new-instance p1, Ljava/lang/String;

    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    iget-object v0, v0, Lcom/mtxny/ibms/bean/BmsInfo;->deviceId:[B

    invoke-direct {p1, v0}, Ljava/lang/String;-><init>([B)V

    invoke-static {p1}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->setmPhone(Ljava/lang/String;)V

    .line 172
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->sendBmsStateData()V

    goto :goto_0

    :cond_0
    const-string v2, "E2"

    .line 174
    invoke-virtual {p1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "---parseRecvMsg   E2"

    .line 175
    invoke-static {v1, p1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    iget-object p1, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    array-length v1, v0

    invoke-virtual {p1, v0, v1}, Lcom/mtxny/ibms/bean/BmsInfo;->setBmsSettingInfo([BI)V

    .line 177
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->sendBmsSettingData()V

    :cond_1
    :goto_0
    return-void
.end method

.method public sendBmsSettingData()V
    .locals 9

    .line 1073
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "nettest"

    const-string v1, "----sendBmsSettingData---"

    .line 1074
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1075
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/BmsInfo;->getBmsSetingInfo()[B

    move-result-object v3

    const/16 v1, 0x900

    .line 1076
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v8}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[BIJJ)[B

    move-result-object v0

    .line 1077
    iget-object v1, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V

    const/4 v0, 0x0

    const-string v1, "updateNetLog"

    const-string v2, "updateSetting"

    .line 1078
    invoke-virtual {p0, v1, v2, v0}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    :cond_0
    return-void
.end method

.method public sendBmsStateData()V
    .locals 9

    .line 1061
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "nettest"

    const-string v1, "----sendBmsStateData---"

    .line 1062
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1063
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/BmsInfo;->getBmsStateInfo()[B

    move-result-object v3

    const/16 v1, 0x900

    .line 1064
    invoke-static {}, Lcom/mtxny/ibms/jt808/coding/SocketConfig;->getmPhone()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    invoke-static/range {v1 .. v8}, Lcom/mtxny/ibms/jt808/coding/JTT808Coding;->generate808(ILjava/lang/String;[BIJJ)[B

    move-result-object v0

    .line 1065
    iget-object v1, p0, Lcom/mtxny/ibms/Web;->fastSocketClient:Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/fastsocketclient/FastSocketClient;->send([B)V

    const/4 v0, 0x0

    const-string v1, "updateNetLog"

    const-string v2, "updateState"

    .line 1066
    invoke-virtual {p0, v1, v2, v0}, Lcom/mtxny/ibms/Web;->webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    :cond_0
    return-void
.end method

.method public sendMsg(Ljava/lang/String;)V
    .locals 1

    .line 1288
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBmsInfo:Lcom/mtxny/ibms/bean/BmsInfo;

    iget-boolean v0, v0, Lcom/mtxny/ibms/bean/BmsInfo;->isBleConnect:Z

    if-eqz v0, :cond_0

    .line 1289
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->mBleUtil:Lcom/mtxny/ibms/bluetooth/BleUtil;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/bluetooth/BleUtil;->sendMsg(Ljava/lang/String;)V

    goto :goto_0

    .line 1291
    :cond_0
    invoke-static {}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil;->getInstance()Lcom/mtxny/ibms/util/BlueBaseCommandUtil;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1292
    invoke-static {}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil;->getInstance()Lcom/mtxny/ibms/util/BlueBaseCommandUtil;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/util/BlueBaseCommandUtil;->sendMsg(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public startAutoUpload(Z)V
    .locals 2

    .line 922
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "----startAutoUpload---"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "nettest"

    invoke-static {v1, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 925
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->uploadTimerStart()V

    goto :goto_0

    .line 928
    :cond_0
    invoke-virtual {p0}, Lcom/mtxny/ibms/Web;->uploadTimerStop()V

    :goto_0
    return-void
.end method

.method public uploadTimerStart()V
    .locals 7

    .line 933
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->uploadTimer:Ljava/util/Timer;

    if-nez v0, :cond_0

    .line 934
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->uploadTimer:Ljava/util/Timer;

    .line 936
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->uploadTimerTask:Ljava/util/TimerTask;

    if-nez v0, :cond_1

    .line 937
    new-instance v0, Lcom/mtxny/ibms/Web$5;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/Web$5;-><init>(Lcom/mtxny/ibms/Web;)V

    iput-object v0, p0, Lcom/mtxny/ibms/Web;->uploadTimerTask:Ljava/util/TimerTask;

    .line 981
    :cond_1
    iget-object v1, p0, Lcom/mtxny/ibms/Web;->uploadTimer:Ljava/util/Timer;

    iget-object v2, p0, Lcom/mtxny/ibms/Web;->uploadTimerTask:Ljava/util/TimerTask;

    const-wide/16 v3, 0x3e8

    const-wide/16 v5, 0x1388

    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method public uploadTimerStop()V
    .locals 2

    .line 985
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->uploadTimer:Ljava/util/Timer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 986
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 987
    iput-object v1, p0, Lcom/mtxny/ibms/Web;->uploadTimer:Ljava/util/Timer;

    .line 989
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Web;->uploadTimerTask:Ljava/util/TimerTask;

    if-eqz v0, :cond_1

    .line 990
    invoke-virtual {v0}, Ljava/util/TimerTask;->cancel()Z

    .line 991
    iput-object v1, p0, Lcom/mtxny/ibms/Web;->uploadTimerTask:Ljava/util/TimerTask;

    :cond_1
    const/4 v0, 0x0

    .line 993
    iput v0, p0, Lcom/mtxny/ibms/Web;->timerCount:I

    return-void
.end method

.method public webCallH5(Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V
    .locals 1

    .line 1297
    new-instance v0, Lcom/mtxny/ibms/Web$8;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/mtxny/ibms/Web$8;-><init>(Lcom/mtxny/ibms/Web;Ljava/lang/String;Ljava/lang/String;Lcom/mtxny/ibms/Web$CallBack;)V

    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/Web;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

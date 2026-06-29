.class public Lcom/mtxny/ibms/zxingnew/ScanActivity;
.super Lcom/mtxny/ibms/base/BaseAct;
.source "ScanActivity.java"

# interfaces
.implements Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$Delegate;


# static fields
.field private static final REQUEST_CODE_CHOOSE_QRCODE_FROM_GALLERY:I = 0x29a

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mQRCodeView:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

.field private type:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 30
    const-class v0, Lcom/mtxny/ibms/zxingnew/ScanActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Lcom/mtxny/ibms/base/BaseAct;-><init>()V

    const-string v0, ""

    .line 34
    iput-object v0, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->type:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Lcom/mtxny/ibms/zxingnew/ScanActivity;)Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;
    .locals 0

    .line 28
    iget-object p0, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->mQRCodeView:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    return-object p0
.end method

.method private vibrate()V
    .locals 3

    const-string v0, "vibrator"

    .line 91
    invoke-virtual {p0, v0}, Lcom/mtxny/ibms/zxingnew/ScanActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    const-wide/16 v1, 0xc8

    .line 92
    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V

    return-void
.end method


# virtual methods
.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 134
    invoke-super {p0, p1, p2, p3}, Lcom/mtxny/ibms/base/BaseAct;->onActivityResult(IILandroid/content/Intent;)V

    .line 136
    iget-object p3, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->mQRCodeView:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    invoke-virtual {p3}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->showScanRect()V

    const/4 p3, -0x1

    if-ne p2, p3, :cond_0

    const/16 p2, 0x29a

    if-ne p1, p2, :cond_0

    .line 145
    new-instance p1, Lcom/mtxny/ibms/zxingnew/ScanActivity$3;

    invoke-direct {p1, p0}, Lcom/mtxny/ibms/zxingnew/ScanActivity$3;-><init>(Lcom/mtxny/ibms/zxingnew/ScanActivity;)V

    const/4 p2, 0x0

    new-array p2, p2, [Ljava/lang/Void;

    .line 159
    invoke-virtual {p1, p2}, Lcom/mtxny/ibms/zxingnew/ScanActivity$3;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_0
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 37
    invoke-super {p0, p1}, Lcom/mtxny/ibms/base/BaseAct;->onCreate(Landroid/os/Bundle;)V

    .line 39
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/ScanActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_0

    const-string v0, "type"

    const-string v1, ""

    .line 41
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->type:Ljava/lang/String;

    :cond_0
    const p1, 0x7f0c001f

    .line 44
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/zxingnew/ScanActivity;->setContentView(I)V

    .line 45
    invoke-virtual {p0, p0}, Lcom/mtxny/ibms/zxingnew/ScanActivity;->addActivity(Landroid/app/Activity;)V

    .line 46
    invoke-static {p0}, Lbutterknife/ButterKnife;->bind(Landroid/app/Activity;)Lbutterknife/Unbinder;

    .line 47
    invoke-static {p0}, Lcom/mtxny/ibms/util/StatusBarUtil;->immersive(Landroid/app/Activity;)V

    const p1, 0x7f090115

    .line 49
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/zxingnew/ScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/mtxny/ibms/zxingnew/ScanActivity$1;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/zxingnew/ScanActivity$1;-><init>(Lcom/mtxny/ibms/zxingnew/ScanActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090347

    .line 56
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/zxingnew/ScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    const/4 v0, 0x1

    .line 57
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 58
    new-instance v0, Lcom/mtxny/ibms/zxingnew/ScanActivity$2;

    invoke-direct {v0, p0}, Lcom/mtxny/ibms/zxingnew/ScanActivity$2;-><init>(Lcom/mtxny/ibms/zxingnew/ScanActivity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f09037f

    .line 65
    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/zxingnew/ScanActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/zxingnew/qrcode/zxing/ZXingView;

    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->mQRCodeView:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    .line 66
    invoke-virtual {p1, p0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->setDelegate(Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$Delegate;)V

    .line 68
    iget-object p1, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->mQRCodeView:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->startSpot()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 86
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->mQRCodeView:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->onDestroy()V

    .line 87
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onDestroy()V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 119
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onResume()V

    .line 121
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->mQRCodeView:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    if-eqz v0, :cond_0

    .line 122
    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->startSpotAndShowRect()V

    :cond_0
    return-void
.end method

.method public onScanQRCodeOpenCameraError()V
    .locals 2

    .line 128
    sget-object v0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->TAG:Ljava/lang/String;

    const-string v1, "\u6253\u5f00\u76f8\u673a\u51fa\u9519"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onScanQRCodeSuccess(Ljava/lang/String;)V
    .locals 3

    .line 97
    sget-object v0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onScanQRCodeSuccess result:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 98
    invoke-direct {p0}, Lcom/mtxny/ibms/zxingnew/ScanActivity;->vibrate()V

    .line 99
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->mQRCodeView:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->startSpotAndShowRect()V

    .line 101
    new-instance v0, Lcom/mtxny/ibms/bean/ScanResultBean;

    invoke-direct {v0}, Lcom/mtxny/ibms/bean/ScanResultBean;-><init>()V

    .line 102
    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->type:Ljava/lang/String;

    const-string v2, "alarm"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    .line 103
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/ScanResultBean;->setType(I)V

    goto :goto_0

    .line 104
    :cond_0
    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->type:Ljava/lang/String;

    const-string v2, "list"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x2

    .line 105
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/ScanResultBean;->setType(I)V

    goto :goto_0

    .line 106
    :cond_1
    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->type:Ljava/lang/String;

    const-string v2, "searchlist"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x3

    .line 107
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/ScanResultBean;->setType(I)V

    goto :goto_0

    .line 108
    :cond_2
    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->type:Ljava/lang/String;

    const-string v2, "login"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x4

    .line 109
    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/bean/ScanResultBean;->setType(I)V

    .line 111
    :cond_3
    :goto_0
    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/bean/ScanResultBean;->setResult(Ljava/lang/String;)V

    .line 112
    invoke-static {}, Lorg/greenrobot/eventbus/EventBus;->getDefault()Lorg/greenrobot/eventbus/EventBus;

    move-result-object p1

    invoke-virtual {p1, v0}, Lorg/greenrobot/eventbus/EventBus;->post(Ljava/lang/Object;)V

    .line 114
    invoke-virtual {p0}, Lcom/mtxny/ibms/zxingnew/ScanActivity;->finish()V

    return-void
.end method

.method protected onStart()V
    .locals 1

    .line 73
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onStart()V

    .line 74
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->mQRCodeView:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->startCamera()V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity;->mQRCodeView:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    invoke-virtual {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->stopCamera()V

    .line 81
    invoke-super {p0}, Lcom/mtxny/ibms/base/BaseAct;->onStop()V

    return-void
.end method

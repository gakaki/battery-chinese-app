.class Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$2;
.super Ljava/lang/Object;
.source "QRCodeView.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;)V
    .locals 0

    .line 256
    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$2;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 259
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$2;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    iget-object v0, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$2;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    iget-boolean v0, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mSpotAble:Z

    if-eqz v0, :cond_0

    .line 260
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$2;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    iget-object v0, v0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->mCamera:Landroid/hardware/Camera;

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView$2;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->setOneShotPreviewCallback(Landroid/hardware/Camera$PreviewCallback;)V

    :cond_0
    return-void
.end method

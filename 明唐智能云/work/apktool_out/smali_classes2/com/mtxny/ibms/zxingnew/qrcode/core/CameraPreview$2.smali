.class Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$2;
.super Ljava/lang/Object;
.source "CameraPreview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$2;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$2;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-static {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->access$000(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)Landroid/hardware/Camera;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$2;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-static {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->access$100(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$2;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-static {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->access$200(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$2;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-static {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->access$300(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 114
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$2;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-static {v0}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->access$000(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)Landroid/hardware/Camera;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$2;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    iget-object v1, v1, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->autoFocusCB:Landroid/hardware/Camera$AutoFocusCallback;

    invoke-virtual {v0, v1}, Landroid/hardware/Camera;->autoFocus(Landroid/hardware/Camera$AutoFocusCallback;)V

    :cond_0
    return-void
.end method

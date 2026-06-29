.class Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$3;
.super Ljava/lang/Object;
.source "CameraPreview.java"

# interfaces
.implements Landroid/hardware/Camera$AutoFocusCallback;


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

    .line 119
    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$3;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAutoFocus(ZLandroid/hardware/Camera;)V
    .locals 2

    .line 121
    iget-object p1, p0, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview$3;->this$0:Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;

    invoke-static {p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->access$400(Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;)Ljava/lang/Runnable;

    move-result-object p2

    const-wide/16 v0, 0x3e8

    invoke-virtual {p1, p2, v0, v1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/CameraPreview;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

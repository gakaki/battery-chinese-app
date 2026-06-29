.class public final LOooO/OooO00o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic OooO00o:Lcom/xtao/barcodescan/view/ScanActionMenuView;


# direct methods
.method public constructor <init>(Lcom/xtao/barcodescan/view/ScanActionMenuView;)V
    .locals 0

    .line 1
    iput-object p1, p0, LOooO/OooO00o;->OooO00o:Lcom/xtao/barcodescan/view/ScanActionMenuView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    iget-object p1, p0, LOooO/OooO00o;->OooO00o:Lcom/xtao/barcodescan/view/ScanActionMenuView;

    .line 1
    iget-object p1, p1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0oo:LOooO/OooO0Oo;

    if-eqz p1, :cond_1

    .line 2
    check-cast p1, LOooO0oO/OooO0O0;

    .line 3
    iget-object p1, p1, LOooO0oO/OooO0O0;->OooO00o:Lcom/xtao/barcodescan/ui/ScanPreviewActivity;

    .line 4
    iget-boolean v0, p1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0O0:Z

    if-eqz v0, :cond_0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0O0:Z

    iget-object v1, p1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO:Lcom/xtao/barcodescan/view/ScanActionMenuView;

    .line 6
    iget-object v2, v1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0O0:Landroid/widget/ImageView;

    .line 7
    sget v3, Lcom/xtao/barcodescan/R$drawable;->mn_icon_scan_flash_light_off:I

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v2, v1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0OO:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO:LOooO0o/OooO0OO;

    .line 8
    iget-object v1, v1, LOooO0o/OooO0OO;->OooOOo:Ljava/lang/String;

    .line 9
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 10
    iget-object p1, p1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    .line 11
    iget-object p1, p1, LOooO0o0/OooO0o0;->OooO0OO:Landroidx/camera/core/Camera;

    if-eqz p1, :cond_1

    .line 12
    invoke-interface {p1}, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;

    move-result-object p1

    invoke-interface {p1, v0}, Landroidx/camera/core/CameraControl;->enableTorch(Z)Lcom/google/common/util/concurrent/ListenableFuture;

    return-void

    :cond_0
    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0O0:Z

    iget-object v1, p1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO:Lcom/xtao/barcodescan/view/ScanActionMenuView;

    .line 14
    iget-object v2, v1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0O0:Landroid/widget/ImageView;

    .line 15
    sget v3, Lcom/xtao/barcodescan/R$drawable;->mn_icon_scan_flash_light_on:I

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    iget-object v2, v1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO0OO:Landroid/widget/TextView;

    iget-object v1, v1, Lcom/xtao/barcodescan/view/ScanActionMenuView;->OooO:LOooO0o/OooO0OO;

    .line 16
    iget-object v1, v1, LOooO0o/OooO0OO;->OooOOoo:Ljava/lang/String;

    .line 17
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 18
    iget-object p1, p1, Lcom/xtao/barcodescan/ui/ScanPreviewActivity;->OooO0Oo:LOooO0o0/OooO0o0;

    .line 19
    iget-object p1, p1, LOooO0o0/OooO0o0;->OooO0OO:Landroidx/camera/core/Camera;

    if-eqz p1, :cond_1

    .line 20
    invoke-interface {p1}, Landroidx/camera/core/Camera;->getCameraControl()Landroidx/camera/core/CameraControl;

    move-result-object p1

    invoke-interface {p1, v0}, Landroidx/camera/core/CameraControl;->enableTorch(Z)Lcom/google/common/util/concurrent/ListenableFuture;

    :cond_1
    return-void
.end method

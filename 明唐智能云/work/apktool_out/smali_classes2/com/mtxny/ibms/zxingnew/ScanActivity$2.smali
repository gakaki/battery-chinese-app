.class Lcom/mtxny/ibms/zxingnew/ScanActivity$2;
.super Ljava/lang/Object;
.source "ScanActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/zxingnew/ScanActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/zxingnew/ScanActivity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/zxingnew/ScanActivity;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity$2;->this$0:Lcom/mtxny/ibms/zxingnew/ScanActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 61
    iget-object p1, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity$2;->this$0:Lcom/mtxny/ibms/zxingnew/ScanActivity;

    invoke-static {p1}, Lcom/mtxny/ibms/zxingnew/ScanActivity;->access$000(Lcom/mtxny/ibms/zxingnew/ScanActivity;)Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/zxingnew/qrcode/core/QRCodeView;->doFocus()V

    return-void
.end method

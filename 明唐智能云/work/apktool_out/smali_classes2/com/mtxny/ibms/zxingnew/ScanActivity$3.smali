.class Lcom/mtxny/ibms/zxingnew/ScanActivity$3;
.super Landroid/os/AsyncTask;
.source "ScanActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/zxingnew/ScanActivity;->onActivityResult(IILandroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/zxingnew/ScanActivity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/zxingnew/ScanActivity;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity$3;->this$0:Lcom/mtxny/ibms/zxingnew/ScanActivity;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 145
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/zxingnew/ScanActivity$3;->doInBackground([Ljava/lang/Void;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/String;
    .locals 0

    const-string p1, ""

    .line 148
    invoke-static {p1}, Lcom/mtxny/ibms/zxingnew/qrcode/zxing/QRCodeDecoder;->syncDecodeQRCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 145
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/zxingnew/ScanActivity$3;->onPostExecute(Ljava/lang/String;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/String;)V
    .locals 2

    .line 153
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 154
    iget-object p1, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity$3;->this$0:Lcom/mtxny/ibms/zxingnew/ScanActivity;

    const-string v0, "\u672a\u53d1\u73b0\u4e8c\u7ef4\u7801"

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 156
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/zxingnew/ScanActivity$3;->this$0:Lcom/mtxny/ibms/zxingnew/ScanActivity;

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

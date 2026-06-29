.class Lcom/mtxny/ibms/Web$3;
.super Landroid/webkit/WebChromeClient;
.source "Web.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Web;->initData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Web;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 558
    iput-object p1, p0, Lcom/mtxny/ibms/Web$3;->this$0:Lcom/mtxny/ibms/Web;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 0

    const/16 p1, 0x64

    if-lt p2, p1, :cond_0

    .line 562
    iget-object p2, p0, Lcom/mtxny/ibms/Web$3;->this$0:Lcom/mtxny/ibms/Web;

    iget-object p2, p2, Lcom/mtxny/ibms/Web;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p2, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 563
    iget-object p1, p0, Lcom/mtxny/ibms/Web$3;->this$0:Lcom/mtxny/ibms/Web;

    iget-object p1, p1, Lcom/mtxny/ibms/Web;->progressBar:Landroid/widget/ProgressBar;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 564
    iget-object p1, p0, Lcom/mtxny/ibms/Web$3;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {p1}, Lcom/mtxny/ibms/Web;->access$400(Lcom/mtxny/ibms/Web;)Lcom/zyao89/view/zloading/ZLoadingDialog;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 565
    iget-object p1, p0, Lcom/mtxny/ibms/Web$3;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {p1}, Lcom/mtxny/ibms/Web;->access$400(Lcom/mtxny/ibms/Web;)Lcom/zyao89/view/zloading/ZLoadingDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/zyao89/view/zloading/ZLoadingDialog;->dismiss()V

    goto :goto_0

    .line 567
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Web$3;->this$0:Lcom/mtxny/ibms/Web;

    iget-object p1, p1, Lcom/mtxny/ibms/Web;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    :cond_1
    :goto_0
    return-void
.end method

.class Lcom/mtxny/ibms/HomeBottomFragment3$7;
.super Landroid/webkit/WebChromeClient;
.source "HomeBottomFragment3.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment3;->initData()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment3;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment3;)V
    .locals 0

    .line 371
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .locals 0

    const/16 p1, 0x64

    if-lt p2, p1, :cond_0

    .line 376
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment3$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    iget-object p2, p2, Lcom/mtxny/ibms/HomeBottomFragment3;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p2, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 377
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment3;->progressBar:Landroid/widget/ProgressBar;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_0

    .line 379
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$7;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment3;->progressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, p2}, Landroid/widget/ProgressBar;->setProgress(I)V

    :goto_0
    return-void
.end method

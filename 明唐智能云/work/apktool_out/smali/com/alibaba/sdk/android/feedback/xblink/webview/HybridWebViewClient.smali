.class public Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;
.super Landroid/webkit/WebViewClient;


# static fields
.field private static final TAG:Ljava/lang/String; = "HybridWebViewClient"


# instance fields
.field protected currentUrl:Ljava/lang/String;

.field private enableTakeDownload:Z

.field protected filter:Lcom/alibaba/sdk/android/feedback/xblink/e/a;

.field private isAppcacheEnabled:Z

.field protected mContext:Landroid/content/Context;

.field private mIsFirst:Z

.field private mStartPageTime:J

.field private mWebViewErrorListener:Lcom/alibaba/sdk/android/feedback/xblink/webview/i;

.field private sdcardChanged:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->filter:Lcom/alibaba/sdk/android/feedback/xblink/e/a;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->sdcardChanged:Z

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->enableTakeDownload:Z

    iput-boolean v1, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->isAppcacheEnabled:Z

    iput-object v0, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->currentUrl:Ljava/lang/String;

    iput-object p1, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->mContext:Landroid/content/Context;

    return-void
.end method

.method private doubleDownResponse(Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/sdk/android/feedback/xblink/a/d;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method private wrapperResponse(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;)Lcom/alibaba/sdk/android/feedback/xblink/a/d;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method


# virtual methods
.method public enableTakeDownload(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->enableTakeDownload:Z

    return-void
.end method

.method public getUrlFilter()Lcom/alibaba/sdk/android/feedback/xblink/e/a;
    .locals 1

    iget-object v0, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->filter:Lcom/alibaba/sdk/android/feedback/xblink/e/a;

    return-object v0
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Page finish: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "HybridWebViewClient"

    invoke-static {v1, v0}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    move-object v0, p1

    check-cast v0, Lcom/alibaba/sdk/android/feedback/xblink/webview/XBHybridWebView;

    const/16 v1, 0x191

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/alibaba/sdk/android/feedback/xblink/webview/XBHybridWebView;->onMessage(ILjava/lang/Object;)V

    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/f/h;->a()Lcom/alibaba/sdk/android/feedback/xblink/f/h;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/alibaba/sdk/android/feedback/xblink/f/h;->a(Landroid/webkit/WebView;Ljava/lang/String;)V

    iget-boolean p1, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->mIsFirst:Z

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->mIsFirst:Z

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    :cond_1
    return-void
.end method

.method public onPageStarted(Landroid/webkit/WebView;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 2

    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a()Z

    move-result p3

    if-eqz p3, :cond_0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Page start: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "HybridWebViewClient"

    invoke-static {v0, p3}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->mStartPageTime:J

    const/4 p3, 0x1

    iput-boolean p3, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->mIsFirst:Z

    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->isAppcacheEnabled:Z

    iput-object p2, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->currentUrl:Ljava/lang/String;

    check-cast p1, Lcom/alibaba/sdk/android/feedback/xblink/webview/XBHybridWebView;

    const/16 p2, 0x190

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lcom/alibaba/sdk/android/feedback/xblink/webview/XBHybridWebView;->onMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public onReceivedError(Landroid/webkit/WebView;ILjava/lang/String;Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Receive error, code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "; desc: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "; url: "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "HybridWebViewClient"

    invoke-static {v0, p3}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {p1}, Landroid/webkit/WebView;->getUrl()Ljava/lang/String;

    move-result-object p3

    if-eqz p3, :cond_1

    invoke-virtual {p3, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    :cond_1
    check-cast p1, Lcom/alibaba/sdk/android/feedback/xblink/webview/XBHybridWebView;

    const/16 p3, 0x192

    invoke-virtual {p1, p3, p4}, Lcom/alibaba/sdk/android/feedback/xblink/webview/XBHybridWebView;->onMessage(ILjava/lang/Object;)V

    :cond_2
    const/4 p1, -0x2

    if-eq p2, p1, :cond_3

    sget-boolean p1, Lcom/alibaba/sdk/android/feedback/xblink/b/c;->c:Z

    :cond_3
    iget-object p1, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->mWebViewErrorListener:Lcom/alibaba/sdk/android/feedback/xblink/webview/i;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Lcom/alibaba/sdk/android/feedback/xblink/webview/i;->onReceivedError()V

    :cond_4
    return-void
.end method

.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 1

    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a()Z

    move-result p1

    if-eqz p1, :cond_0

    if-eqz p3, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Receive ssl error: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Landroid/net/http/SslError;->getPrimaryError()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "HybridWebViewClient"

    invoke-static {p3, p1}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->e(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-static {}, Lcom/alibaba/sdk/android/feedback/a/b;->m()I

    move-result p1

    const/4 p3, 0x2

    if-ne p1, p3, :cond_1

    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->cancel()V

    :goto_0
    return-void
.end method

.method public setUrlFilter(Lcom/alibaba/sdk/android/feedback/xblink/e/a;)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->filter:Lcom/alibaba/sdk/android/feedback/xblink/e/a;

    return-void
.end method

.method public setWebViewErrorListener(Lcom/alibaba/sdk/android/feedback/xblink/webview/i;)V
    .locals 0

    iput-object p1, p0, Lcom/alibaba/sdk/android/feedback/xblink/webview/HybridWebViewClient;->mWebViewErrorListener:Lcom/alibaba/sdk/android/feedback/xblink/webview/i;

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 0

    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 1

    invoke-static {}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->a()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "shouldOverrideUrlLoading: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "HybridWebViewClient"

    invoke-static {p2, p1}, Lcom/alibaba/sdk/android/feedback/xblink/i/g;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

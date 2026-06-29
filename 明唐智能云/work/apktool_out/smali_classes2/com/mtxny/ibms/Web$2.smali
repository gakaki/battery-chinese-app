.class Lcom/mtxny/ibms/Web$2;
.super Landroid/webkit/WebViewClient;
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

    .line 500
    iput-object p1, p0, Lcom/mtxny/ibms/Web$2;->this$0:Lcom/mtxny/ibms/Web;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceivedSslError(Landroid/webkit/WebView;Landroid/webkit/SslErrorHandler;Landroid/net/http/SslError;)V
    .locals 0

    .line 553
    invoke-virtual {p2}, Landroid/webkit/SslErrorHandler;->proceed()V

    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .locals 0

    .line 547
    invoke-static {}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->getInstance()Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;

    move-result-object p1

    invoke-virtual {p1, p2}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->interceptRequest(Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 4

    .line 506
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/16 v2, 0x15

    if-lt v0, v2, :cond_3

    .line 507
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    .line 508
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "----uri----"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "test"

    invoke-static {v3, v2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    iget-object v2, p0, Lcom/mtxny/ibms/Web$2;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v2}, Lcom/mtxny/ibms/Web;->access$200(Lcom/mtxny/ibms/Web;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 510
    iget-object v2, p0, Lcom/mtxny/ibms/Web$2;->this$0:Lcom/mtxny/ibms/Web;

    invoke-virtual {v2, v0}, Lcom/mtxny/ibms/Web;->bleParseParams(Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 512
    invoke-static {}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->getInstance()Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;

    move-result-object v0

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->loadUrl(Landroid/webkit/WebView;Ljava/lang/String;)V

    goto :goto_0

    .line 514
    :cond_0
    iget-object v2, p0, Lcom/mtxny/ibms/Web$2;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v2, v0}, Lcom/mtxny/ibms/Web;->access$300(Lcom/mtxny/ibms/Web;Landroid/net/Uri;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 515
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_0
    const-string v2, "weixin://"

    .line 518
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 519
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string p2, "android.intent.action.VIEW"

    .line 520
    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 521
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 522
    iget-object p2, p0, Lcom/mtxny/ibms/Web$2;->this$0:Lcom/mtxny/ibms/Web;

    invoke-virtual {p2, p1}, Lcom/mtxny/ibms/Web;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return v1

    :cond_1
    const-string v2, "https://wx.tenpay.com"

    .line 529
    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 530
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    const-string v2, "https://app.mtbms.com/"

    const-string v3, "Referer"

    .line 531
    invoke-interface {p2, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 532
    invoke-virtual {p1, v0, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;Ljava/util/Map;)V

    return v1

    .line 536
    :cond_2
    invoke-static {}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->getInstance()Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;

    move-result-object v0

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p2

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->loadUrl(Landroid/webkit/WebView;Ljava/lang/String;)V

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    return p1

    :cond_3
    :goto_0
    return v1
.end method

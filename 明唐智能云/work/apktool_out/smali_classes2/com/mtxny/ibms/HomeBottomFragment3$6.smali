.class Lcom/mtxny/ibms/HomeBottomFragment3$6;
.super Landroid/webkit/WebViewClient;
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

    .line 322
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .locals 0

    .line 366
    invoke-super {p0, p1, p2}, Landroid/webkit/WebViewClient;->shouldInterceptRequest(Landroid/webkit/WebView;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .locals 2

    .line 327
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    .line 328
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 330
    :cond_0
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 332
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "shouldOverrideUrlLoading: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "test"

    invoke-static {v0, p2}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment3$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-static {p2, p1}, Lcom/mtxny/ibms/HomeBottomFragment3;->access$300(Lcom/mtxny/ibms/HomeBottomFragment3;Ljava/lang/String;)Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_1

    return v0

    .line 337
    :cond_1
    invoke-static {}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->getInstance()Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;

    move-result-object p2

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    iget-object v1, v1, Lcom/mtxny/ibms/HomeBottomFragment3;->webview:Landroid/webkit/WebView;

    invoke-virtual {p2, v1, p1}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->loadUrl(Landroid/webkit/WebView;Ljava/lang/String;)V

    return v0
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 2

    .line 343
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "shouldOverrideUrlLoading: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "test"

    invoke-static {v0, p1}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 344
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-static {p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment3;->access$300(Lcom/mtxny/ibms/HomeBottomFragment3;Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    return v0

    .line 348
    :cond_0
    invoke-static {}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->getInstance()Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;

    move-result-object p1

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$6;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    iget-object v1, v1, Lcom/mtxny/ibms/HomeBottomFragment3;->webview:Landroid/webkit/WebView;

    invoke-virtual {p1, v1, p2}, Lren/yale/android/cachewebviewlib/WebViewCacheInterceptorInst;->loadUrl(Landroid/webkit/WebView;Ljava/lang/String;)V

    return v0
.end method

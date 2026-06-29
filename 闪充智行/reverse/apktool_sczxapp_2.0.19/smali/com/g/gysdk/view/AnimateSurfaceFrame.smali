.class public Lcom/g/gysdk/view/AnimateSurfaceFrame;
.super Landroid/widget/FrameLayout;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private a:Landroid/webkit/WebView;

.field private b:Lcom/g/gysdk/view/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->b:Lcom/g/gysdk/view/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/g/gysdk/view/a;->a()V

    iput-object v1, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->b:Lcom/g/gysdk/view/a;

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->a:Landroid/webkit/WebView;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    iput-object v1, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->a:Landroid/webkit/WebView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    return-void

    :catchall_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-void
.end method

.method public a(Lcom/g/gysdk/cta/ELoginThemeConfig;)V
    .locals 6

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/g/gysdk/cta/ELoginThemeConfig;->getBuilder()Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getAuthGifBGUriPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/g/gysdk/cta/ELoginThemeConfig;->getBuilder()Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getAuthVideoBGPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/AnimateSurfaceFrame;->setVisibility(I)V

    invoke-virtual {p1}, Lcom/g/gysdk/cta/ELoginThemeConfig;->getBuilder()Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getAuthVideoBGPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, -0x1

    if-nez v1, :cond_1

    new-instance v0, Lcom/g/gysdk/view/a;

    invoke-virtual {p0}, Lcom/g/gysdk/view/AnimateSurfaceFrame;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/g/gysdk/view/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->b:Lcom/g/gysdk/view/a;

    invoke-virtual {v0, p1}, Lcom/g/gysdk/view/a;->a(Lcom/g/gysdk/cta/ELoginThemeConfig;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v0, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->b:Lcom/g/gysdk/view/a;

    invoke-virtual {p0, v0, p1}, Lcom/g/gysdk/view/AnimateSurfaceFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/g/gysdk/cta/ELoginThemeConfig;->getBuilder()Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getAuthGifBGUriPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    new-instance v2, Landroid/webkit/WebView;

    invoke-virtual {p0}, Lcom/g/gysdk/view/AnimateSurfaceFrame;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->a:Landroid/webkit/WebView;

    invoke-virtual {p0, v2, v1}, Lcom/g/gysdk/view/AnimateSurfaceFrame;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->a:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    iget-object v1, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->a:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setHorizontalScrollBarEnabled(Z)V

    iget-object v1, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->a:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setSavePassword(Z)V

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setDisplayZoomControls(Z)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setSupportZoom(Z)V

    invoke-virtual {v1, v0}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    iget-object v1, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->a:Landroid/webkit/WebView;

    new-instance v2, Landroid/webkit/WebViewClient;

    invoke-direct {v2}, Landroid/webkit/WebViewClient;-><init>()V

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    iget-object v1, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->a:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    invoke-virtual {p1}, Lcom/g/gysdk/cta/ELoginThemeConfig;->getBuilder()Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getAuthGifBGUriPath()Ljava/lang/String;

    move-result-object v1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "<HTML><body style=\"margin:0;\"><div align=\"center\" style=\"margin:0;\"><img border=\"none\" width=\"100%\" height=\"100%\" src= "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " margin=\"0px\"></div></body>"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lcom/g/gysdk/view/AnimateSurfaceFrame;->a:Landroid/webkit/WebView;

    const-string v4, "utf-8"

    const/4 v5, 0x0

    const-string v3, "text/html"

    invoke-virtual/range {v0 .. v5}, Landroid/webkit/WebView;->loadDataWithBaseURL(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void

    :cond_3
    :goto_0
    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/g/gysdk/view/AnimateSurfaceFrame;->setVisibility(I)V

    return-void
.end method

.class Lio/dcloud/common/util/AppRuntime$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/common/util/AppRuntime;->applyWebViewDarkMode(Landroid/content/Context;Landroid/webkit/WebView;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$webView:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/webkit/WebView;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/common/util/AppRuntime$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lio/dcloud/common/util/AppRuntime$1;->val$webView:Landroid/webkit/WebView;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_4

    iget-object v1, p0, Lio/dcloud/common/util/AppRuntime$1;->val$context:Landroid/content/Context;

    .line 2
    invoke-static {v1}, Lio/dcloud/common/util/AppRuntime;->getAppDarkMode(Landroid/content/Context;)Z

    move-result v1

    iget-object v2, p0, Lio/dcloud/common/util/AppRuntime$1;->val$context:Landroid/content/Context;

    .line 3
    invoke-virtual {v2}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    const/4 v3, 0x2

    const/4 v4, 0x0

    const/16 v5, 0x21

    const/4 v6, 0x1

    if-lt v2, v5, :cond_1

    const-string v7, "ALGORITHMIC_DARKENING"

    .line 4
    invoke-static {v7}, Landroidx/webkit/WebViewFeature;->isFeatureSupported(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1

    if-eqz v1, :cond_0

    .line 6
    invoke-static {v3}, Landroidx/appcompat/app/AppCompatDelegate;->setDefaultNightMode(I)V

    iget-object v1, p0, Lio/dcloud/common/util/AppRuntime$1;->val$webView:Landroid/webkit/WebView;

    .line 7
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-static {v1, v6}, Landroidx/webkit/WebSettingsCompat;->setAlgorithmicDarkeningAllowed(Landroid/webkit/WebSettings;Z)V

    goto :goto_0

    .line 9
    :cond_0
    invoke-static {v6}, Landroidx/appcompat/app/AppCompatDelegate;->setDefaultNightMode(I)V

    iget-object v1, p0, Lio/dcloud/common/util/AppRuntime$1;->val$webView:Landroid/webkit/WebView;

    .line 10
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-static {v1, v4}, Landroidx/webkit/WebSettingsCompat;->setAlgorithmicDarkeningAllowed(Landroid/webkit/WebSettings;Z)V

    goto :goto_0

    :cond_1
    const-string v7, "FORCE_DARK"

    .line 12
    invoke-static {v7}, Landroidx/webkit/WebViewFeature;->isFeatureSupported(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    if-eqz v1, :cond_2

    iget-object v1, p0, Lio/dcloud/common/util/AppRuntime$1;->val$webView:Landroid/webkit/WebView;

    .line 14
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-static {v1, v3}, Landroidx/webkit/WebSettingsCompat;->setForceDark(Landroid/webkit/WebSettings;I)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lio/dcloud/common/util/AppRuntime$1;->val$webView:Landroid/webkit/WebView;

    .line 16
    invoke-virtual {v1}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    invoke-static {v1, v4}, Landroidx/webkit/WebSettingsCompat;->setForceDark(Landroid/webkit/WebSettings;I)V

    :cond_3
    :goto_0
    if-ge v2, v5, :cond_4

    const/16 v1, 0x20

    if-ge v0, v1, :cond_4

    const-string v0, "FORCE_DARK_STRATEGY"

    .line 19
    invoke-static {v0}, Landroidx/webkit/WebViewFeature;->isFeatureSupported(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lio/dcloud/common/util/AppRuntime$1;->val$webView:Landroid/webkit/WebView;

    .line 20
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    invoke-static {v0, v6}, Landroidx/webkit/WebSettingsCompat;->setForceDarkStrategy(Landroid/webkit/WebSettings;I)V

    :cond_4
    return-void
.end method

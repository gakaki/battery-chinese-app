.class public Lcom/g/gysdk/view/ELoginWebActivity;
.super Landroid/app/Activity;


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# instance fields
.field private a:Landroid/widget/RelativeLayout;

.field private b:Landroid/widget/RelativeLayout;

.field private c:Landroid/widget/ImageButton;

.field private d:Landroid/widget/TextView;

.field private e:Landroid/webkit/WebView;

.field private f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

.field private g:Z

.field private h:I

.field private i:Landroid/content/res/Resources$Theme;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->g:Z

    iput v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->h:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->i:Landroid/content/res/Resources$Theme;

    return-void
.end method

.method static synthetic a(Lcom/g/gysdk/view/ELoginWebActivity;)Landroid/webkit/WebView;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    return-object p0
.end method

.method private a()V
    .locals 2

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/b;->g()Lcom/g/gysdk/cta/ELoginThemeConfig;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-direct {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;-><init>()V

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig;->getBuilder()Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    :try_start_0
    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_web_bg_layout:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginWebActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->a:Landroid/widget/RelativeLayout;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_nav_layout:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginWebActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->b:Landroid/widget/RelativeLayout;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_nav_back:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginWebActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->c:Landroid/widget/ImageButton;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_nav_title:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginWebActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->d:Landroid/widget/TextView;

    sget v0, Lcom/g/gysdk/R$id;->gy_e_login_web:I

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginWebActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    const-string v1, "\u9875\u9762\u5143\u7d20\u52a0\u8f7d\u5f02\u5e38"

    invoke-static {v1}, Lcom/g/gysdk/a/au;->b(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/g/gysdk/a/au;->b(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->finish()V

    :goto_1
    invoke-direct {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->b()V

    invoke-direct {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->c()V

    return-void
.end method

.method private b()V
    .locals 4

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isNavTextNormal()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->d:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNavWebViewText()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->d:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "title"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :goto_1
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->d:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNavWebViewTextColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->d:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNavWebViewTextSize()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->d:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getNavWebViewTextTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->a:Landroid/widget/RelativeLayout;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getAuthBGImgPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isPrivacyNavGone()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->b:Landroid/widget/RelativeLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto :goto_2

    :cond_1
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->b:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyNavColor()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isPrivacyNavTransparent()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->b:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :cond_2
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->b:Landroid/widget/RelativeLayout;

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v3}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyNavHeight()I

    move-result v3

    int-to-float v3, v3

    invoke-static {v2, v3}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginWebActivity;->b:Landroid/widget/RelativeLayout;

    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_2
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyNavReturnWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyNavReturnHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->height:I

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyNavReturnImgOffsetX()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isPrivacyReturnImgCenterInVertical()Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0x11

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    goto :goto_3

    :cond_3
    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyNavReturnImgOffsetY()I

    move-result v2

    int-to-float v2, v2

    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    :goto_3
    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->c:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v2}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyNavReturnImgPath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/g/gysdk/cta/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->c:Landroid/widget/ImageButton;

    new-instance v1, Lcom/g/gysdk/view/ELoginWebActivity$1;

    invoke-direct {v1, p0}, Lcom/g/gysdk/view/ELoginWebActivity$1;-><init>(Lcom/g/gysdk/view/ELoginWebActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u534f\u8bae\u754c\u9762\u52a0\u8f7d\u52a8\u6001\u914d\u7f6e\u5f02\u5e38:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Object;)V

    return-void
.end method

.method private c()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setSavePassword(Z)V

    iget-object v3, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    new-instance v4, Landroid/webkit/WebViewClient;

    invoke-direct {v4}, Landroid/webkit/WebViewClient;-><init>()V

    invoke-virtual {v3, v4}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    invoke-virtual {v0, v2}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDatabaseEnabled(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setAppCacheEnabled(Z)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    const-string v2, "searchBoxJavaBridge_"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    const-string v2, "accessibility"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    const-string v2, "accessibilityTraversal"

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->removeJavascriptInterface(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    invoke-virtual {v1, v0}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u52a0\u8f7d\u534f\u8bae\u5f02\u5e38:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->finish()V

    return-void
.end method

.method public static start(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/g/gysdk/view/ELoginWebActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const-string v1, "url"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "title"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    invoke-static {p0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {}, Lcom/g/gysdk/cta/b;->a()Lcom/g/gysdk/cta/b;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/g/gysdk/cta/b;->onAuthWebActivityCreate(Landroid/app/Activity;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->g:Z

    iget p1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->h:I

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lcom/g/gysdk/view/ELoginWebActivity;->setTheme(I)V

    iput v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->h:I

    :cond_0
    iget-object p1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->i:Landroid/content/res/Resources$Theme;

    if-eqz p1, :cond_1

    invoke-virtual {p0, p1}, Lcom/g/gysdk/view/ELoginWebActivity;->setTheme(Landroid/content/res/Resources$Theme;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->i:Landroid/content/res/Resources$Theme;

    :cond_1
    sget p1, Lcom/g/gysdk/R$layout;->gy_activity_e_login_web:I

    invoke-virtual {p0, p1}, Lcom/g/gysdk/view/ELoginWebActivity;->setContentView(I)V

    invoke-virtual {p0, v0}, Lcom/g/gysdk/view/ELoginWebActivity;->setFinishOnTouchOutside(Z)V

    invoke-direct {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->a()V

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->removeAllViews()V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    :goto_0
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    const/4 v0, 0x1

    const/4 v1, 0x4

    if-ne p1, v1, :cond_0

    :try_start_0
    iget-object v2, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Landroid/webkit/WebView;->canGoBack()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->e:Landroid/webkit/WebView;

    invoke-virtual {v1}, Landroid/webkit/WebView;->goBack()V

    return v0

    :catchall_0
    move-exception v0

    goto :goto_0

    :cond_0
    if-ne p1, v1, :cond_1

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->finish()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :goto_0
    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    :cond_1
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method protected onResume()V
    .locals 7

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    :try_start_0
    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    invoke-virtual {p0}, Lcom/g/gysdk/view/ELoginWebActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/high16 v1, 0x8000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isDialogTheme()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isWebViewDialogTheme()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getDialogWidth()I

    move-result v2

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getDialogHeight()I

    move-result v3

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getDialogX()I

    move-result v4

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getDialogY()I

    move-result v5

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isDialogBottom()Z

    move-result v6

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/g/gysdk/cta/a;->a(Landroid/app/Activity;IIIIZ)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-void

    :catchall_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method protected onStart()V
    .locals 2

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyStatusBarColor()Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v1}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->getPrivacyNavigationBarColor()Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0, v1, p0}, Lcom/g/gysdk/cta/a;->a(Ljava/lang/Integer;Ljava/lang/Integer;Landroid/app/Activity;)V

    iget-object v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->f:Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;

    invoke-virtual {v0}, Lcom/g/gysdk/cta/ELoginThemeConfig$Builder;->isPrivacyisLightColor()Z

    move-result v0

    invoke-static {v0, p0}, Lcom/g/gysdk/cta/a;->a(ZLandroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/g/gysdk/a/au;->a(Ljava/lang/Throwable;)V

    return-void
.end method

.method public setTheme(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->g:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroid/app/Activity;->setTheme(I)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->h:I

    return-void

    :cond_0
    iput p1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->h:I

    return-void
.end method

.method public setTheme(Landroid/content/res/Resources$Theme;)V
    .locals 1

    iget-boolean v0, p0, Lcom/g/gysdk/view/ELoginWebActivity;->g:Z

    if-eqz v0, :cond_0

    invoke-super {p0, p1}, Landroid/app/Activity;->setTheme(Landroid/content/res/Resources$Theme;)V

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->i:Landroid/content/res/Resources$Theme;

    return-void

    :cond_0
    iput-object p1, p0, Lcom/g/gysdk/view/ELoginWebActivity;->i:Landroid/content/res/Resources$Theme;

    return-void
.end method

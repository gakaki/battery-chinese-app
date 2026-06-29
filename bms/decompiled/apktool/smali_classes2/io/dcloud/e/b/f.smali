.class public Lio/dcloud/e/b/f;
.super Ljava/lang/Object;

# interfaces
.implements Lio/dcloud/common/DHInterface/IAppInfo;


# instance fields
.field protected a:Landroid/app/Activity;

.field protected b:Lio/dcloud/common/DHInterface/IWebAppRootView;

.field private c:Lio/dcloud/common/DHInterface/IOnCreateSplashView;

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I

.field protected i:Z

.field private j:Z

.field private k:I

.field l:Lio/dcloud/common/adapter/util/ViewRect;

.field m:Lio/dcloud/common/util/AppStatusBarManager;

.field public n:Ljava/lang/String;

.field public o:Ljava/lang/String;

.field protected p:Z

.field protected q:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    iput-object v0, p0, Lio/dcloud/e/b/f;->b:Lio/dcloud/common/DHInterface/IWebAppRootView;

    iput-object v0, p0, Lio/dcloud/e/b/f;->c:Lio/dcloud/common/DHInterface/IOnCreateSplashView;

    const/4 v1, 0x0

    iput v1, p0, Lio/dcloud/e/b/f;->d:I

    iput v1, p0, Lio/dcloud/e/b/f;->e:I

    iput v1, p0, Lio/dcloud/e/b/f;->f:I

    iput v1, p0, Lio/dcloud/e/b/f;->g:I

    iput v1, p0, Lio/dcloud/e/b/f;->h:I

    iput-boolean v1, p0, Lio/dcloud/e/b/f;->i:Z

    iput-boolean v1, p0, Lio/dcloud/e/b/f;->j:Z

    iput v1, p0, Lio/dcloud/e/b/f;->k:I

    .line 23
    new-instance v2, Lio/dcloud/common/adapter/util/ViewRect;

    invoke-direct {v2}, Lio/dcloud/common/adapter/util/ViewRect;-><init>()V

    iput-object v2, p0, Lio/dcloud/e/b/f;->l:Lio/dcloud/common/adapter/util/ViewRect;

    const-string v2, "none"

    iput-object v2, p0, Lio/dcloud/e/b/f;->n:Ljava/lang/String;

    iput-object v0, p0, Lio/dcloud/e/b/f;->o:Ljava/lang/String;

    iput-boolean v1, p0, Lio/dcloud/e/b/f;->p:Z

    iput-boolean v1, p0, Lio/dcloud/e/b/f;->q:Z

    return-void
.end method


# virtual methods
.method a(Landroid/app/Activity;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/e/b/f;->m:Lio/dcloud/common/util/AppStatusBarManager;

    if-nez v0, :cond_0

    .line 2
    new-instance v0, Lio/dcloud/common/util/AppStatusBarManager;

    invoke-direct {v0, p1, p0}, Lio/dcloud/common/util/AppStatusBarManager;-><init>(Landroid/app/Activity;Lio/dcloud/e/b/f;)V

    iput-object v0, p0, Lio/dcloud/e/b/f;->m:Lio/dcloud/common/util/AppStatusBarManager;

    :cond_0
    iput-object p1, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    return-void
.end method

.method public checkSelfPermission(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    iget-object v0, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    .line 1
    invoke-static {v0, p1, p2}, Lio/dcloud/common/adapter/util/PermissionUtil;->checkSelfPermission(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public clearMaskLayerCount()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lio/dcloud/e/b/f;->k:I

    return-void
.end method

.method public getActivity()Landroid/app/Activity;
    .locals 1

    iget-object v0, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    return-object v0
.end method

.method public getAppViewRect()Lio/dcloud/common/adapter/util/ViewRect;
    .locals 1

    iget-object v0, p0, Lio/dcloud/e/b/f;->l:Lio/dcloud/common/adapter/util/ViewRect;

    return-object v0
.end method

.method public getInt(I)I
    .locals 1

    if-eqz p1, :cond_2

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    iget p1, p0, Lio/dcloud/e/b/f;->e:I

    goto :goto_0

    :cond_1
    iget p1, p0, Lio/dcloud/e/b/f;->h:I

    goto :goto_0

    :cond_2
    iget p1, p0, Lio/dcloud/e/b/f;->d:I

    :goto_0
    return p1
.end method

.method public getMaskLayerCount()I
    .locals 1

    iget v0, p0, Lio/dcloud/e/b/f;->k:I

    return v0
.end method

.method public getOnCreateSplashView()Lio/dcloud/common/DHInterface/IOnCreateSplashView;
    .locals 1

    iget-object v0, p0, Lio/dcloud/e/b/f;->c:Lio/dcloud/common/DHInterface/IOnCreateSplashView;

    return-object v0
.end method

.method public getRequestedOrientation()I
    .locals 1

    iget-object v0, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    .line 1
    invoke-virtual {v0}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v0

    return v0
.end method

.method public isFullScreen()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/e/b/f;->i:Z

    return v0
.end method

.method public isVerticalScreen()Z
    .locals 2

    iget-object v0, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    .line 1
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public obtainWebAppRootView()Lio/dcloud/common/DHInterface/IWebAppRootView;
    .locals 1

    iget-object v0, p0, Lio/dcloud/e/b/f;->b:Lio/dcloud/common/DHInterface/IWebAppRootView;

    return-object v0
.end method

.method public requestPermissions([Ljava/lang/String;I)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    .line 1
    invoke-static {v0, p1, p2}, Lio/dcloud/common/adapter/util/PermissionUtil;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method

.method public setFullScreen(Z)V
    .locals 2

    .line 1
    sget-boolean v0, Lio/dcloud/common/util/BaseInfo;->sGlobalFullScreen:Z

    if-eq v0, p1, :cond_2

    iput-boolean p1, p0, Lio/dcloud/e/b/f;->i:Z

    iget-object v0, p0, Lio/dcloud/e/b/f;->m:Lio/dcloud/common/util/AppStatusBarManager;

    if-eqz v0, :cond_0

    .line 4
    invoke-virtual {p0}, Lio/dcloud/e/b/f;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lio/dcloud/common/util/AppStatusBarManager;->setFullScreen(Landroid/app/Activity;Z)V

    :cond_0
    iget-boolean v0, p0, Lio/dcloud/e/b/f;->i:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x2

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    .line 6
    :goto_0
    invoke-virtual {p0, v0}, Lio/dcloud/e/b/f;->updateScreenInfo(I)V

    .line 8
    :cond_2
    sput-boolean p1, Lio/dcloud/common/util/BaseInfo;->sGlobalFullScreen:Z

    return-void
.end method

.method public setMaskLayer(Z)V
    .locals 0

    iput-boolean p1, p0, Lio/dcloud/e/b/f;->j:Z

    if-eqz p1, :cond_0

    iget p1, p0, Lio/dcloud/e/b/f;->k:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lio/dcloud/e/b/f;->k:I

    goto :goto_0

    :cond_0
    iget p1, p0, Lio/dcloud/e/b/f;->k:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lio/dcloud/e/b/f;->k:I

    if-gez p1, :cond_1

    const/4 p1, 0x0

    iput p1, p0, Lio/dcloud/e/b/f;->k:I

    :cond_1
    :goto_0
    return-void
.end method

.method public setOnCreateSplashView(Lio/dcloud/common/DHInterface/IOnCreateSplashView;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/e/b/f;->c:Lio/dcloud/common/DHInterface/IOnCreateSplashView;

    return-void
.end method

.method public setRequestedOrientation(I)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    .line 23
    invoke-virtual {v0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    return-void
.end method

.method public setRequestedOrientation(Ljava/lang/String;)V
    .locals 3

    .line 1
    :try_start_0
    new-instance v0, Lio/dcloud/e/b/f$a;

    invoke-direct {v0, p0, p1}, Lio/dcloud/e/b/f$a;-><init>(Lio/dcloud/e/b/f;Ljava/lang/String;)V

    const-wide/16 v1, 0x30

    invoke-static {v0, v1, v2, p1}, Lio/dcloud/common/adapter/util/MessageHandler;->sendMessage(Lio/dcloud/common/adapter/util/MessageHandler$IMessages;JLjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 22
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public setWebAppRootView(Lio/dcloud/common/DHInterface/IWebAppRootView;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/e/b/f;->b:Lio/dcloud/common/DHInterface/IWebAppRootView;

    return-void
.end method

.method public updateScreenInfo(I)V
    .locals 8

    iget-boolean v0, p0, Lio/dcloud/e/b/f;->i:Z

    if-nez v0, :cond_0

    iget v0, p0, Lio/dcloud/e/b/f;->f:I

    if-nez v0, :cond_0

    .line 3
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iget-object v1, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    .line 4
    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 5
    iget v0, v0, Landroid/graphics/Rect;->top:I

    iput v0, p0, Lio/dcloud/e/b/f;->f:I

    if-lez v0, :cond_0

    .line 7
    invoke-virtual {p0}, Lio/dcloud/e/b/f;->getActivity()Landroid/app/Activity;

    move-result-object v0

    sget-object v1, Lio/dcloud/common/util/BaseInfo;->PDR:Ljava/lang/String;

    iget v2, p0, Lio/dcloud/e/b/f;->f:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "StatusBarHeight"

    invoke-static {v0, v1, v3, v2}, Lio/dcloud/common/adapter/util/SP;->setBundleData(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v0, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    .line 10
    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 12
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 13
    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ge v1, v2, :cond_1

    const/4 v5, 0x1

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :goto_0
    iget-object v6, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    .line 17
    invoke-static {v6}, Lio/dcloud/common/util/PdrUtil;->isAllScreenDevice(Landroid/app/Activity;)Z

    move-result v6

    if-eqz v6, :cond_7

    iget-object v7, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    .line 20
    invoke-virtual {v7}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v7

    invoke-interface {v7}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v7

    invoke-virtual {v7, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 21
    iget v7, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v7, v0, :cond_2

    if-eqz v5, :cond_2

    goto :goto_3

    :cond_2
    iget-object v1, p0, Lio/dcloud/e/b/f;->m:Lio/dcloud/common/util/AppStatusBarManager;

    if-eqz v1, :cond_3

    .line 26
    invoke-virtual {v1}, Lio/dcloud/common/util/AppStatusBarManager;->isFullScreenOrImmersive()Z

    move-result v1

    if-nez v1, :cond_3

    iget v1, p0, Lio/dcloud/e/b/f;->f:I

    sub-int/2addr v0, v1

    :cond_3
    move v2, v0

    iget-object v0, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    .line 29
    invoke-static {v0}, Lio/dcloud/common/util/PdrUtil;->isNavigationBarExist(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lio/dcloud/e/b/f;->p:Z

    if-nez v0, :cond_4

    const/4 v0, 0x1

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    iget-object v1, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    .line 31
    invoke-static {v1}, Lio/dcloud/common/util/PdrUtil;->getNavigationBarHeight(Landroid/content/Context;)I

    move-result v1

    iget-object v5, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    .line 32
    invoke-virtual {v5}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v5, v5, Landroid/content/res/Configuration;->orientation:I

    if-ne v5, v4, :cond_5

    if-eqz v0, :cond_6

    sub-int/2addr v2, v1

    goto :goto_2

    :cond_5
    if-eqz v0, :cond_6

    sub-int v1, v7, v1

    goto :goto_3

    :cond_6
    :goto_2
    move v1, v7

    :cond_7
    :goto_3
    iput v2, p0, Lio/dcloud/e/b/f;->e:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_9

    iget-boolean p1, p0, Lio/dcloud/e/b/f;->q:Z

    if-eqz p1, :cond_8

    iget-object p1, p0, Lio/dcloud/e/b/f;->a:Landroid/app/Activity;

    const v0, 0x1020002

    .line 49
    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 50
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    iput v0, p0, Lio/dcloud/e/b/f;->d:I

    .line 51
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    iput p1, p0, Lio/dcloud/e/b/f;->h:I

    goto :goto_5

    :cond_8
    iput v1, p0, Lio/dcloud/e/b/f;->d:I

    iput v2, p0, Lio/dcloud/e/b/f;->h:I

    goto :goto_5

    :cond_9
    if-ne p1, v4, :cond_c

    iput v1, p0, Lio/dcloud/e/b/f;->d:I

    if-eqz v6, :cond_a

    iput v2, p0, Lio/dcloud/e/b/f;->h:I

    goto :goto_5

    :cond_a
    iget-object p1, p0, Lio/dcloud/e/b/f;->m:Lio/dcloud/common/util/AppStatusBarManager;

    .line 62
    invoke-virtual {p1}, Lio/dcloud/common/util/AppStatusBarManager;->isFullScreenOrImmersive()Z

    move-result p1

    if-eqz p1, :cond_b

    goto :goto_4

    :cond_b
    iget v3, p0, Lio/dcloud/e/b/f;->f:I

    :goto_4
    sub-int/2addr v2, v3

    iput v2, p0, Lio/dcloud/e/b/f;->h:I

    goto :goto_5

    :cond_c
    iget-object p1, p0, Lio/dcloud/e/b/f;->b:Lio/dcloud/common/DHInterface/IWebAppRootView;

    if-eqz p1, :cond_d

    .line 65
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebAppRootView;->obtainMainView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    iput p1, p0, Lio/dcloud/e/b/f;->d:I

    iget-object p1, p0, Lio/dcloud/e/b/f;->b:Lio/dcloud/common/DHInterface/IWebAppRootView;

    .line 66
    invoke-interface {p1}, Lio/dcloud/common/DHInterface/IWebAppRootView;->obtainMainView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    iput p1, p0, Lio/dcloud/e/b/f;->h:I

    goto :goto_5

    :cond_d
    iput v1, p0, Lio/dcloud/e/b/f;->d:I

    iput v2, p0, Lio/dcloud/e/b/f;->h:I

    :goto_5
    iget p1, p0, Lio/dcloud/e/b/f;->e:I

    iget v0, p0, Lio/dcloud/e/b/f;->h:I

    if-ge p1, v0, :cond_e

    iput v0, p0, Lio/dcloud/e/b/f;->e:I

    :cond_e
    iget-object p1, p0, Lio/dcloud/e/b/f;->l:Lio/dcloud/common/adapter/util/ViewRect;

    iget v1, p0, Lio/dcloud/e/b/f;->d:I

    .line 76
    invoke-virtual {p1, v1, v0}, Lio/dcloud/common/adapter/util/ViewRect;->onScreenChanged(II)V

    return-void
.end method

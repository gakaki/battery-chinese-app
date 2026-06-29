.class public Lio/dcloud/h/c/c/f/d/c/a;
.super Lio/dcloud/h/c/c/e/b;

# interfaces
.implements Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;


# instance fields
.field private final b:Lio/dcloud/sdk/core/module/DCBaseAOL;

.field private final c:Landroid/app/Activity;

.field protected d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;


# direct methods
.method public static synthetic $r8$lambda$2EPcB3WyuCJJgWDW6tgrajoXK88(Lio/dcloud/h/c/c/f/d/c/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/c/a;->h()V

    return-void
.end method

.method public static synthetic $r8$lambda$E_2l2ykQh5osxX85sITic07nRXo(Lio/dcloud/h/c/c/f/d/c/a;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/dcloud/h/c/c/f/d/c/a;->a(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$RjKqfeZ4X8qkWpsRynLn5XWuY-s(Lio/dcloud/h/c/c/f/d/c/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/c/a;->j()V

    return-void
.end method

.method public static synthetic $r8$lambda$nSc5KdiMjksaGRKla34EmCvJZ5U(Lio/dcloud/h/c/c/f/d/c/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/c/a;->f()V

    return-void
.end method

.method public static synthetic $r8$lambda$ptpqTIY64o15nqoTdTZwtv5r30k(Lio/dcloud/h/c/c/f/d/c/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/c/a;->g()V

    return-void
.end method

.method public static synthetic $r8$lambda$yasMU1ktqdTptmAQ47vcVMqldJE(Lio/dcloud/h/c/c/f/d/c/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/c/a;->i()V

    return-void
.end method

.method public constructor <init>(Lio/dcloud/sdk/core/module/DCBaseAOL;Landroid/app/Activity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lio/dcloud/h/c/c/e/b;-><init>()V

    iput-object p1, p0, Lio/dcloud/h/c/c/f/d/c/a;->b:Lio/dcloud/sdk/core/module/DCBaseAOL;

    iput-object p2, p0, Lio/dcloud/h/c/c/f/d/c/a;->c:Landroid/app/Activity;

    .line 4
    invoke-virtual {p1, p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->a(Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;)V

    return-void
.end method

.method private synthetic a(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1}, Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;->onClosed(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private synthetic f()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;->onClicked()V

    :cond_0
    return-void
.end method

.method private synthetic g()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;->onRenderFail()V

    :cond_0
    return-void
.end method

.method private synthetic h()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;->onRenderSuccess()V

    :cond_0
    return-void
.end method

.method private synthetic i()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;->onShow()V

    :cond_0
    return-void
.end method

.method private synthetic j()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;->onShowError()V

    :cond_0
    return-void
.end method


# virtual methods
.method protected a()Landroid/app/Activity;
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->c:Landroid/app/Activity;

    return-object v0
.end method

.method public a(Landroid/app/Activity;)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->b:Lio/dcloud/sdk/core/module/DCBaseAOL;

    if-eqz v0, :cond_0

    .line 3
    invoke-virtual {v0, p1}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getExpressAdView(Landroid/app/Activity;)Landroid/view/View;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
.end method

.method public a(Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/h/c/c/f/d/c/a;->d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;

    return-void
.end method

.method protected c()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public d()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->b:Lio/dcloud/sdk/core/module/DCBaseAOL;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->destroy()V

    :cond_0
    return-void
.end method

.method public e()Z
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->b:Lio/dcloud/sdk/core/module/DCBaseAOL;

    if-eqz v0, :cond_0

    .line 1
    invoke-virtual {v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public getType()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->b:Lio/dcloud/sdk/core/module/DCBaseAOL;

    if-eqz v0, :cond_0

    .line 1
    invoke-static {}, Lio/dcloud/sdk/core/b/a;->b()Lio/dcloud/sdk/core/b/a;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/h/c/c/f/d/c/a;->b:Lio/dcloud/sdk/core/module/DCBaseAOL;

    invoke-virtual {v1}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/dcloud/sdk/core/b/a;->c(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public k()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->b:Lio/dcloud/sdk/core/module/DCBaseAOL;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->render()V

    :cond_0
    return-void
.end method

.method public onClicked()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->c:Landroid/app/Activity;

    iget-object v1, p0, Lio/dcloud/h/c/c/f/d/c/a;->b:Lio/dcloud/sdk/core/module/DCBaseAOL;

    .line 1
    invoke-virtual {p0, v0, v1}, Lio/dcloud/h/c/c/e/b;->a(Landroid/app/Activity;Lio/dcloud/sdk/core/module/DCBaseAOL;)V

    .line 2
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/c/a$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/c/a$$ExternalSyntheticLambda5;-><init>(Lio/dcloud/h/c/c/f/d/c/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onClosed(Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/c/a$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lio/dcloud/h/c/c/f/d/c/a$$ExternalSyntheticLambda2;-><init>(Lio/dcloud/h/c/c/f/d/c/a;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onRenderFail()V
    .locals 2

    .line 1
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/c/a$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/c/a$$ExternalSyntheticLambda3;-><init>(Lio/dcloud/h/c/c/f/d/c/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onRenderSuccess()V
    .locals 2

    .line 1
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/c/a$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/c/a$$ExternalSyntheticLambda1;-><init>(Lio/dcloud/h/c/c/f/d/c/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onShow()V
    .locals 2

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->c:Landroid/app/Activity;

    iget-object v1, p0, Lio/dcloud/h/c/c/f/d/c/a;->b:Lio/dcloud/sdk/core/module/DCBaseAOL;

    .line 1
    invoke-virtual {p0, v0, v1}, Lio/dcloud/h/c/c/e/b;->b(Landroid/app/Activity;Lio/dcloud/sdk/core/module/DCBaseAOL;)V

    .line 2
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/c/a$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/c/a$$ExternalSyntheticLambda0;-><init>(Lio/dcloud/h/c/c/f/d/c/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onShowError()V
    .locals 2

    .line 1
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/c/a$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/c/a$$ExternalSyntheticLambda4;-><init>(Lio/dcloud/h/c/c/f/d/c/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

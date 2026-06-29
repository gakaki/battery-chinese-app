.class public Lio/dcloud/h/c/c/f/d/b/a;
.super Lio/dcloud/h/c/c/f/d/c/a;

# interfaces
.implements Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;


# direct methods
.method public static synthetic $r8$lambda$70thESQWy1Gt6UfmzOLZPBFuib0(Lio/dcloud/h/c/c/f/d/b/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/b/a;->m()V

    return-void
.end method

.method public static synthetic $r8$lambda$LEmIFF9OXytXM24F9lwBOxCecXE(Lio/dcloud/h/c/c/f/d/b/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/b/a;->o()V

    return-void
.end method

.method public static synthetic $r8$lambda$WQYI0Rubz6Mbneu9mcKhtPDyQU8(Lio/dcloud/h/c/c/f/d/b/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/b/a;->p()V

    return-void
.end method

.method public static synthetic $r8$lambda$WatYNrKwUTttPvPGZfz32EQhKUY(Lio/dcloud/h/c/c/f/d/b/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/b/a;->n()V

    return-void
.end method

.method public static synthetic $r8$lambda$oteZklNFyrJhNL_SVpVfcuR4Efk(Lio/dcloud/h/c/c/f/d/b/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/b/a;->l()V

    return-void
.end method

.method public constructor <init>(Lio/dcloud/sdk/core/module/DCBaseAOL;Landroid/app/Activity;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lio/dcloud/h/c/c/f/d/c/a;-><init>(Lio/dcloud/sdk/core/module/DCBaseAOL;Landroid/app/Activity;)V

    return-void
.end method

.method private synthetic l()V
    .locals 2

    .line 1
    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;

    instance-of v1, v0, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;

    if-eqz v1, :cond_0

    .line 2
    check-cast v0, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;

    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;->onEnd()V

    :cond_0
    return-void
.end method

.method private synthetic m()V
    .locals 2

    .line 1
    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;

    instance-of v1, v0, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;

    if-eqz v1, :cond_0

    .line 2
    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;->onShowError()V

    :cond_0
    return-void
.end method

.method private synthetic n()V
    .locals 2

    .line 1
    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;

    instance-of v1, v0, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;

    if-eqz v1, :cond_0

    .line 2
    check-cast v0, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;

    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;->onPause()V

    :cond_0
    return-void
.end method

.method private synthetic o()V
    .locals 2

    .line 1
    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;

    instance-of v1, v0, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;

    if-eqz v1, :cond_0

    .line 2
    check-cast v0, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;

    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;->onResume()V

    :cond_0
    return-void
.end method

.method private synthetic p()V
    .locals 2

    .line 1
    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/c/a;->d:Lio/dcloud/sdk/core/interfaces/AOLLoader$FeedAOLInteractionListener;

    instance-of v1, v0, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;

    if-eqz v1, :cond_0

    .line 2
    check-cast v0, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;

    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$DrawAOLInteractionListener;->onStart()V

    :cond_0
    return-void
.end method


# virtual methods
.method public onEnd()V
    .locals 2

    .line 1
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/b/a$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/b/a$$ExternalSyntheticLambda0;-><init>(Lio/dcloud/h/c/c/f/d/b/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onError()V
    .locals 2

    .line 1
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/b/a$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/b/a$$ExternalSyntheticLambda3;-><init>(Lio/dcloud/h/c/c/f/d/b/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 1
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/b/a$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/b/a$$ExternalSyntheticLambda2;-><init>(Lio/dcloud/h/c/c/f/d/b/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 1
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/b/a$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/b/a$$ExternalSyntheticLambda4;-><init>(Lio/dcloud/h/c/c/f/d/b/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 1
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/b/a$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/b/a$$ExternalSyntheticLambda1;-><init>(Lio/dcloud/h/c/c/f/d/b/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

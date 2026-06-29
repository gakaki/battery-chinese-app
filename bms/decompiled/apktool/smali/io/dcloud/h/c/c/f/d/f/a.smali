.class public Lio/dcloud/h/c/c/f/d/f/a;
.super Lio/dcloud/h/c/c/e/a;

# interfaces
.implements Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;


# instance fields
.field protected r:Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;

.field protected s:Lio/dcloud/h/c/c/f/a/c;

.field protected t:Lio/dcloud/sdk/core/module/DCBaseAOL;

.field private u:Z

.field private v:Z

.field private w:Z


# direct methods
.method public static synthetic $r8$lambda$6pTDKub7kRfjxEp-qK-PK7dJTxA(Lio/dcloud/h/c/c/f/d/f/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/f/a;->o()V

    return-void
.end method

.method public static synthetic $r8$lambda$HSNrsZ4GPm9F2xNKRy7PhAtJPD0(Lio/dcloud/h/c/c/f/d/f/a;ILjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lio/dcloud/h/c/c/f/d/f/a;->d(ILjava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$I6X7DW8I6_4fUo_2sw95jbm7oXA(Lio/dcloud/h/c/c/f/d/f/a;ILjava/lang/String;Lorg/json/JSONArray;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lio/dcloud/h/c/c/f/d/f/a;->c(ILjava/lang/String;Lorg/json/JSONArray;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LzK2kmtYOtVhSS3DDU0s39Mdr3Y(Lio/dcloud/h/c/c/f/d/f/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/f/a;->r()V

    return-void
.end method

.method public static synthetic $r8$lambda$P99wDgUr2akdltSIsz874oARIGY(Lio/dcloud/h/c/c/f/d/f/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/f/a;->p()V

    return-void
.end method

.method public static synthetic $r8$lambda$UOW48WaE9r47AETBNSojuklA904(Lio/dcloud/h/c/c/f/a/c;)V
    .locals 0

    invoke-static {p0}, Lio/dcloud/h/c/c/f/d/f/a;->a(Lio/dcloud/h/c/c/f/a/c;)V

    return-void
.end method

.method public static synthetic $r8$lambda$V-BhHpyehFb7gLH4o_F7Cn7Ev9w(Lio/dcloud/h/c/c/f/d/f/a;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lio/dcloud/h/c/c/f/d/f/a;->d(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_IMhNGwpf2K5Nav-9JKR21Y2Rtc(Lio/dcloud/h/c/c/f/d/f/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/f/a;->n()V

    return-void
.end method

.method public static synthetic $r8$lambda$j_kvI5ivIuRBH2zWWFlh5tck1Ts(Lio/dcloud/h/c/c/f/d/f/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/f/a;->q()V

    return-void
.end method

.method public static synthetic $r8$lambda$tbHd4bdFdPKSzAPQ5z4Oy4XMUG4(Lio/dcloud/h/c/c/f/d/f/a;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/h/c/c/f/d/f/a;->m()V

    return-void
.end method

.method public static synthetic $r8$lambda$x9FmUs4wPAJKGdE2EU46sxaxutg(Lio/dcloud/h/c/c/f/a/c;)V
    .locals 0

    invoke-static {p0}, Lio/dcloud/h/c/c/f/d/f/a;->b(Lio/dcloud/h/c/c/f/a/c;)V

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lio/dcloud/h/c/c/e/a;-><init>(Landroid/app/Activity;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lio/dcloud/h/c/c/f/d/f/a;->u:Z

    iput-boolean p1, p0, Lio/dcloud/h/c/c/f/d/f/a;->v:Z

    iput-boolean p1, p0, Lio/dcloud/h/c/c/f/d/f/a;->w:Z

    .line 8
    iput p2, p0, Lio/dcloud/h/c/c/e/c;->d:I

    return-void
.end method

.method private static synthetic a(Lio/dcloud/h/c/c/f/a/c;)V
    .locals 3

    if-eqz p0, :cond_0

    const/16 v0, -0x1399

    .line 35
    invoke-static {v0}, Lio/dcloud/sdk/core/util/AOLErrorUtil;->getErrorMsg(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {p0, v0, v1, v2}, Lio/dcloud/h/c/c/f/a/c;->onError(ILjava/lang/String;Lorg/json/JSONArray;)V

    :cond_0
    return-void
.end method

.method private static synthetic b(Lio/dcloud/h/c/c/f/a/c;)V
    .locals 3

    if-eqz p0, :cond_0

    const/16 v0, -0x139d

    .line 1
    invoke-static {v0}, Lio/dcloud/sdk/core/util/AOLErrorUtil;->getErrorMsg(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {p0, v0, v1, v2}, Lio/dcloud/h/c/c/f/a/c;->onError(ILjava/lang/String;Lorg/json/JSONArray;)V

    :cond_0
    return-void
.end method

.method private synthetic c(ILjava/lang/String;Lorg/json/JSONArray;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->s:Lio/dcloud/h/c/c/f/a/c;

    if-eqz v0, :cond_0

    .line 4
    invoke-interface {v0, p1, p2, p3}, Lio/dcloud/h/c/c/f/a/c;->onError(ILjava/lang/String;Lorg/json/JSONArray;)V

    :cond_0
    return-void
.end method

.method private synthetic d(ILjava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->r:Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0, p1, p2}, Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;->onShowError(ILjava/lang/String;)V

    :cond_0
    return-void
.end method

.method private synthetic d(Ljava/util/List;)V
    .locals 3

    if-eqz p1, :cond_0

    .line 3
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x0

    .line 4
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lio/dcloud/sdk/core/module/DCBaseAOL;

    iput-object p1, p0, Lio/dcloud/h/c/c/f/d/f/a;->t:Lio/dcloud/sdk/core/module/DCBaseAOL;

    .line 5
    invoke-virtual {p1, p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->a(Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;)V

    iget-object p1, p0, Lio/dcloud/h/c/c/f/d/f/a;->s:Lio/dcloud/h/c/c/f/a/c;

    if-eqz p1, :cond_1

    .line 7
    invoke-interface {p1}, Lio/dcloud/h/c/c/f/a/c;->onLoaded()V

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lio/dcloud/h/c/c/f/d/f/a;->s:Lio/dcloud/h/c/c/f/a/c;

    if-eqz p1, :cond_1

    const/16 v0, -0x138d

    .line 10
    invoke-static {v0}, Lio/dcloud/sdk/core/util/AOLErrorUtil;->getErrorMsg(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {p1, v0, v1, v2}, Lio/dcloud/h/c/c/f/a/c;->onError(ILjava/lang/String;Lorg/json/JSONArray;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private synthetic m()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->r:Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;->onClick()V

    :cond_0
    return-void
.end method

.method private synthetic n()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->r:Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;->onClose()V

    :cond_0
    return-void
.end method

.method private synthetic o()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->r:Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;->onShow()V

    :cond_0
    return-void
.end method

.method private synthetic p()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->r:Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;->onSkip()V

    :cond_0
    return-void
.end method

.method private synthetic q()V
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->r:Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;

    if-eqz v0, :cond_0

    .line 2
    invoke-interface {v0}, Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;->onVideoPlayEnd()V

    :cond_0
    return-void
.end method

.method private synthetic r()V
    .locals 3

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->r:Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;

    if-eqz v0, :cond_0

    const/16 v1, -0x138e

    .line 2
    invoke-static {v1}, Lio/dcloud/sdk/core/util/AOLErrorUtil;->getErrorMsg(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;->onShowError(ILjava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method protected a(ILjava/lang/String;Lorg/json/JSONArray;)V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->w:Z

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "code:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ";message:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ";detail:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "uniAd-loadError"

    invoke-static {v1, v0}, Lio/dcloud/sdk/poly/base/utils/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1, p2, p3}, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda8;-><init>(Lio/dcloud/h/c/c/f/d/f/a;ILjava/lang/String;Lorg/json/JSONArray;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public a(Landroid/app/Activity;)V
    .locals 2

    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->u:Z

    if-eqz v0, :cond_0

    .line 5
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda6;-><init>(Lio/dcloud/h/c/c/f/d/f/a;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->t:Lio/dcloud/sdk/core/module/DCBaseAOL;

    .line 11
    instance-of v1, v0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;

    if-eqz v1, :cond_1

    .line 12
    check-cast v0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;

    invoke-virtual {v0, p1}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->show(Landroid/app/Activity;)V

    :cond_1
    return-void
.end method

.method public a(Lio/dcloud/sdk/core/entry/DCloudAOLSlot;Lio/dcloud/h/c/c/f/a/c;)V
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->v:Z

    if-eqz v0, :cond_0

    .line 15
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2}, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda3;-><init>(Lio/dcloud/h/c/c/f/a/c;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_0
    iget-boolean v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->w:Z

    if-eqz v0, :cond_1

    .line 22
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda4;

    invoke-direct {v0, p2}, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda4;-><init>(Lio/dcloud/h/c/c/f/a/c;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->u:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->t:Lio/dcloud/sdk/core/module/DCBaseAOL;

    .line 31
    invoke-virtual {p0, p1}, Lio/dcloud/h/c/c/e/c;->a(Lio/dcloud/sdk/core/entry/DCloudAOLSlot;)V

    iput-object p2, p0, Lio/dcloud/h/c/c/f/d/f/a;->s:Lio/dcloud/h/c/c/f/a/c;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/dcloud/h/c/c/f/d/f/a;->w:Z

    .line 34
    invoke-static {}, Lio/dcloud/sdk/poly/base/utils/d;->a()Landroid/os/Handler;

    move-result-object p1

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public a(Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/h/c/c/f/d/f/a;->r:Lio/dcloud/sdk/core/interfaces/AOLLoader$VAOLInteractionListener;

    return-void
.end method

.method protected a(Z)V
    .locals 0

    iput-boolean p1, p0, Lio/dcloud/h/c/c/f/d/f/a;->w:Z

    return-void
.end method

.method protected c(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lio/dcloud/sdk/core/module/DCBaseAOL;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->w:Z

    .line 2
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda1;-><init>(Lio/dcloud/h/c/c/f/d/f/a;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getType()Ljava/lang/String;
    .locals 2

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->t:Lio/dcloud/sdk/core/module/DCBaseAOL;

    if-eqz v0, :cond_0

    .line 1
    invoke-static {}, Lio/dcloud/sdk/core/b/a;->b()Lio/dcloud/sdk/core/b/a;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/h/c/c/f/d/f/a;->t:Lio/dcloud/sdk/core/module/DCBaseAOL;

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

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->t:Lio/dcloud/sdk/core/module/DCBaseAOL;

    if-eqz v0, :cond_0

    .line 2
    invoke-virtual {v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->destroy()V

    :cond_0
    return-void
.end method

.method public l()Z
    .locals 1

    iget-object v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->t:Lio/dcloud/sdk/core/module/DCBaseAOL;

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

.method public onClick()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lio/dcloud/h/c/c/e/a;->a()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/h/c/c/f/d/f/a;->t:Lio/dcloud/sdk/core/module/DCBaseAOL;

    invoke-virtual {p0, v0, v1}, Lio/dcloud/h/c/c/e/b;->a(Landroid/app/Activity;Lio/dcloud/sdk/core/module/DCBaseAOL;)V

    .line 2
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda2;-><init>(Lio/dcloud/h/c/c/f/d/f/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onClose()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->v:Z

    .line 2
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda7;-><init>(Lio/dcloud/h/c/c/f/d/f/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onShow()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->u:Z

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->v:Z

    .line 3
    invoke-virtual {p0}, Lio/dcloud/h/c/c/e/a;->a()Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/h/c/c/f/d/f/a;->t:Lio/dcloud/sdk/core/module/DCBaseAOL;

    invoke-virtual {p0, v0, v1}, Lio/dcloud/h/c/c/e/b;->b(Landroid/app/Activity;Lio/dcloud/sdk/core/module/DCBaseAOL;)V

    .line 4
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda0;-><init>(Lio/dcloud/h/c/c/f/d/f/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onShowError(ILjava/lang/String;)V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->v:Z

    .line 2
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda5;-><init>(Lio/dcloud/h/c/c/f/d/f/a;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onSkip()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->v:Z

    .line 2
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda10;-><init>(Lio/dcloud/h/c/c/f/d/f/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onVideoPlayEnd()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lio/dcloud/h/c/c/f/d/f/a;->v:Z

    .line 2
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lio/dcloud/h/c/c/f/d/f/a$$ExternalSyntheticLambda9;-><init>(Lio/dcloud/h/c/c/f/d/f/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.class public abstract Lio/dcloud/sdk/core/module/DCBaseAOLLoader;
.super Lio/dcloud/sdk/core/module/a;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/sdk/core/module/DCBaseAOLLoader$b;,
        Lio/dcloud/sdk/core/module/DCBaseAOLLoader$a;
    }
.end annotation


# instance fields
.field private B:Z

.field private final C:Landroid/os/Handler;

.field private final D:I

.field private E:I

.field private F:Lio/dcloud/h/c/c/e/a$a;


# direct methods
.method public static synthetic $r8$lambda$xEF88rvpKBKJM00e_ko1TY1UmxI(Lio/dcloud/sdk/core/module/DCBaseAOLLoader;)V
    .locals 0

    invoke-direct {p0}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->B()V

    return-void
.end method

.method public constructor <init>(Lio/dcloud/sdk/core/entry/DCloudAOLSlot;Landroid/app/Activity;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lio/dcloud/sdk/core/module/a;-><init>(Lio/dcloud/sdk/core/entry/DCloudAOLSlot;Landroid/app/Activity;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->B:Z

    const/4 p1, 0x1

    iput p1, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->D:I

    const/16 p1, 0x1388

    iput p1, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->E:I

    const/4 p1, -0x1

    .line 11
    invoke-virtual {p0, p1}, Lio/dcloud/sdk/core/module/a;->c(I)V

    .line 12
    new-instance p1, Lio/dcloud/sdk/core/module/DCBaseAOLLoader$b;

    invoke-static {}, Lio/dcloud/sdk/poly/base/utils/d;->a()Landroid/os/Handler;

    move-result-object p2

    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p0, p2}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader$b;-><init>(Lio/dcloud/sdk/core/module/DCBaseAOLLoader;Landroid/os/Looper;)V

    iput-object p1, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->C:Landroid/os/Handler;

    return-void
.end method

.method private A()Z
    .locals 2

    .line 1
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getSlot()Lio/dcloud/sdk/core/entry/DCloudAOLSlot;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/sdk/core/entry/DCloudAOLSlot;->getType()I

    move-result v0

    const/16 v1, 0xa

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getSlot()Lio/dcloud/sdk/core/entry/DCloudAOLSlot;

    move-result-object v0

    invoke-virtual {v0}, Lio/dcloud/sdk/core/entry/DCloudAOLSlot;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private synthetic B()V
    .locals 2

    .line 1
    :try_start_0
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->load()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    .line 3
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    const/16 v1, -0xfa2

    invoke-virtual {p0, v1, v0}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->loadFail(ILjava/lang/String;)V

    :goto_0
    return-void
.end method

.method static synthetic a(Lio/dcloud/sdk/core/module/DCBaseAOLLoader;)Lio/dcloud/h/c/c/e/a$a;
    .locals 0

    .line 1
    iget-object p0, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->F:Lio/dcloud/h/c/c/e/a$a;

    return-object p0
.end method

.method private z()Z
    .locals 3

    .line 1
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->p()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 2
    invoke-static {}, Lio/dcloud/sdk/core/b/a;->b()Lio/dcloud/sdk/core/b/a;

    move-result-object v0

    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lio/dcloud/sdk/core/b/a;->a(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    .line 4
    :cond_0
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v2, "dcloud"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 6
    :cond_1
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v2, "wm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    :cond_2
    const/4 v0, 0x0

    return v0

    .line 10
    :cond_3
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v2, "sgm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 11
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->q()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/2addr v0, v1

    return v0

    :cond_4
    return v1
.end method


# virtual methods
.method public C()Lio/dcloud/h/c/c/a/c;
    .locals 4

    .line 1
    new-instance v0, Lio/dcloud/h/c/c/a/c;

    invoke-direct {v0}, Lio/dcloud/h/c/c/a/c;-><init>()V

    .line 2
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/a;->x()V

    .line 3
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->p()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/dcloud/h/c/c/a/c;->c(Ljava/lang/String;)Lio/dcloud/h/c/c/a/c;

    move-result-object v1

    iget v2, p0, Lio/dcloud/sdk/core/module/DCBaseAOL;->e:I

    invoke-virtual {v1, v2}, Lio/dcloud/h/c/c/a/c;->a(I)Lio/dcloud/h/c/c/a/c;

    move-result-object v1

    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getSlotId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/dcloud/h/c/c/a/c;->e(Ljava/lang/String;)Lio/dcloud/h/c/c/a/c;

    move-result-object v1

    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/dcloud/h/c/c/a/c;->d(Ljava/lang/String;)Lio/dcloud/h/c/c/a/c;

    move-result-object v1

    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getTid()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/dcloud/h/c/c/a/c;->f(Ljava/lang/String;)Lio/dcloud/h/c/c/a/c;

    move-result-object v1

    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/a;->w()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lio/dcloud/h/c/c/a/c;->a(J)Lio/dcloud/h/c/c/a/c;

    .line 4
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/a;->getAdStatus()I

    move-result v1

    invoke-virtual {v0, v1}, Lio/dcloud/h/c/c/a/c;->b(I)Lio/dcloud/h/c/c/a/c;

    .line 5
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->v()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 6
    invoke-static {p0}, Lio/dcloud/sdk/poly/base/utils/a;->a(Lio/dcloud/sdk/core/module/DCBaseAOL;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/dcloud/h/c/c/a/c;->a(Ljava/lang/String;)Lio/dcloud/h/c/c/a/c;

    move-result-object v1

    invoke-static {p0}, Lio/dcloud/sdk/poly/base/utils/a;->b(Lio/dcloud/sdk/core/module/DCBaseAOL;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lio/dcloud/h/c/c/a/c;->b(Ljava/lang/String;)Lio/dcloud/h/c/c/a/c;

    :cond_0
    return-object v0
.end method

.method public a(Lio/dcloud/h/c/c/a/d;)V
    .locals 2

    .line 29
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->m()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->g(Ljava/lang/String;)V

    .line 30
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->k()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lio/dcloud/sdk/core/module/DCBaseAOL;->s:Ljava/lang/String;

    .line 31
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->r()Z

    move-result v0

    invoke-virtual {p0, v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->b(Z)V

    .line 32
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->isSlotSupportBidding()Z

    move-result v0

    if-nez v0, :cond_0

    .line 33
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->c()I

    move-result v0

    invoke-virtual {p0, v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->setBiddingECPM(I)V

    .line 34
    :cond_0
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->l()I

    move-result v0

    iput v0, p0, Lio/dcloud/sdk/core/module/DCBaseAOL;->d:I

    .line 35
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->n()I

    move-result v0

    iput v0, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->E:I

    .line 36
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->e()I

    move-result v0

    iput v0, p0, Lio/dcloud/sdk/core/module/DCBaseAOL;->e:I

    .line 37
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->b()I

    move-result v0

    iput v0, p0, Lio/dcloud/sdk/core/module/DCBaseAOL;->g:I

    .line 38
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->d()I

    move-result v0

    invoke-virtual {p0, v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->setFeedType(I)V

    .line 39
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->g()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->e(Ljava/lang/String;)V

    .line 40
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->p()Z

    move-result v0

    invoke-virtual {p0, v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->a(Z)V

    .line 41
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->j()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->f(Ljava/lang/String;)V

    .line 42
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->h()I

    move-result v0

    invoke-virtual {p0, v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->b(I)V

    .line 43
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->i()Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {p0, v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->a(Lorg/json/JSONObject;)V

    .line 44
    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->a()I

    move-result v0

    invoke-virtual {p0, v0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->a(I)V

    .line 45
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "load sub slot cfg:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lio/dcloud/h/c/c/a/d;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lio/dcloud/sdk/poly/base/utils/e;->d(Ljava/lang/String;)V

    return-void
.end method

.method public a(Lio/dcloud/h/c/c/e/a$a;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->F:Lio/dcloud/h/c/c/e/a$a;

    return-void
.end method

.method public a(Lio/dcloud/sdk/core/adapter/IAdAdapter;Lorg/json/JSONObject;)V
    .locals 0

    return-void
.end method

.method public final a(Ljava/lang/String;Lio/dcloud/sdk/core/adapter/IAdAdapter;Lorg/json/JSONObject;)V
    .locals 0

    .line 49
    invoke-virtual {p0, p1}, Lio/dcloud/sdk/core/module/DCBaseAOL;->b(Ljava/lang/String;)V

    .line 50
    invoke-virtual {p0, p2, p3}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->a(Lio/dcloud/sdk/core/adapter/IAdAdapter;Lorg/json/JSONObject;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 46
    invoke-virtual {p0, p1}, Lio/dcloud/sdk/core/module/DCBaseAOL;->b(Ljava/lang/String;)V

    .line 47
    invoke-virtual {p0, p2}, Lio/dcloud/sdk/core/module/DCBaseAOL;->c(Ljava/lang/String;)V

    .line 48
    invoke-virtual {p0, p1, p2}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->init(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final a(Ljava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    const/4 p1, -0x1

    .line 2
    invoke-virtual {p0, p1}, Lio/dcloud/sdk/core/module/a;->c(I)V

    .line 3
    invoke-direct {p0}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->z()Z

    move-result p1

    const-string v0, ""

    const/16 v1, -0x270f

    if-nez p1, :cond_0

    .line 4
    invoke-virtual {p0, v1, v0}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->loadFail(ILjava/lang/String;)V

    return-void

    .line 7
    :cond_0
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getSlotId()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 8
    invoke-virtual {p0, v1, v0}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->loadFail(ILjava/lang/String;)V

    return-void

    .line 11
    :cond_1
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/a;->startLoadTime()V

    .line 12
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->runOnMain()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 13
    invoke-static {}, Lio/dcloud/sdk/core/util/MainHandlerUtil;->getMainHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader$$ExternalSyntheticLambda0;-><init>(Lio/dcloud/sdk/core/module/DCBaseAOLLoader;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    .line 22
    :cond_2
    :try_start_0
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->load()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 24
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/16 v0, -0xfa2

    invoke-virtual {p0, v0, p1}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->loadFail(ILjava/lang/String;)V

    :goto_0
    iget-object p1, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->C:Landroid/os/Handler;

    iget v0, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->E:I

    int-to-long v0, v0

    const/4 v2, 0x1

    .line 28
    invoke-virtual {p1, v2, v0, v1}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method protected abstract init(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract load()V
.end method

.method public final loadFail(ILjava/lang/String;)V
    .locals 8

    iget-boolean v0, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->B:Z

    if-eqz v0, :cond_0

    return-void

    .line 3
    :cond_0
    invoke-virtual {p0, p1, p2}, Lio/dcloud/sdk/core/module/a;->c(ILjava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->B:Z

    iget-object v1, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->C:Landroid/os/Handler;

    .line 5
    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 6
    invoke-static {}, Lio/dcloud/sdk/poly/base/utils/d;->a()Landroid/os/Handler;

    move-result-object v0

    new-instance v7, Lio/dcloud/sdk/core/module/DCBaseAOLLoader$a;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, v7

    move-object v2, p0

    move v5, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader$a;-><init>(Lio/dcloud/sdk/core/module/DCBaseAOLLoader;Ljava/util/List;IILjava/lang/String;)V

    invoke-virtual {v0, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final loadSuccess()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->A()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, -0x1389

    const-string v1, "\u56de\u8c03\u63a5\u53e3\u8c03\u7528\u5931\u8d25\uff0c\u5e94\u8be5\u4f7f\u7528loadSuccess(List obj)"

    .line 2
    invoke-virtual {p0, v0, v1}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->loadFail(ILjava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 5
    invoke-virtual {p0, v0}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->loadSuccess(Ljava/util/List;)V

    return-void
.end method

.method public final loadSuccess(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lio/dcloud/sdk/core/module/DCBaseAOL;",
            ">;)V"
        }
    .end annotation

    .line 6
    invoke-direct {p0}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->A()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    move-object v2, p1

    iget-boolean p1, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->B:Z

    if-eqz p1, :cond_1

    return-void

    :cond_1
    if-eqz v2, :cond_2

    .line 11
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lio/dcloud/sdk/core/module/DCBaseAOL;

    .line 12
    iget v1, p0, Lio/dcloud/sdk/core/module/DCBaseAOL;->e:I

    iput v1, v0, Lio/dcloud/sdk/core/module/DCBaseAOL;->e:I

    .line 13
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->isSlotSupportBidding()Z

    move-result v1

    invoke-virtual {v0, v1}, Lio/dcloud/sdk/core/module/DCBaseAOL;->b(Z)V

    .line 14
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->r()I

    move-result v1

    invoke-virtual {v0, v1}, Lio/dcloud/sdk/core/module/DCBaseAOL;->setBiddingECPM(I)V

    .line 15
    iget v1, p0, Lio/dcloud/sdk/core/module/DCBaseAOL;->d:I

    iput v1, v0, Lio/dcloud/sdk/core/module/DCBaseAOL;->d:I

    .line 16
    iget v1, p0, Lio/dcloud/sdk/core/module/DCBaseAOL;->g:I

    iput v1, v0, Lio/dcloud/sdk/core/module/DCBaseAOL;->g:I

    .line 17
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getSlotId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/dcloud/sdk/core/module/DCBaseAOL;->g(Ljava/lang/String;)V

    .line 18
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->p()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lio/dcloud/sdk/core/module/DCBaseAOL;->b(Ljava/lang/String;)V

    .line 19
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/DCBaseAOL;->getFeedType()I

    move-result v1

    invoke-virtual {v0, v1}, Lio/dcloud/sdk/core/module/DCBaseAOL;->setFeedType(I)V

    .line 20
    iget-object v1, p0, Lio/dcloud/sdk/core/module/DCBaseAOL;->s:Ljava/lang/String;

    iput-object v1, v0, Lio/dcloud/sdk/core/module/DCBaseAOL;->s:Ljava/lang/String;

    goto :goto_0

    .line 23
    :cond_2
    invoke-virtual {p0}, Lio/dcloud/sdk/core/module/a;->y()V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->B:Z

    iget-object v0, p0, Lio/dcloud/sdk/core/module/DCBaseAOLLoader;->C:Landroid/os/Handler;

    .line 25
    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeMessages(I)V

    .line 26
    invoke-static {}, Lio/dcloud/sdk/poly/base/utils/d;->a()Landroid/os/Handler;

    move-result-object p1

    new-instance v6, Lio/dcloud/sdk/core/module/DCBaseAOLLoader$a;

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lio/dcloud/sdk/core/module/DCBaseAOLLoader$a;-><init>(Lio/dcloud/sdk/core/module/DCBaseAOLLoader;Ljava/util/List;IILjava/lang/String;)V

    invoke-virtual {p1, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected runOnMain()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public setPlatform(Lio/dcloud/sdk/poly/api/Platform;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public show(Landroid/app/Activity;)V
    .locals 0

    return-void
.end method

.method public showIn(Landroid/view/ViewGroup;)V
    .locals 0

    return-void
.end method

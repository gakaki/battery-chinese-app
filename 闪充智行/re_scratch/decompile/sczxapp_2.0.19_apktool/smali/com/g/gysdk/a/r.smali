.class Lcom/g/gysdk/a/r;
.super Lcom/g/gysdk/a/o;


# direct methods
.method constructor <init>()V
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/ax;->c:Lcom/g/gysdk/a/ax;

    invoke-direct {p0, v0}, Lcom/g/gysdk/a/o;-><init>(Lcom/g/gysdk/a/ax;)V

    return-void
.end method


# virtual methods
.method public a(ILcom/g/gysdk/a/o$a;)V
    .locals 6

    invoke-virtual {p0}, Lcom/g/gysdk/a/r;->e()Lcom/g/gysdk/a/w;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lcom/g/gysdk/a/w;->k()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Lcom/g/gysdk/a/v;

    iget-object v1, p0, Lcom/g/gysdk/a/r;->a:Lcom/g/gysdk/a/ax;

    const-string v2, ""

    const-wide/16 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/g/gysdk/a/v;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;JLcom/g/gysdk/a/w;)V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/v;->a(Lcom/g/gysdk/GyErrorCode;)V

    invoke-static {}, Lcom/unicom/online/account/shield/UniAccountHelper;->getInstance()Lcom/unicom/online/account/shield/UniAccountHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/unicom/online/account/shield/UniAccountHelper;->clearCache()Lcom/unicom/online/account/shield/UniAccountHelper;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/g/gysdk/a/r;->a(Lcom/g/gysdk/a/w;)V

    :goto_0
    invoke-interface {p2, v0}, Lcom/g/gysdk/a/o$a;->a(Lcom/g/gysdk/a/v;)V

    return-void

    :cond_1
    :goto_1
    new-instance v0, Lcom/g/gysdk/a/v;

    iget-object v1, p0, Lcom/g/gysdk/a/r;->a:Lcom/g/gysdk/a/ax;

    const-string v2, "\u767b\u5f55-\u672a\u9884\u767b\u5f55"

    const-wide/16 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/g/gysdk/a/v;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;JLcom/g/gysdk/a/w;)V

    goto :goto_0
.end method

.method public a(ILcom/g/gysdk/a/o$b;)V
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/unicom/online/account/shield/UniAccountHelper;->getInstance()Lcom/unicom/online/account/shield/UniAccountHelper;

    move-result-object v2

    new-instance v3, Lcom/g/gysdk/a/r$1;

    invoke-direct {v3, p0, v0, v1, p2}, Lcom/g/gysdk/a/r$1;-><init>(Lcom/g/gysdk/a/r;JLcom/g/gysdk/a/o$b;)V

    invoke-virtual {v2, p1, v3}, Lcom/unicom/online/account/shield/UniAccountHelper;->cuGetToken(ILcom/unicom/online/account/shield/ResultListener;)V

    return-void
.end method

.method public a(Ljava/lang/String;ILcom/g/gysdk/a/o$c;)V
    .locals 7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Lcom/unicom/online/account/shield/UniAccountHelper;->getInstance()Lcom/unicom/online/account/shield/UniAccountHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/unicom/online/account/shield/UniAccountHelper;->clearCache()Lcom/unicom/online/account/shield/UniAccountHelper;

    invoke-static {}, Lcom/unicom/online/account/shield/UniAccountHelper;->getInstance()Lcom/unicom/online/account/shield/UniAccountHelper;

    move-result-object v6

    new-instance v0, Lcom/g/gysdk/a/r$2;

    move-object v1, p0

    move-object v4, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/g/gysdk/a/r$2;-><init>(Lcom/g/gysdk/a/r;JLjava/lang/String;Lcom/g/gysdk/a/o$c;)V

    invoke-virtual {v6, p2, v0}, Lcom/unicom/online/account/shield/UniAccountHelper;->cuMobileAuth(ILcom/unicom/online/account/shield/ResultListener;)V

    return-void
.end method

.method a(Z)V
    .locals 1

    invoke-super {p0, p1}, Lcom/g/gysdk/a/o;->a(Z)V

    invoke-static {}, Lcom/unicom/online/account/shield/UniAccountHelper;->getInstance()Lcom/unicom/online/account/shield/UniAccountHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/unicom/online/account/shield/UniAccountHelper;->setLogEnable(Z)V

    return-void
.end method

.method b()V
    .locals 3

    invoke-static {}, Lcom/unicom/online/account/shield/UniAccountHelper;->getInstance()Lcom/unicom/online/account/shield/UniAccountHelper;

    move-result-object v0

    iget-boolean v1, p0, Lcom/g/gysdk/a/r;->d:Z

    invoke-virtual {v0, v1}, Lcom/unicom/online/account/shield/UniAccountHelper;->setLogEnable(Z)V

    invoke-static {}, Lcom/unicom/online/account/shield/UniAccountHelper;->getInstance()Lcom/unicom/online/account/shield/UniAccountHelper;

    move-result-object v0

    invoke-static {}, Lcom/g/gysdk/a/ab;->a()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/a/r;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/unicom/online/account/shield/UniAccountHelper;->init(Landroid/content/Context;Ljava/lang/String;)Lcom/unicom/online/account/shield/UniAccountHelper;

    invoke-static {}, Lcom/unicom/online/account/shield/UniAccountHelper;->getInstance()Lcom/unicom/online/account/shield/UniAccountHelper;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/unicom/online/account/shield/UniAccountHelper;->setUseCacheFlag(Z)Lcom/unicom/online/account/shield/UniAccountHelper;

    return-void
.end method

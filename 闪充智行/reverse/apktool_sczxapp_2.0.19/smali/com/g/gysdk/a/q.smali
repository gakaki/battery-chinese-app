.class Lcom/g/gysdk/a/q;
.super Lcom/g/gysdk/a/o;

# interfaces
.implements Lcn/com/chinatelecom/account/api/TraceLogger;


# direct methods
.method constructor <init>()V
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/ax;->d:Lcom/g/gysdk/a/ax;

    invoke-direct {p0, v0}, Lcom/g/gysdk/a/o;-><init>(Lcom/g/gysdk/a/ax;)V

    return-void
.end method


# virtual methods
.method public a(ILcom/g/gysdk/a/o$a;)V
    .locals 6

    invoke-virtual {p0}, Lcom/g/gysdk/a/q;->e()Lcom/g/gysdk/a/w;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Lcom/g/gysdk/a/w;->k()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Lcom/g/gysdk/a/v;

    iget-object v1, p0, Lcom/g/gysdk/a/q;->a:Lcom/g/gysdk/a/ax;

    const-string v2, ""

    const-wide/16 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/g/gysdk/a/v;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;JLcom/g/gysdk/a/w;)V

    sget-object p1, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/v;->a(Lcom/g/gysdk/GyErrorCode;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/g/gysdk/a/q;->a(Lcom/g/gysdk/a/w;)V

    :goto_0
    invoke-interface {p2, v0}, Lcom/g/gysdk/a/o$a;->a(Lcom/g/gysdk/a/v;)V

    return-void

    :cond_1
    :goto_1
    new-instance v0, Lcom/g/gysdk/a/v;

    iget-object v1, p0, Lcom/g/gysdk/a/q;->a:Lcom/g/gysdk/a/ax;

    const-string v2, "\u767b\u5f55-\u672a\u9884\u767b\u5f55"

    const-wide/16 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/g/gysdk/a/v;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;JLcom/g/gysdk/a/w;)V

    goto :goto_0
.end method

.method public a(ILcom/g/gysdk/a/o$b;)V
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    new-instance v2, Lcn/com/chinatelecom/account/api/CtSetting;

    invoke-direct {v2}, Lcn/com/chinatelecom/account/api/CtSetting;-><init>()V

    invoke-virtual {v2, p1}, Lcn/com/chinatelecom/account/api/CtSetting;->setTotalTimeout(I)V

    invoke-static {}, Lcn/com/chinatelecom/account/api/CtAuth;->getInstance()Lcn/com/chinatelecom/account/api/CtAuth;

    move-result-object p1

    new-instance v3, Lcom/g/gysdk/a/q$1;

    invoke-direct {v3, p0, v0, v1, p2}, Lcom/g/gysdk/a/q$1;-><init>(Lcom/g/gysdk/a/q;JLcom/g/gysdk/a/o$b;)V

    invoke-virtual {p1, v2, v3}, Lcn/com/chinatelecom/account/api/CtAuth;->requestPreLogin(Lcn/com/chinatelecom/account/api/CtSetting;Lcn/com/chinatelecom/account/api/ResultListener;)V

    return-void
.end method

.method a(Ljava/lang/String;ILcom/g/gysdk/a/o$c;)V
    .locals 7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    new-instance v6, Lcn/com/chinatelecom/account/api/CtSetting;

    invoke-direct {v6}, Lcn/com/chinatelecom/account/api/CtSetting;-><init>()V

    invoke-virtual {v6, p2}, Lcn/com/chinatelecom/account/api/CtSetting;->setTotalTimeout(I)V

    invoke-static {}, Lcn/com/chinatelecom/account/api/CtAuth;->getInstance()Lcn/com/chinatelecom/account/api/CtAuth;

    move-result-object p2

    new-instance v0, Lcom/g/gysdk/a/q$2;

    move-object v1, p0

    move-object v4, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/g/gysdk/a/q$2;-><init>(Lcom/g/gysdk/a/q;JLjava/lang/String;Lcom/g/gysdk/a/o$c;)V

    invoke-virtual {p2, v6, v0}, Lcn/com/chinatelecom/account/api/CtAuth;->requestPreLogin(Lcn/com/chinatelecom/account/api/CtSetting;Lcn/com/chinatelecom/account/api/ResultListener;)V

    return-void
.end method

.method a(Z)V
    .locals 0

    invoke-super {p0, p1}, Lcom/g/gysdk/a/o;->a(Z)V

    if-eqz p1, :cond_0

    move-object p1, p0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    sput-object p1, Lcn/com/chinatelecom/account/api/CtAuth;->mTraceLogger:Lcn/com/chinatelecom/account/api/TraceLogger;

    return-void
.end method

.method b()V
    .locals 5

    invoke-static {}, Lcn/com/chinatelecom/account/api/CtAuth;->getInstance()Lcn/com/chinatelecom/account/api/CtAuth;

    move-result-object v0

    invoke-static {}, Lcom/g/gysdk/a/ab;->a()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/a/q;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/g/gysdk/a/q;->c:Ljava/lang/String;

    iget-boolean v4, p0, Lcom/g/gysdk/a/q;->d:Z

    if-eqz v4, :cond_0

    move-object v4, p0

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    invoke-virtual {v0, v1, v2, v3, v4}, Lcn/com/chinatelecom/account/api/CtAuth;->init(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcn/com/chinatelecom/account/api/TraceLogger;)V

    return-void
.end method

.method public debug(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/g/gysdk/a/q;->d:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, ""

    if-nez p1, :cond_1

    move-object p1, v0

    :cond_1
    if-nez p2, :cond_2

    move-object p2, v0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CtAuth_D "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    return-void
.end method

.method public info(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lcom/g/gysdk/a/q;->d:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, ""

    if-nez p1, :cond_1

    move-object p1, v0

    :cond_1
    if-nez p2, :cond_2

    move-object p2, v0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CtAuth_I "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    return-void
.end method

.method public warn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    .locals 1

    iget-boolean p3, p0, Lcom/g/gysdk/a/q;->d:Z

    if-nez p3, :cond_0

    return-void

    :cond_0
    const-string p3, ""

    if-nez p1, :cond_1

    move-object p1, p3

    :cond_1
    if-nez p2, :cond_2

    move-object p2, p3

    :cond_2
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "CtAuth_W "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    return-void
.end method

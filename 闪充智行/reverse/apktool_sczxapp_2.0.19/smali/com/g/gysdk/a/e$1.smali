.class final Lcom/g/gysdk/a/e$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/a/as$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/e;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    iput-wide p1, p0, Lcom/g/gysdk/a/e$1;->a:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/g/gysdk/a/as;)V
    .locals 5

    const-string v0, "checkRegister start"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/e;->d()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    if-ne v0, v2, :cond_0

    const-string v4, "checkRegister success and not expired"

    invoke-static {v4}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    invoke-static {}, Lcom/g/gysdk/a/e;->e()Z

    move-result v3

    if-eqz v3, :cond_1

    return-void

    :cond_0
    if-ne v0, v1, :cond_1

    const-string v4, "checkRegister success but expired"

    invoke-static {v4}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    :cond_1
    invoke-static {}, Lcom/g/gysdk/a/d;->c()Landroid/content/Context;

    move-result-object v3

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    invoke-static {v3}, Lcom/g/gysdk/a/aw;->b(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "checkRegister http failed because no network"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    new-instance v0, Lcom/g/gysdk/a/e$1$1;

    invoke-direct {v0, p0, v3, p1, v2}, Lcom/g/gysdk/a/e$1$1;-><init>(Lcom/g/gysdk/a/e$1;Landroid/content/Context;Lcom/g/gysdk/a/as;Z)V

    invoke-virtual {v0}, Lcom/g/gysdk/a/e$1$1;->a()V

    return-void

    :cond_3
    const-string v0, "checkRegister http start because has network"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    iget-wide v3, p0, Lcom/g/gysdk/a/e$1;->a:J

    invoke-static {p1, v1, v2, v3, v4}, Lcom/g/gysdk/a/e;->a(Lcom/g/gysdk/a/as;IZJ)V

    return-void
.end method

.method public a(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 2

    instance-of p2, p1, Ljava/lang/Boolean;

    if-eqz p2, :cond_0

    move-object p2, p1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-static {}, Lcom/g/gysdk/a/e;->f()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    if-eqz p2, :cond_1

    const/4 v1, 0x2

    goto :goto_1

    :cond_1
    const/4 v1, 0x3

    :goto_1
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    if-eqz p2, :cond_2

    const-string p1, "checkRegister success"

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/a/t;->c()V

    return-void

    :cond_2
    instance-of p2, p1, Lcom/g/gysdk/b;

    if-eqz p2, :cond_3

    check-cast p1, Lcom/g/gysdk/b;

    invoke-static {p1}, Lcom/g/gysdk/a/e;->a(Lcom/g/gysdk/b;)Lcom/g/gysdk/b;

    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "checkRegister failed, response:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/e;->g()Lcom/g/gysdk/b;

    move-result-object p2

    if-eqz p2, :cond_4

    invoke-static {}, Lcom/g/gysdk/a/e;->g()Lcom/g/gysdk/b;

    move-result-object p2

    invoke-virtual {p2}, Lcom/g/gysdk/b;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_2

    :cond_4
    const-string p2, ""

    :goto_2
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->c(Ljava/lang/String;)V

    return-void
.end method

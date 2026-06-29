.class public abstract Lcom/g/gysdk/a/o;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/g/gysdk/a/o$d;,
        Lcom/g/gysdk/a/o$c;,
        Lcom/g/gysdk/a/o$a;,
        Lcom/g/gysdk/a/o$b;
    }
.end annotation


# instance fields
.field protected final a:Lcom/g/gysdk/a/ax;

.field protected volatile b:Ljava/lang/String;

.field protected volatile c:Ljava/lang/String;

.field protected d:Z

.field private final e:Ljava/lang/String;

.field private final f:Ljava/util/concurrent/atomic/AtomicInteger;

.field private volatile g:Lcom/g/gysdk/a/w;

.field private h:J

.field private i:Z

.field private j:Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lcom/g/gysdk/a/ax;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/g/gysdk/a/o;->b:Ljava/lang/String;

    iput-object v0, p0, Lcom/g/gysdk/a/o;->c:Ljava/lang/String;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lcom/g/gysdk/a/o;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    iput-boolean v1, p0, Lcom/g/gysdk/a/o;->d:Z

    iput-object p1, p0, Lcom/g/gysdk/a/o;->a:Lcom/g/gysdk/a/ax;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ELogin_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/g/gysdk/a/ax;->f:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_INIT"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/g/gysdk/a/o;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/g/gysdk/a/o;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/g/gysdk/a/o;->i:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/g/gysdk/a/o;->h:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/g/gysdk/a/o;->j:Ljava/lang/String;

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/g/gysdk/a/o;->j:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method abstract a(ILcom/g/gysdk/a/o$a;)V
.end method

.method abstract a(ILcom/g/gysdk/a/o$b;)V
.end method

.method final a(Lcom/g/gysdk/a/ae$a;)V
    .locals 8

    iget-object v0, p0, Lcom/g/gysdk/a/o;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p1, Lcom/g/gysdk/a/ae$a;->a:Z

    iput-boolean v0, p0, Lcom/g/gysdk/a/o;->i:Z

    iget-object v0, p0, Lcom/g/gysdk/a/o;->a:Lcom/g/gysdk/a/ax;

    iget-object v1, p1, Lcom/g/gysdk/a/ae$a;->b:Ljava/lang/String;

    iput-object v1, v0, Lcom/g/gysdk/a/ax;->i:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v3, p0, Lcom/g/gysdk/a/o;->a:Lcom/g/gysdk/a/ax;

    iget-object v3, v3, Lcom/g/gysdk/a/ax;->f:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "ELogin_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "_"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/g/gysdk/a/o;->a:Lcom/g/gysdk/a/ax;

    iget-object v6, v6, Lcom/g/gysdk/a/ax;->i:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " init with: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    iget-object v4, p1, Lcom/g/gysdk/a/ae$a;->first:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    iput-object v4, p0, Lcom/g/gysdk/a/o;->b:Ljava/lang/String;

    iget-object p1, p1, Lcom/g/gysdk/a/ae$a;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/g/gysdk/a/o;->c:Ljava/lang/String;

    :try_start_0
    invoke-virtual {p0}, Lcom/g/gysdk/a/o;->b()V

    iget-object p1, p0, Lcom/g/gysdk/a/o;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v4, 0x2

    invoke-virtual {p1, v4}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v0

    iput-wide v6, p0, Lcom/g/gysdk/a/o;->h:J

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " init success"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    sget-boolean p1, Lcom/g/gysdk/a/t;->b:Z

    if-eqz p1, :cond_3

    sget-boolean p1, Lcom/g/gysdk/a/d;->j:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/g/gysdk/a/o;->a:Lcom/g/gysdk/a/ax;

    invoke-virtual {p1}, Lcom/g/gysdk/a/ax;->a()I

    move-result p1

    if-lez p1, :cond_2

    iget-object v4, p0, Lcom/g/gysdk/a/o;->a:Lcom/g/gysdk/a/ax;

    iget-object v4, v4, Lcom/g/gysdk/a/ax;->i:Ljava/lang/String;

    invoke-static {p1, v4}, Lcom/g/gysdk/a/w;->a(ILjava/lang/String;)Lcom/g/gysdk/a/w;

    move-result-object p1

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " do not have preLogin db cache"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    invoke-static {p1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    goto :goto_2

    :cond_0
    invoke-virtual {p1}, Lcom/g/gysdk/a/w;->k()Z

    move-result v4

    if-eqz v4, :cond_1

    iput-object p1, p0, Lcom/g/gysdk/a/o;->g:Lcom/g/gysdk/a/w;

    :cond_1
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " get preLogin cache from db, number="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/g/gysdk/a/w;->i()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", isValid="

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " do not support prelogin db cache"

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_3
    :goto_2
    iget-object p1, p0, Lcom/g/gysdk/a/o;->e:Ljava/lang/String;

    invoke-static {p1}, Lcom/g/gysdk/a/as;->a(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    iget-object v4, p0, Lcom/g/gysdk/a/o;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v6, 0x3

    invoke-virtual {v4, v2, v6}, Ljava/util/concurrent/atomic/AtomicInteger;->compareAndSet(II)Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v0

    iput-wide v6, p0, Lcom/g/gysdk/a/o;->h:J

    invoke-static {p1}, Lcom/g/gysdk/a/ar;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/g/gysdk/a/o;->j:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " init failed"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    iget-object v0, p0, Lcom/g/gysdk/a/o;->e:Ljava/lang/String;

    invoke-static {v0}, Lcom/g/gysdk/a/as;->a(Ljava/lang/String;)V

    throw p1

    :cond_4
    return-void
.end method

.method public a(Lcom/g/gysdk/a/w;)V
    .locals 2

    iput-object p1, p0, Lcom/g/gysdk/a/o;->g:Lcom/g/gysdk/a/w;

    iget-object v0, p0, Lcom/g/gysdk/a/o;->a:Lcom/g/gysdk/a/ax;

    invoke-virtual {v0}, Lcom/g/gysdk/a/ax;->a()I

    move-result v0

    sget-boolean v1, Lcom/g/gysdk/a/t;->b:Z

    if-eqz v1, :cond_1

    if-lez v0, :cond_1

    invoke-static {v0, p1}, Lcom/g/gysdk/a/w;->a(ILcom/g/gysdk/a/w;)V

    const-string v0, "ELogin_"

    if-nez p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/g/gysdk/a/o;->a:Lcom/g/gysdk/a/ax;

    iget-object v0, v0, Lcom/g/gysdk/a/ax;->f:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " clear preLogin cache"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-static {p1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/g/gysdk/a/o;->a:Lcom/g/gysdk/a/ax;

    iget-object v0, v0, Lcom/g/gysdk/a/ax;->f:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " save preLogin cache to db, number="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/g/gysdk/a/w;->i()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    return-void
.end method

.method abstract a(Ljava/lang/String;ILcom/g/gysdk/a/o$c;)V
.end method

.method a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/g/gysdk/a/o$d;)V
    .locals 9

    if-eqz p2, :cond_1

    if-nez p3, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sget-object v8, Lcom/g/gysdk/a/aq$b;->d:Lcom/g/gysdk/a/aq$b;

    new-instance v0, Lcom/g/gysdk/a/o$1;

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move-object v2, p3

    move-object v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/g/gysdk/a/o$1;-><init>(Lcom/g/gysdk/a/o;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/g/gysdk/a/o$d;)V

    invoke-static {v8, v0}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;)V

    return-void

    :cond_1
    :goto_0
    new-instance v0, Lcom/g/gysdk/a/y;

    iget-object v1, p0, Lcom/g/gysdk/a/o;->a:Lcom/g/gysdk/a/ax;

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    const-string v2, "\u6821\u9a8c-\u672a\u53d6token"

    invoke-direct/range {v0 .. v5}, Lcom/g/gysdk/a/y;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;JLjava/lang/String;)V

    invoke-interface {p5, v0}, Lcom/g/gysdk/a/o$d;->a(Lcom/g/gysdk/a/y;)V

    return-void
.end method

.method a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/g/gysdk/a/o;->d:Z

    return-void
.end method

.method abstract b()V
.end method

.method public final c()I
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/o;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method public d()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/o;->e:Ljava/lang/String;

    return-object v0
.end method

.method public e()Lcom/g/gysdk/a/w;
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/o;->g:Lcom/g/gysdk/a/w;

    return-object v0
.end method

.method f()Z
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/d$a;->a:Lcom/g/gysdk/a/d$a;

    invoke-static {v0}, Lcom/g/gysdk/a/d;->a(Lcom/g/gysdk/a/d$a;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Lcom/g/gysdk/a/o;->e()Lcom/g/gysdk/a/w;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/g/gysdk/a/w;->k()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const-string v0, "isPreLoginValid no cache or expired or system Time error"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

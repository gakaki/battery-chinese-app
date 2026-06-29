.class final Lcom/g/gysdk/a/c$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/a/as$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/c;->a(ILcom/g/gysdk/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:J

.field final synthetic b:I

.field final synthetic c:Lcom/g/gysdk/a;


# direct methods
.method constructor <init>(JILcom/g/gysdk/a;)V
    .locals 0

    iput-wide p1, p0, Lcom/g/gysdk/a/c$3;->a:J

    iput p3, p0, Lcom/g/gysdk/a/c$3;->b:I

    iput-object p4, p0, Lcom/g/gysdk/a/c$3;->c:Lcom/g/gysdk/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/g/gysdk/a/as;)V
    .locals 5

    invoke-static {}, Lcom/g/gysdk/a/c;->b()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    new-instance v0, Lcom/g/gysdk/b;

    sget-object v1, Lcom/g/gysdk/GyCode;->PRELOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->SDK_INIT_ERROR:Lcom/g/gysdk/GyErrorCode;

    const-string v3, ""

    invoke-direct {v0, v1, v2, v3}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v0

    iget-wide v1, p0, Lcom/g/gysdk/a/c$3;->a:J

    iget v3, p0, Lcom/g/gysdk/a/c$3;->b:I

    new-instance v4, Lcom/g/gysdk/a/c$3$1;

    invoke-direct {v4, p0, p1}, Lcom/g/gysdk/a/c$3$1;-><init>(Lcom/g/gysdk/a/c$3;Lcom/g/gysdk/a/as;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/g/gysdk/a/t;->a(JILcom/g/gysdk/a/s;)V

    return-void
.end method

.method public a(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 5

    sget-object v0, Lcom/g/gysdk/GyCode;->PRELOGIN_ERROR:Lcom/g/gysdk/GyCode;

    invoke-static {v0, p1, p2}, Lcom/g/gysdk/a/c;->a(Lcom/g/gysdk/GyCode;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/g/gysdk/b;

    move-result-object p1

    const-string p2, "timeout"

    iget v0, p0, Lcom/g/gysdk/a/c$3;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/io/Serializable;)Lcom/g/gysdk/b;

    invoke-virtual {p1}, Lcom/g/gysdk/b;->a()Z

    move-result p2

    if-eqz p2, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "preLogin success, response:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/g/gysdk/b;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "preLogin failed, response:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/g/gysdk/b;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    :goto_0
    invoke-virtual {p1}, Lcom/g/gysdk/b;->d()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    const-string p2, "preLogin"

    const-string v0, ""

    invoke-virtual {p1, p2, v0}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    :cond_1
    const-string p2, "isAuto"

    iget-object v0, p0, Lcom/g/gysdk/a/c$3;->c:Lcom/g/gysdk/a;

    instance-of v0, v0, Lcom/g/gysdk/a/c$a;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/io/Serializable;)Lcom/g/gysdk/b;

    const-string p2, "fetchInfo"

    invoke-static {}, Lcom/g/gysdk/a/ac;->a()Lcom/g/gysdk/a/ac;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ac;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/io/Serializable;)Lcom/g/gysdk/b;

    iget-object p2, p0, Lcom/g/gysdk/a/c$3;->c:Lcom/g/gysdk/a;

    invoke-static {p2, p1}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    invoke-static {}, Lcom/g/gysdk/a/c;->d()Ljava/util/List;

    move-result-object p2

    monitor-enter p2

    :try_start_0
    invoke-static {}, Lcom/g/gysdk/a/c;->e()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {p1}, Lcom/g/gysdk/b;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x2

    goto :goto_1

    :cond_2
    const/4 v1, 0x3

    :goto_1
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    invoke-static {}, Lcom/g/gysdk/a/c;->d()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    monitor-exit p2

    return-void

    :cond_3
    invoke-static {}, Lcom/g/gysdk/a/c;->d()Ljava/util/List;

    move-result-object v0

    invoke-static {}, Lcom/g/gysdk/a/c;->f()[Lcom/g/gysdk/a;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/g/gysdk/a;

    invoke-static {}, Lcom/g/gysdk/a/c;->d()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    monitor-exit p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    array-length p2, v0

    const/4 v1, 0x0

    :goto_2
    if-ge v1, p2, :cond_4

    aget-object v2, v0, v1

    const-string v3, "isAuto"

    instance-of v4, v2, Lcom/g/gysdk/a/c$a;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {p1, v3, v4}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/io/Serializable;)Lcom/g/gysdk/b;

    invoke-static {v2, p1}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.class public Lcom/g/gysdk/a;
.super Ljava/lang/Object;


# instance fields
.field private final a:Lcom/g/gysdk/GyCallBack;

.field private b:Z

.field private final c:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final d:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private e:J


# direct methods
.method public constructor <init>(Lcom/g/gysdk/GyCallBack;Z)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/g/gysdk/a;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/g/gysdk/a;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    iput-object p1, p0, Lcom/g/gysdk/a;->a:Lcom/g/gysdk/GyCallBack;

    iput-boolean p2, p0, Lcom/g/gysdk/a;->b:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/g/gysdk/a;->e:J

    return-void
.end method

.method static synthetic a(Lcom/g/gysdk/a;)Lcom/g/gysdk/GyCallBack;
    .locals 0

    iget-object p0, p0, Lcom/g/gysdk/a;->a:Lcom/g/gysdk/GyCallBack;

    return-object p0
.end method

.method public static a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V
    .locals 1

    const/4 v0, 0x1

    invoke-static {v0, p0, p1}, Lcom/g/gysdk/a;->a(ZLcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void
.end method

.method public static a(ZLcom/g/gysdk/a;Lcom/g/gysdk/b;)V
    .locals 0

    if-nez p1, :cond_0

    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Error callback null!!!"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    return-void

    :cond_0
    invoke-direct {p1, p0, p2}, Lcom/g/gysdk/a;->a(ZLcom/g/gysdk/b;)V

    return-void
.end method

.method private a(ZLcom/g/gysdk/b;)V
    .locals 2

    if-nez p2, :cond_0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "callback response null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/a;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "callback stopped before"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/Throwable;)V

    return-void

    :cond_1
    const/4 v0, 0x1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/g/gysdk/a;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-nez p1, :cond_2

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "callback stopped before2"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/Throwable;)V

    return-void

    :cond_2
    iget-object p1, p0, Lcom/g/gysdk/a;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "callback called before"

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    return-void

    :cond_3
    iget-object p1, p0, Lcom/g/gysdk/a;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_4
    iget-wide v0, p0, Lcom/g/gysdk/a;->e:J

    invoke-virtual {p2, v0, v1}, Lcom/g/gysdk/b;->a(J)V

    iget-object p1, p0, Lcom/g/gysdk/a;->a:Lcom/g/gysdk/GyCallBack;

    if-eqz p1, :cond_5

    sget-object p1, Lcom/g/gysdk/a/aq$b;->b:Lcom/g/gysdk/a/aq$b;

    new-instance v0, Lcom/g/gysdk/a$1;

    invoke-direct {v0, p0, p2}, Lcom/g/gysdk/a$1;-><init>(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    invoke-static {p1, v0}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;)V

    :cond_5
    iget-boolean p1, p0, Lcom/g/gysdk/a;->b:Z

    if-eqz p1, :cond_6

    invoke-virtual {p2}, Lcom/g/gysdk/b;->d()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Lcom/g/gysdk/b;->g()Lcom/g/gysdk/GyErrorCode;

    move-result-object v0

    invoke-virtual {p2}, Lcom/g/gysdk/b;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/g/gysdk/b;->f()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, v0, v1, p2}, Lcom/g/gysdk/a/b;->a(Ljava/lang/String;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_6
    invoke-virtual {p2}, Lcom/g/gysdk/b;->c()Lcom/g/gysdk/GYResponse;

    move-result-object p1

    if-nez p1, :cond_7

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "response.getResponse() == null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/Throwable;)V

    return-void

    :cond_7
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "no biLog, code:"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/g/gysdk/b;->c()Lcom/g/gysdk/GYResponse;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/GYResponse;->getCode()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "response:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/g/gysdk/b;->c()Lcom/g/gysdk/GYResponse;

    move-result-object p2

    invoke-virtual {p2}, Lcom/g/gysdk/GYResponse;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/g/gysdk/a;->e:J

    return-void
.end method

.method public a(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/g/gysdk/a;->b:Z

    return-void
.end method

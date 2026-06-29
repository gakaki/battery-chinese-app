.class public Lcom/g/gysdk/a/b;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/g/gysdk/a/b;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public static a(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/a/a;
    .locals 6

    const-string v0, ""

    if-nez p4, :cond_0

    move-object p4, v0

    :cond_0
    const/16 v1, 0x7c

    const/16 v2, 0x23

    invoke-virtual {p4, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p4

    const/16 v1, 0xa

    invoke-virtual {p4, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p4

    const/16 v1, 0xd

    invoke-virtual {p4, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p4

    if-nez p3, :cond_1

    move-object p3, v0

    :cond_1
    new-instance v0, Lcom/g/gysdk/a/a;

    invoke-direct {v0}, Lcom/g/gysdk/a/a;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/a/a;->b(J)V

    const/4 v1, -0x2

    invoke-static {v1}, Lcom/g/gysdk/a/aw;->a(I)Lcom/g/gysdk/a/ax;

    move-result-object v1

    sget-object v2, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "{GYUID}"

    goto :goto_0

    :cond_2
    sget-object v2, Lcom/g/gysdk/a/d;->h:Ljava/lang/String;

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/g/gysdk/a/d;->e:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/g/gysdk/a/d;->b()Lcom/g/gysdk/a/ak;

    move-result-object v5

    iget-object v5, v5, Lcom/g/gysdk/a/ak;->b:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/g/gysdk/a/d;->d:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/g/gysdk/a/d;->c:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, v1, Lcom/g/gysdk/a/ax;->h:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, v1, Lcom/g/gysdk/a/ax;->i:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/g/gysdk/a/d;->c()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/g/gysdk/a/aw;->e(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_3

    const-string p2, "200"

    :cond_3
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lcom/g/gysdk/a/a;->b()J

    move-result-wide p0

    invoke-virtual {v3, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/g/gysdk/a/d;->c()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/g/gysdk/a/aw;->f(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/g/gysdk/a/am;->b()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/g/gysdk/a/am;->a()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/g/gysdk/a/a;->a(Ljava/lang/String;)V

    return-object v0
.end method

.method public static a()V
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/b;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/g/gysdk/a/aq$b;->c:Lcom/g/gysdk/a/aq$b;

    new-instance v1, Lcom/g/gysdk/a/b$3;

    invoke-direct {v1}, Lcom/g/gysdk/a/b$3;-><init>()V

    invoke-static {v0, v1}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public static a(Lcom/g/gysdk/a/a;)V
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/aq$b;->c:Lcom/g/gysdk/a/aq$b;

    new-instance v1, Lcom/g/gysdk/a/b$1;

    invoke-direct {v1, p0}, Lcom/g/gysdk/a/b$1;-><init>(Lcom/g/gysdk/a/a;)V

    invoke-static {v0, v1}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static a(Ljava/lang/String;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    sget-object v0, Lcom/g/gysdk/a/aq$b;->c:Lcom/g/gysdk/a/aq$b;

    new-instance v1, Lcom/g/gysdk/a/b$2;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/g/gysdk/a/b$2;-><init>(Ljava/lang/String;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic b()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/b;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.class final Lcom/g/gysdk/a/c$4;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/a/as$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/c;->a(ZLcom/g/gysdk/EloginActivityParam;ILcom/g/gysdk/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Z

.field final synthetic b:J

.field final synthetic c:I

.field final synthetic d:Lcom/g/gysdk/EloginActivityParam;

.field final synthetic e:Lcom/g/gysdk/a;


# direct methods
.method constructor <init>(ZJILcom/g/gysdk/EloginActivityParam;Lcom/g/gysdk/a;)V
    .locals 0

    iput-boolean p1, p0, Lcom/g/gysdk/a/c$4;->a:Z

    iput-wide p2, p0, Lcom/g/gysdk/a/c$4;->b:J

    iput p4, p0, Lcom/g/gysdk/a/c$4;->c:I

    iput-object p5, p0, Lcom/g/gysdk/a/c$4;->d:Lcom/g/gysdk/EloginActivityParam;

    iput-object p6, p0, Lcom/g/gysdk/a/c$4;->e:Lcom/g/gysdk/a;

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

    sget-object v1, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->SDK_INIT_ERROR:Lcom/g/gysdk/GyErrorCode;

    const-string v3, ""

    invoke-direct {v0, v1, v2, v3}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v0

    invoke-virtual {v0}, Lcom/g/gysdk/a/t;->e()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Lcom/g/gysdk/b;

    sget-object v1, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->INVALID_PRELOGIN:Lcom/g/gysdk/GyErrorCode;

    const-string v3, "\u9884\u767b\u5f55\u65e0\u6548"

    invoke-direct {v0, v1, v2, v3}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/g/gysdk/a/c$4;->a:Z

    if-nez v0, :cond_2

    sget-object v0, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/a/t;->f()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/g/gysdk/a/d;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "clickOnLogin"

    invoke-static {v3, v0, v1, v2}, Lcom/g/gysdk/a/b;->a(Ljava/lang/String;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v0

    iget-wide v1, p0, Lcom/g/gysdk/a/c$4;->b:J

    iget v3, p0, Lcom/g/gysdk/a/c$4;->c:I

    new-instance v4, Lcom/g/gysdk/a/c$4$1;

    invoke-direct {v4, p0, p1}, Lcom/g/gysdk/a/c$4$1;-><init>(Lcom/g/gysdk/a/c$4;Lcom/g/gysdk/a/as;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/g/gysdk/a/t;->b(JILcom/g/gysdk/a/s;)V

    return-void

    :cond_2
    new-instance v0, Lcom/g/gysdk/b;

    sget-object v1, Lcom/g/gysdk/GyCode;->SUCCESS:Lcom/g/gysdk/GyCode;

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    const-string v3, "\u5f00\u542f\u9875\u9762\u76d1\u542c"

    invoke-direct {v0, v1, v2, v3}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public a(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 1

    sget-object v0, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    invoke-static {v0, p1, p2}, Lcom/g/gysdk/a/c;->a(Lcom/g/gysdk/GyCode;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/g/gysdk/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/b;->a()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {}, Lcom/g/gysdk/a/c;->g()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p2

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    iget-boolean p2, p0, Lcom/g/gysdk/a/c$4;->a:Z

    if-eqz p2, :cond_0

    const-string p1, "login, start UIHelper"

    invoke-static {p1}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/g/gysdk/a/c$4;->d:Lcom/g/gysdk/EloginActivityParam;

    iget p2, p0, Lcom/g/gysdk/a/c$4;->c:I

    iget-object v0, p0, Lcom/g/gysdk/a/c$4;->e:Lcom/g/gysdk/a;

    invoke-static {p1, p2, v0}, Lcom/g/gysdk/view/b;->a(Lcom/g/gysdk/EloginActivityParam;ILcom/g/gysdk/a;)V

    return-void

    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "login success, response:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/g/gysdk/b;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/g/gysdk/a/c;->g()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p2

    const/4 v0, 0x3

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "login failed, response:"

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

    if-nez p2, :cond_2

    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object p2

    invoke-virtual {p2}, Lcom/g/gysdk/a/t;->f()Ljava/lang/String;

    move-result-object p2

    const-string v0, "eLogin"

    invoke-virtual {p1, v0, p2}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    :cond_2
    iget-object p2, p0, Lcom/g/gysdk/a/c$4;->e:Lcom/g/gysdk/a;

    invoke-static {p2, p1}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void
.end method

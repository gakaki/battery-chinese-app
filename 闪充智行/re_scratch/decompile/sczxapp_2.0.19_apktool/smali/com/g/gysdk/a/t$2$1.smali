.class Lcom/g/gysdk/a/t$2$1;
.super Lcom/g/gysdk/a/as$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/t$2;->a(Lcom/g/gysdk/a/v;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/b;

.field final synthetic b:Lcom/g/gysdk/a/v;

.field final synthetic c:Lcom/g/gysdk/a/t$2;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/t$2;Lcom/g/gysdk/b;Lcom/g/gysdk/a/v;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/t$2$1;->c:Lcom/g/gysdk/a/t$2;

    iput-object p2, p0, Lcom/g/gysdk/a/t$2$1;->a:Lcom/g/gysdk/b;

    iput-object p3, p0, Lcom/g/gysdk/a/t$2$1;->b:Lcom/g/gysdk/a/v;

    invoke-direct {p0}, Lcom/g/gysdk/a/as$c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 7

    invoke-static {}, Lcom/g/gysdk/a/e;->b()I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_1

    iget-object p1, p0, Lcom/g/gysdk/a/t$2$1;->c:Lcom/g/gysdk/a/t$2;

    iget-object p1, p1, Lcom/g/gysdk/a/t$2;->a:Lcom/g/gysdk/a/s;

    iget-object p2, p0, Lcom/g/gysdk/a/t$2$1;->a:Lcom/g/gysdk/b;

    invoke-interface {p1, p2}, Lcom/g/gysdk/a/s;->a(Lcom/g/gysdk/b;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-object v0, p0, Lcom/g/gysdk/a/t$2$1;->c:Lcom/g/gysdk/a/t$2;

    iget-wide v0, v0, Lcom/g/gysdk/a/t$2;->b:J

    sub-long/2addr p1, v0

    iget-object v0, p0, Lcom/g/gysdk/a/t$2$1;->c:Lcom/g/gysdk/a/t$2;

    iget v0, v0, Lcom/g/gysdk/a/t$2;->c:I

    add-int/lit8 v0, v0, -0x64

    int-to-long v0, v0

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    iget-object p1, p0, Lcom/g/gysdk/a/t$2$1;->b:Lcom/g/gysdk/a/v;

    invoke-virtual {p1}, Lcom/g/gysdk/a/v;->f()Ljava/lang/String;

    move-result-object v0

    iget-object p1, p0, Lcom/g/gysdk/a/t$2$1;->b:Lcom/g/gysdk/a/v;

    invoke-virtual {p1}, Lcom/g/gysdk/a/v;->c()Ljava/lang/String;

    move-result-object v1

    iget-object p1, p0, Lcom/g/gysdk/a/t$2$1;->b:Lcom/g/gysdk/a/v;

    invoke-virtual {p1}, Lcom/g/gysdk/a/v;->d()J

    move-result-wide v2

    iget-object p1, p0, Lcom/g/gysdk/a/t$2$1;->b:Lcom/g/gysdk/a/v;

    invoke-virtual {p1}, Lcom/g/gysdk/a/v;->e()Lcom/g/gysdk/a/ax;

    move-result-object v4

    iget-object p1, p0, Lcom/g/gysdk/a/t$2$1;->b:Lcom/g/gysdk/a/v;

    invoke-virtual {p1}, Lcom/g/gysdk/a/v;->i()Ljava/lang/String;

    move-result-object v5

    iget-object p1, p0, Lcom/g/gysdk/a/t$2$1;->c:Lcom/g/gysdk/a/t$2;

    iget-object v6, p1, Lcom/g/gysdk/a/t$2;->d:Ljava/lang/String;

    invoke-static/range {v0 .. v6}, Lcom/g/gysdk/a/af;->a(Ljava/lang/String;Ljava/lang/String;JLcom/g/gysdk/a/ax;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    :cond_1
    invoke-static {}, Lcom/g/gysdk/a/e;->a()Lcom/g/gysdk/b;

    move-result-object p1

    if-nez p1, :cond_2

    new-instance p1, Lcom/g/gysdk/b;

    sget-object p2, Lcom/g/gysdk/GyCode;->LOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v0, Lcom/g/gysdk/GyErrorCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyErrorCode;

    const-string v1, "\u6ce8\u518c\u5931\u8d25\u6216\u8d85\u65f6"

    invoke-direct {p1, p2, v0, v1}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    :cond_2
    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object p2

    invoke-virtual {p2}, Lcom/g/gysdk/a/t;->f()Ljava/lang/String;

    move-result-object p2

    const-string v0, "eLogin"

    invoke-virtual {p1, v0, p2}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/b;

    iget-object p2, p0, Lcom/g/gysdk/a/t$2$1;->c:Lcom/g/gysdk/a/t$2;

    iget-object p2, p2, Lcom/g/gysdk/a/t$2;->a:Lcom/g/gysdk/a/s;

    invoke-interface {p2, p1}, Lcom/g/gysdk/a/s;->a(Lcom/g/gysdk/b;)V

    return-void
.end method

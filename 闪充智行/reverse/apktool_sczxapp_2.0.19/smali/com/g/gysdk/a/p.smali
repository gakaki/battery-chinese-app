.class Lcom/g/gysdk/a/p;
.super Lcom/g/gysdk/a/o;


# direct methods
.method constructor <init>()V
    .locals 1

    sget-object v0, Lcom/g/gysdk/a/ax;->b:Lcom/g/gysdk/a/ax;

    invoke-direct {p0, v0}, Lcom/g/gysdk/a/o;-><init>(Lcom/g/gysdk/a/ax;)V

    return-void
.end method


# virtual methods
.method public a(ILcom/g/gysdk/a/o$a;)V
    .locals 10

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p0}, Lcom/g/gysdk/a/p;->e()Lcom/g/gysdk/a/w;

    move-result-object v4

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Lcom/g/gysdk/a/w;->k()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/g/gysdk/a/n;->a()Lcom/g/gysdk/a/n;

    move-result-object v0

    int-to-long v5, p1

    invoke-virtual {v0, v5, v6}, Lcom/g/gysdk/a/n;->a(J)V

    invoke-static {}, Lcom/g/gysdk/a/n;->a()Lcom/g/gysdk/a/n;

    move-result-object p1

    iget-object v6, p0, Lcom/g/gysdk/a/p;->b:Ljava/lang/String;

    iget-object v7, p0, Lcom/g/gysdk/a/p;->c:Ljava/lang/String;

    new-instance v0, Lcom/g/gysdk/a/p$2;

    move-object v1, p0

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/g/gysdk/a/p$2;-><init>(Lcom/g/gysdk/a/p;JLcom/g/gysdk/a/w;Lcom/g/gysdk/a/o$a;)V

    invoke-virtual {p1, v6, v7, v0}, Lcom/g/gysdk/a/n;->b(Ljava/lang/String;Ljava/lang/String;Lcom/cmic/gen/sdk/auth/GenTokenListener;)V

    return-void

    :cond_1
    :goto_0
    move-object v1, p0

    move-object p1, p2

    move-object v9, v4

    new-instance v4, Lcom/g/gysdk/a/v;

    iget-object v5, v1, Lcom/g/gysdk/a/p;->a:Lcom/g/gysdk/a/ax;

    const-string v6, "\u767b\u5f55-\u672a\u9884\u767b\u5f55"

    const-wide/16 v7, 0x0

    invoke-direct/range {v4 .. v9}, Lcom/g/gysdk/a/v;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;JLcom/g/gysdk/a/w;)V

    invoke-interface {p1, v4}, Lcom/g/gysdk/a/o$a;->a(Lcom/g/gysdk/a/v;)V

    return-void
.end method

.method public a(ILcom/g/gysdk/a/o$b;)V
    .locals 5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/g/gysdk/a/n;->a()Lcom/g/gysdk/a/n;

    move-result-object v2

    int-to-long v3, p1

    invoke-virtual {v2, v3, v4}, Lcom/g/gysdk/a/n;->a(J)V

    invoke-static {}, Lcom/g/gysdk/a/n;->a()Lcom/g/gysdk/a/n;

    move-result-object p1

    iget-object v2, p0, Lcom/g/gysdk/a/p;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/g/gysdk/a/p;->c:Ljava/lang/String;

    new-instance v4, Lcom/g/gysdk/a/p$1;

    invoke-direct {v4, p0, v0, v1, p2}, Lcom/g/gysdk/a/p$1;-><init>(Lcom/g/gysdk/a/p;JLcom/g/gysdk/a/o$b;)V

    invoke-virtual {p1, v2, v3, v4}, Lcom/g/gysdk/a/n;->a(Ljava/lang/String;Ljava/lang/String;Lcom/cmic/gen/sdk/auth/GenTokenListener;)V

    return-void
.end method

.method a(Ljava/lang/String;ILcom/g/gysdk/a/o$c;)V
    .locals 8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {}, Lcom/g/gysdk/a/n;->a()Lcom/g/gysdk/a/n;

    move-result-object v0

    int-to-long v4, p2

    invoke-virtual {v0, v4, v5}, Lcom/g/gysdk/a/n;->a(J)V

    invoke-static {}, Lcom/g/gysdk/a/n;->a()Lcom/g/gysdk/a/n;

    move-result-object p2

    iget-object v6, p0, Lcom/g/gysdk/a/p;->b:Ljava/lang/String;

    iget-object v7, p0, Lcom/g/gysdk/a/p;->c:Ljava/lang/String;

    new-instance v0, Lcom/g/gysdk/a/p$3;

    move-object v1, p0

    move-object v4, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/g/gysdk/a/p$3;-><init>(Lcom/g/gysdk/a/p;JLjava/lang/String;Lcom/g/gysdk/a/o$c;)V

    invoke-virtual {p2, v6, v7, v0}, Lcom/g/gysdk/a/n;->c(Ljava/lang/String;Ljava/lang/String;Lcom/cmic/gen/sdk/auth/GenTokenListener;)V

    return-void
.end method

.method a(Z)V
    .locals 0

    invoke-super {p0, p1}, Lcom/g/gysdk/a/o;->a(Z)V

    invoke-static {p1}, Lcom/g/gysdk/a/n;->a(Z)V

    return-void
.end method

.method b()V
    .locals 1

    iget-boolean v0, p0, Lcom/g/gysdk/a/p;->d:Z

    invoke-static {v0}, Lcom/g/gysdk/a/n;->a(Z)V

    invoke-static {}, Lcom/g/gysdk/a/n;->a()Lcom/g/gysdk/a/n;

    return-void
.end method

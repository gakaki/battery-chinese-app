.class Lcom/g/gysdk/a/t$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/a/as$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/t;->a(JILcom/g/gysdk/a/s;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/a/o;

.field final synthetic b:I

.field final synthetic c:Lcom/g/gysdk/a/s;

.field final synthetic d:Lcom/g/gysdk/a/t;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/t;Lcom/g/gysdk/a/o;ILcom/g/gysdk/a/s;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/t$1;->d:Lcom/g/gysdk/a/t;

    iput-object p2, p0, Lcom/g/gysdk/a/t$1;->a:Lcom/g/gysdk/a/o;

    iput p3, p0, Lcom/g/gysdk/a/t$1;->b:I

    iput-object p4, p0, Lcom/g/gysdk/a/t$1;->c:Lcom/g/gysdk/a/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/g/gysdk/a/as;)V
    .locals 4

    iget-object v0, p0, Lcom/g/gysdk/a/t$1;->a:Lcom/g/gysdk/a/o;

    invoke-virtual {v0}, Lcom/g/gysdk/a/o;->c()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    sget-boolean v0, Lcom/g/gysdk/a/t;->b:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/g/gysdk/a/t$1;->a:Lcom/g/gysdk/a/o;

    invoke-virtual {v0}, Lcom/g/gysdk/a/o;->e()Lcom/g/gysdk/a/w;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/g/gysdk/a/w;->k()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "preLogin return cache, fromDisk="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/g/gysdk/a/w;->j()Z

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/g/gysdk/a/w;->l()Lcom/g/gysdk/b;

    move-result-object v2

    invoke-virtual {v0}, Lcom/g/gysdk/a/w;->j()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "isFrom"

    invoke-virtual {v2, v1, v0}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/io/Serializable;)Lcom/g/gysdk/b;

    invoke-virtual {p1, v2}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/g/gysdk/a/t$1;->a:Lcom/g/gysdk/a/o;

    iget v1, p0, Lcom/g/gysdk/a/t$1;->b:I

    new-instance v2, Lcom/g/gysdk/a/t$1$1;

    invoke-direct {v2, p0, p1}, Lcom/g/gysdk/a/t$1$1;-><init>(Lcom/g/gysdk/a/t$1;Lcom/g/gysdk/a/as;)V

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/a/o;->a(ILcom/g/gysdk/a/o$b;)V

    return-void

    :cond_2
    new-instance v0, Lcom/g/gysdk/b;

    sget-object v1, Lcom/g/gysdk/GyCode;->PRELOGIN_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyErrorCode;

    const-string v3, "\u8fd0\u8425\u5546SDK\u521d\u59cb\u5316\u5f02\u5e38"

    invoke-direct {v0, v1, v2, v3}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    return-void
.end method

.method public a(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 0

    invoke-static {p1}, Lcom/g/gysdk/b;->a(Ljava/lang/Object;)Lcom/g/gysdk/b;

    move-result-object p1

    if-nez p1, :cond_0

    sget-object p1, Lcom/g/gysdk/GyCode;->PRELOGIN_ERROR:Lcom/g/gysdk/GyCode;

    invoke-static {p1, p2}, Lcom/g/gysdk/b;->a(Lcom/g/gysdk/GyCode;Ljava/lang/Throwable;)Lcom/g/gysdk/b;

    move-result-object p1

    :cond_0
    iget-object p2, p0, Lcom/g/gysdk/a/t$1;->c:Lcom/g/gysdk/a/s;

    invoke-interface {p2, p1}, Lcom/g/gysdk/a/s;->a(Lcom/g/gysdk/b;)V

    return-void
.end method

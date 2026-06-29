.class final Lcom/g/gysdk/a/c$6;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/a/as$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/c;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/g/gysdk/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:I

.field final synthetic e:J

.field final synthetic f:I

.field final synthetic g:Lcom/g/gysdk/a;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJILcom/g/gysdk/a;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/c$6;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/g/gysdk/a/c$6;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/g/gysdk/a/c$6;->c:Ljava/lang/String;

    iput p4, p0, Lcom/g/gysdk/a/c$6;->d:I

    iput-wide p5, p0, Lcom/g/gysdk/a/c$6;->e:J

    iput p7, p0, Lcom/g/gysdk/a/c$6;->f:I

    iput-object p8, p0, Lcom/g/gysdk/a/c$6;->g:Lcom/g/gysdk/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/g/gysdk/a/as;)V
    .locals 13

    invoke-static {}, Lcom/g/gysdk/a/c;->b()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    new-instance v0, Lcom/g/gysdk/b;

    sget-object v1, Lcom/g/gysdk/GyCode;->VERIFY_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v2, Lcom/g/gysdk/GyErrorCode;->SDK_INIT_ERROR:Lcom/g/gysdk/GyErrorCode;

    const-string v3, ""

    invoke-direct {v0, v1, v2, v3}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    return-void

    :cond_0
    invoke-static {}, Lcom/g/gysdk/a/t;->a()Lcom/g/gysdk/a/t;

    move-result-object v4

    iget-object v5, p0, Lcom/g/gysdk/a/c$6;->a:Ljava/lang/String;

    iget-object v6, p0, Lcom/g/gysdk/a/c$6;->b:Ljava/lang/String;

    iget-object v7, p0, Lcom/g/gysdk/a/c$6;->c:Ljava/lang/String;

    iget v8, p0, Lcom/g/gysdk/a/c$6;->d:I

    iget-wide v9, p0, Lcom/g/gysdk/a/c$6;->e:J

    iget v11, p0, Lcom/g/gysdk/a/c$6;->f:I

    new-instance v12, Lcom/g/gysdk/a/c$6$1;

    invoke-direct {v12, p0, p1}, Lcom/g/gysdk/a/c$6$1;-><init>(Lcom/g/gysdk/a/c$6;Lcom/g/gysdk/a/as;)V

    invoke-virtual/range {v4 .. v12}, Lcom/g/gysdk/a/t;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJILcom/g/gysdk/a/s;)V

    return-void
.end method

.method public a(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 1

    sget-object v0, Lcom/g/gysdk/GyCode;->VERIFY_ERROR:Lcom/g/gysdk/GyCode;

    invoke-static {v0, p1, p2}, Lcom/g/gysdk/a/c;->a(Lcom/g/gysdk/GyCode;Ljava/lang/Object;Ljava/lang/Throwable;)Lcom/g/gysdk/b;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/b;->a()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-static {}, Lcom/g/gysdk/a/c;->i()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p2

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "verify success, response:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/g/gysdk/b;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/g/gysdk/a/c;->i()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object p2

    const/4 v0, 0x3

    invoke-virtual {p2, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "verify failed, response:"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/g/gysdk/b;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/g/gysdk/a/ao;->b(Ljava/lang/String;)V

    :goto_0
    iget-object p2, p0, Lcom/g/gysdk/a/c$6;->g:Lcom/g/gysdk/a;

    invoke-static {p2, p1}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    return-void
.end method

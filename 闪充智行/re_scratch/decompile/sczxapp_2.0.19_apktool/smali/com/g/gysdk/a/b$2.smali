.class final Lcom/g/gysdk/a/b$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/b;->a(Ljava/lang/String;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Lcom/g/gysdk/GyErrorCode;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/b$2;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/g/gysdk/a/b$2;->b:Lcom/g/gysdk/GyErrorCode;

    iput-object p3, p0, Lcom/g/gysdk/a/b$2;->c:Ljava/lang/String;

    iput-object p4, p0, Lcom/g/gysdk/a/b$2;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const-string v0, "noGyuid:"

    const-string v1, "handle log action "

    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/g/gysdk/a/b$2;->a:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ..."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/g/gysdk/a/b$2;->b:Lcom/g/gysdk/GyErrorCode;

    sget-object v3, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    const-string v3, "200"

    goto :goto_1

    :cond_1
    iget-object v3, p0, Lcom/g/gysdk/a/b$2;->b:Lcom/g/gysdk/GyErrorCode;

    iget v3, v3, Lcom/g/gysdk/GyErrorCode;->value:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    :goto_1
    iget-object v4, p0, Lcom/g/gysdk/a/b$2;->a:Ljava/lang/String;

    iget-object v5, p0, Lcom/g/gysdk/a/b$2;->c:Ljava/lang/String;

    iget-object v6, p0, Lcom/g/gysdk/a/b$2;->d:Ljava/lang/String;

    invoke-static {v4, v2, v3, v5, v6}, Lcom/g/gysdk/a/b;->a(Ljava/lang/String;ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/g/gysdk/a/a;

    move-result-object v2

    invoke-static {}, Lcom/g/gysdk/a/h;->b()Lcom/g/gysdk/a/f;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/g/gysdk/a/f;->a(Lcom/g/gysdk/a/a;)J

    move-result-wide v3

    invoke-virtual {v2}, Lcom/g/gysdk/a/a;->f()Z

    move-result v5

    if-nez v5, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/g/gysdk/a/a;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;)V

    return-void

    :cond_2
    invoke-static {v2}, Lcom/g/gysdk/a/ah;->a(Lcom/g/gysdk/a/a;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/g/gysdk/a/h;->b()Lcom/g/gysdk/a/f;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Lcom/g/gysdk/a/f;->a(J)Z

    invoke-static {}, Lcom/g/gysdk/a/b;->a()V

    return-void

    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "upload failed"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/g/gysdk/a/b$2;->a:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " error"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

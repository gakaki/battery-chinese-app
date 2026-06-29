.class final Lcom/g/gysdk/a/b$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/b;->a(Lcom/g/gysdk/a/a;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/a/a;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/a;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/b$1;->a:Lcom/g/gysdk/a/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "noGyuid:"

    :try_start_0
    const-string v1, "handle log ..."

    invoke-static {v1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/h;->b()Lcom/g/gysdk/a/f;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/a/b$1;->a:Lcom/g/gysdk/a/a;

    invoke-virtual {v1, v2}, Lcom/g/gysdk/a/f;->a(Lcom/g/gysdk/a/a;)J

    move-result-wide v1

    iget-object v3, p0, Lcom/g/gysdk/a/b$1;->a:Lcom/g/gysdk/a/a;

    invoke-virtual {v3}, Lcom/g/gysdk/a/a;->f()Z

    move-result v3

    if-nez v3, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/g/gysdk/a/b$1;->a:Lcom/g/gysdk/a/a;

    invoke-virtual {v0}, Lcom/g/gysdk/a/a;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/a/b$1;->a:Lcom/g/gysdk/a/a;

    invoke-static {v0}, Lcom/g/gysdk/a/ah;->a(Lcom/g/gysdk/a/a;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/g/gysdk/a/h;->b()Lcom/g/gysdk/a/f;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Lcom/g/gysdk/a/f;->a(J)Z

    invoke-static {}, Lcom/g/gysdk/a/b;->a()V

    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "upload failed"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    move-exception v0

    const-string v1, "handle log error"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

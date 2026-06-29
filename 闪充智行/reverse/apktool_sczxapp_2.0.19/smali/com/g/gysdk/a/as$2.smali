.class Lcom/g/gysdk/a/as$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/Object;

.field final synthetic b:Ljava/lang/Throwable;

.field final synthetic c:Lcom/g/gysdk/a/as;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/as;Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/as$2;->c:Lcom/g/gysdk/a/as;

    iput-object p2, p0, Lcom/g/gysdk/a/as$2;->a:Ljava/lang/Object;

    iput-object p3, p0, Lcom/g/gysdk/a/as$2;->b:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "onComplete name:"

    :try_start_0
    iget-object v1, p0, Lcom/g/gysdk/a/as$2;->c:Lcom/g/gysdk/a/as;

    invoke-static {v1}, Lcom/g/gysdk/a/as;->a(Lcom/g/gysdk/a/as;)Lcom/g/gysdk/a/as$b;

    move-result-object v1

    iget-object v2, p0, Lcom/g/gysdk/a/as$2;->a:Ljava/lang/Object;

    iget-object v3, p0, Lcom/g/gysdk/a/as$2;->b:Ljava/lang/Throwable;

    invoke-interface {v1, v2, v3}, Lcom/g/gysdk/a/as$b;->a(Ljava/lang/Object;Ljava/lang/Throwable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    iget-object v0, p0, Lcom/g/gysdk/a/as$2;->c:Lcom/g/gysdk/a/as;

    iget-object v0, v0, Lcom/g/gysdk/a/as;->b:Ljava/lang/String;

    invoke-static {v0}, Lcom/g/gysdk/a/as;->a(Ljava/lang/String;)V

    return-void

    :catchall_0
    move-exception v1

    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/g/gysdk/a/as$2;->c:Lcom/g/gysdk/a/as;

    iget-object v0, v0, Lcom/g/gysdk/a/as;->b:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    iget-object v1, p0, Lcom/g/gysdk/a/as$2;->c:Lcom/g/gysdk/a/as;

    iget-object v1, v1, Lcom/g/gysdk/a/as;->b:Ljava/lang/String;

    invoke-static {v1}, Lcom/g/gysdk/a/as;->a(Ljava/lang/String;)V

    throw v0
.end method

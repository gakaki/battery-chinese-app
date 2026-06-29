.class Lcom/g/gysdk/a/as$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/as;->f()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/a/as;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/as;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/as$1;->a:Lcom/g/gysdk/a/as;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/a/as$1;->a:Lcom/g/gysdk/a/as;

    invoke-static {v0}, Lcom/g/gysdk/a/as;->a(Lcom/g/gysdk/a/as;)Lcom/g/gysdk/a/as$b;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/a/as$1;->a:Lcom/g/gysdk/a/as;

    invoke-interface {v0, v1}, Lcom/g/gysdk/a/as$b;->a(Lcom/g/gysdk/a/as;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onWork name:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/g/gysdk/a/as$1;->a:Lcom/g/gysdk/a/as;

    iget-object v2, v2, Lcom/g/gysdk/a/as;->b:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, p0, Lcom/g/gysdk/a/as$1;->a:Lcom/g/gysdk/a/as;

    const/4 v2, 0x0

    invoke-static {v1, v2, v0}, Lcom/g/gysdk/a/as;->a(Lcom/g/gysdk/a/as;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-void
.end method

.class Lcom/g/gysdk/a$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a;->a(ZLcom/g/gysdk/b;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/b;

.field final synthetic b:Lcom/g/gysdk/a;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a;Lcom/g/gysdk/b;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a$1;->b:Lcom/g/gysdk/a;

    iput-object p2, p0, Lcom/g/gysdk/a$1;->a:Lcom/g/gysdk/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/a$1;->a:Lcom/g/gysdk/b;

    invoke-virtual {v0}, Lcom/g/gysdk/b;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/a$1;->b:Lcom/g/gysdk/a;

    invoke-static {v0}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;)Lcom/g/gysdk/GyCallBack;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/a$1;->a:Lcom/g/gysdk/b;

    invoke-virtual {v1}, Lcom/g/gysdk/b;->c()Lcom/g/gysdk/GYResponse;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/g/gysdk/GyCallBack;->onSuccess(Lcom/g/gysdk/GYResponse;)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/g/gysdk/a$1;->b:Lcom/g/gysdk/a;

    invoke-static {v0}, Lcom/g/gysdk/a;->a(Lcom/g/gysdk/a;)Lcom/g/gysdk/GyCallBack;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/a$1;->a:Lcom/g/gysdk/b;

    invoke-virtual {v1}, Lcom/g/gysdk/b;->c()Lcom/g/gysdk/GYResponse;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/g/gysdk/GyCallBack;->onFailed(Lcom/g/gysdk/GYResponse;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "gyCallBack exception:"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

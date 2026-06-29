.class final Lcom/g/gysdk/a/e$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/e;->b(Lcom/g/gysdk/a/as;IZJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:I

.field final synthetic b:Z

.field final synthetic c:Lcom/g/gysdk/a/as;

.field final synthetic d:J


# direct methods
.method constructor <init>(IZLcom/g/gysdk/a/as;J)V
    .locals 0

    iput p1, p0, Lcom/g/gysdk/a/e$2;->a:I

    iput-boolean p2, p0, Lcom/g/gysdk/a/e$2;->b:Z

    iput-object p3, p0, Lcom/g/gysdk/a/e$2;->c:Lcom/g/gysdk/a/as;

    iput-wide p4, p0, Lcom/g/gysdk/a/e$2;->d:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    const-string v0, "checkRegister http failed, response: "

    const-string v1, "checkRegister retryCount="

    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/g/gysdk/a/e$2;->a:I

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    iget-boolean v1, p0, Lcom/g/gysdk/a/e$2;->b:Z

    invoke-static {v1}, Lcom/g/gysdk/a/e;->a(Z)Lcom/g/gysdk/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/g/gysdk/b;->g()Lcom/g/gysdk/GyErrorCode;

    move-result-object v2

    sget-object v3, Lcom/g/gysdk/GyErrorCode;->SERVER_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    const/4 v4, 0x1

    if-ne v2, v3, :cond_0

    iget v2, p0, Lcom/g/gysdk/a/e$2;->a:I

    if-lez v2, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/a/e$2;->c:Lcom/g/gysdk/a/as;

    sub-int/2addr v2, v4

    iget-boolean v1, p0, Lcom/g/gysdk/a/e$2;->b:Z

    iget-wide v3, p0, Lcom/g/gysdk/a/e$2;->d:J

    invoke-static {v0, v2, v1, v3, v4}, Lcom/g/gysdk/a/e;->a(Lcom/g/gysdk/a/as;IZJ)V

    return-void

    :cond_0
    invoke-virtual {v1}, Lcom/g/gysdk/b;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v0, p0, Lcom/g/gysdk/a/e$2;->c:Lcom/g/gysdk/a/as;

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    const-string v0, "checkRegister http success"

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    return-void

    :cond_1
    iget-object v2, p0, Lcom/g/gysdk/a/e$2;->c:Lcom/g/gysdk/a/as;

    invoke-virtual {v2, v1}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/g/gysdk/a/e$2;->c:Lcom/g/gysdk/a/as;

    sget-object v2, Lcom/g/gysdk/GyCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyCode;

    invoke-static {v2, v0}, Lcom/g/gysdk/b;->a(Lcom/g/gysdk/GyCode;Ljava/lang/Throwable;)Lcom/g/gysdk/b;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "checkRegister http error :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;)V

    return-void
.end method

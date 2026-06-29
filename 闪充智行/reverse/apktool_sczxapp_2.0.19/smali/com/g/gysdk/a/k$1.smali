.class final Lcom/g/gysdk/a/k$1;
.super Lcom/g/gysdk/a/m;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/k;->a()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/a/k;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/k;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/k$1;->a:Lcom/g/gysdk/a/k;

    invoke-direct {p0}, Lcom/g/gysdk/a/m;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Exception;)V
    .locals 4

    const-string v0, "dyc update net failed: "

    invoke-static {v0, p1}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;Ljava/lang/Throwable;)V

    instance-of p1, p1, Ljava/io/IOException;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/g/gysdk/a/k$1;->a:Lcom/g/gysdk/a/k;

    invoke-static {p1}, Lcom/g/gysdk/a/k;->a(Lcom/g/gysdk/a/k;)Lcom/g/gysdk/a/l;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/a/l;->b()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    const-string v1, "/api.php?format=json&t=1"

    invoke-virtual {p1, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v0, "gy.cs"

    invoke-static {v0, p1}, Lcom/g/gysdk/a/aj;->a(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-static {v0}, Lcom/g/gysdk/a/aj;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "dyc update failed witch "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", retry with "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/g/gysdk/a/k$1;->a:Lcom/g/gysdk/a/k;

    invoke-static {p1}, Lcom/g/gysdk/a/k;->a(Lcom/g/gysdk/a/k;)Lcom/g/gysdk/a/l;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/g/gysdk/a/l;->a(Ljava/lang/String;)V

    invoke-static {}, Lcom/g/gysdk/a/k;->a()V

    :cond_0
    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dyc update error, cause: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "null"

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->c(Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/util/Map;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "dyc update from:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v1, "null"

    if-nez p1, :cond_0

    move-object p1, v1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " to:"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/g/gysdk/a/ap;->a(Ljava/lang/String;)V

    iget-object p1, p0, Lcom/g/gysdk/a/k$1;->a:Lcom/g/gysdk/a/k;

    invoke-static {p1}, Lcom/g/gysdk/a/k;->a(Lcom/g/gysdk/a/k;)Lcom/g/gysdk/a/l;

    move-result-object p1

    invoke-virtual {p1}, Lcom/g/gysdk/a/l;->b()Ljava/lang/String;

    move-result-object p1

    const-string v0, "/api.php?format=json&t=1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    const-string v0, "gy.cs"

    invoke-static {v0, p1}, Lcom/g/gysdk/a/aj;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_2

    iget-object p1, p0, Lcom/g/gysdk/a/k$1;->a:Lcom/g/gysdk/a/k;

    invoke-static {p1}, Lcom/g/gysdk/a/k;->b(Lcom/g/gysdk/a/k;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    iget-object p1, p0, Lcom/g/gysdk/a/k$1;->a:Lcom/g/gysdk/a/k;

    invoke-static {p1}, Lcom/g/gysdk/a/k;->b(Lcom/g/gysdk/a/k;)Ljava/util/Map;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_2
    iget-object p1, p0, Lcom/g/gysdk/a/k$1;->a:Lcom/g/gysdk/a/k;

    invoke-static {p1}, Lcom/g/gysdk/a/k;->a(Lcom/g/gysdk/a/k;)Lcom/g/gysdk/a/l;

    move-result-object p1

    invoke-static {}, Lcom/g/gysdk/a/k;->f()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/g/gysdk/a/l;->a(J)V

    return-void
.end method

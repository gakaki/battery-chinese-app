.class Lcom/g/gysdk/a/t$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/a/o$b;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/t$1;->a(Lcom/g/gysdk/a/as;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/a/as;

.field final synthetic b:Lcom/g/gysdk/a/t$1;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/t$1;Lcom/g/gysdk/a/as;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/t$1$1;->b:Lcom/g/gysdk/a/t$1;

    iput-object p2, p0, Lcom/g/gysdk/a/t$1$1;->a:Lcom/g/gysdk/a/as;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/g/gysdk/a/w;)V
    .locals 4

    invoke-virtual {p1}, Lcom/g/gysdk/a/w;->l()Lcom/g/gysdk/b;

    move-result-object v0

    invoke-virtual {p1}, Lcom/g/gysdk/a/w;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "isFrom"

    invoke-virtual {v0, v2, v1}, Lcom/g/gysdk/b;->a(Ljava/lang/String;Ljava/io/Serializable;)Lcom/g/gysdk/b;

    iget-object v1, p0, Lcom/g/gysdk/a/t$1$1;->b:Lcom/g/gysdk/a/t$1;

    iget-object v1, v1, Lcom/g/gysdk/a/t$1;->a:Lcom/g/gysdk/a/o;

    invoke-virtual {v1, p1}, Lcom/g/gysdk/a/o;->a(Lcom/g/gysdk/a/w;)V

    :cond_0
    invoke-virtual {v0}, Lcom/g/gysdk/b;->g()Lcom/g/gysdk/GyErrorCode;

    move-result-object p1

    invoke-virtual {v0}, Lcom/g/gysdk/b;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/g/gysdk/b;->h()Ljava/lang/String;

    move-result-object v2

    const-string v3, "operator_preLogin"

    invoke-static {v3, p1, v1, v2}, Lcom/g/gysdk/a/b;->a(Ljava/lang/String;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/g/gysdk/a/t$1$1;->a:Lcom/g/gysdk/a/as;

    invoke-virtual {p1, v0}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    return-void
.end method

.class Lcom/g/gysdk/a/t$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/a/o$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/t;->b(JILcom/g/gysdk/a/s;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/a/s;

.field final synthetic b:J

.field final synthetic c:I

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:Lcom/g/gysdk/a/t;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/t;Lcom/g/gysdk/a/s;JILjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/t$2;->e:Lcom/g/gysdk/a/t;

    iput-object p2, p0, Lcom/g/gysdk/a/t$2;->a:Lcom/g/gysdk/a/s;

    iput-wide p3, p0, Lcom/g/gysdk/a/t$2;->b:J

    iput p5, p0, Lcom/g/gysdk/a/t$2;->c:I

    iput-object p6, p0, Lcom/g/gysdk/a/t$2;->d:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/g/gysdk/a/v;)V
    .locals 5

    invoke-virtual {p1}, Lcom/g/gysdk/a/v;->j()Lcom/g/gysdk/b;

    move-result-object v0

    invoke-virtual {p1}, Lcom/g/gysdk/a/v;->b()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object p1, p0, Lcom/g/gysdk/a/t$2;->a:Lcom/g/gysdk/a/s;

    invoke-interface {p1, v0}, Lcom/g/gysdk/a/s;->a(Lcom/g/gysdk/b;)V

    return-void

    :cond_0
    iget-wide v1, p0, Lcom/g/gysdk/a/t$2;->b:J

    iget v3, p0, Lcom/g/gysdk/a/t$2;->c:I

    int-to-long v3, v3

    invoke-static {v1, v2, v3, v4}, Lcom/g/gysdk/a/t;->a(JJ)J

    move-result-wide v1

    const-string v3, "login_wait_register"

    invoke-static {v3, v1, v2}, Lcom/g/gysdk/a/as;->a(Ljava/lang/String;J)Lcom/g/gysdk/a/as$a;

    move-result-object v1

    const-string v2, "register"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/g/gysdk/a/as$a;->a([Ljava/lang/String;)Lcom/g/gysdk/a/as$a;

    move-result-object v1

    new-instance v2, Lcom/g/gysdk/a/t$2$1;

    invoke-direct {v2, p0, v0, p1}, Lcom/g/gysdk/a/t$2$1;-><init>(Lcom/g/gysdk/a/t$2;Lcom/g/gysdk/b;Lcom/g/gysdk/a/v;)V

    invoke-virtual {v1, v2}, Lcom/g/gysdk/a/as$a;->a(Lcom/g/gysdk/a/as$b;)V

    return-void
.end method

.class Lcom/g/gysdk/a/t$4;
.super Lcom/g/gysdk/a/as$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/t;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJILcom/g/gysdk/a/s;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/a/o;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:Ljava/lang/String;

.field final synthetic e:I

.field final synthetic f:Lcom/g/gysdk/a/s;

.field final synthetic g:Lcom/g/gysdk/a/t;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/t;Lcom/g/gysdk/a/o;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/g/gysdk/a/s;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/t$4;->g:Lcom/g/gysdk/a/t;

    iput-object p2, p0, Lcom/g/gysdk/a/t$4;->a:Lcom/g/gysdk/a/o;

    iput-object p3, p0, Lcom/g/gysdk/a/t$4;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/g/gysdk/a/t$4;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/g/gysdk/a/t$4;->d:Ljava/lang/String;

    iput p6, p0, Lcom/g/gysdk/a/t$4;->e:I

    iput-object p7, p0, Lcom/g/gysdk/a/t$4;->f:Lcom/g/gysdk/a/s;

    invoke-direct {p0}, Lcom/g/gysdk/a/as$c;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ljava/lang/Throwable;)V
    .locals 6

    invoke-static {}, Lcom/g/gysdk/a/e;->b()I

    move-result p1

    const/4 p2, 0x2

    if-ne p1, p2, :cond_0

    iget-object v0, p0, Lcom/g/gysdk/a/t$4;->a:Lcom/g/gysdk/a/o;

    iget-object v1, p0, Lcom/g/gysdk/a/t$4;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/g/gysdk/a/t$4;->c:Ljava/lang/String;

    iget-object v3, p0, Lcom/g/gysdk/a/t$4;->d:Ljava/lang/String;

    iget v4, p0, Lcom/g/gysdk/a/t$4;->e:I

    new-instance v5, Lcom/g/gysdk/a/t$4$1;

    invoke-direct {v5, p0}, Lcom/g/gysdk/a/t$4$1;-><init>(Lcom/g/gysdk/a/t$4;)V

    invoke-virtual/range {v0 .. v5}, Lcom/g/gysdk/a/o;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/g/gysdk/a/o$d;)V

    return-void

    :cond_0
    iget-object p1, p0, Lcom/g/gysdk/a/t$4;->f:Lcom/g/gysdk/a/s;

    new-instance p2, Lcom/g/gysdk/b;

    sget-object v0, Lcom/g/gysdk/GyCode;->VERIFY_ERROR:Lcom/g/gysdk/GyCode;

    sget-object v1, Lcom/g/gysdk/GyErrorCode;->UNKNOWN_ERROR:Lcom/g/gysdk/GyErrorCode;

    const-string v2, "\u6ce8\u518c\u5931\u8d25\u6216\u8d85\u65f6"

    invoke-direct {p2, v0, v1, v2}, Lcom/g/gysdk/b;-><init>(Lcom/g/gysdk/GyCode;Lcom/g/gysdk/GyErrorCode;Ljava/lang/String;)V

    invoke-interface {p1, p2}, Lcom/g/gysdk/a/s;->a(Lcom/g/gysdk/b;)V

    return-void
.end method

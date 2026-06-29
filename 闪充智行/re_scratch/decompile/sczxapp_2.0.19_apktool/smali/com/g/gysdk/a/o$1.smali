.class Lcom/g/gysdk/a/o$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/o;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILcom/g/gysdk/a/o$d;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Ljava/lang/String;

.field final synthetic d:J

.field final synthetic e:Lcom/g/gysdk/a/o$d;

.field final synthetic f:Lcom/g/gysdk/a/o;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/o;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JLcom/g/gysdk/a/o$d;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/o$1;->f:Lcom/g/gysdk/a/o;

    iput-object p2, p0, Lcom/g/gysdk/a/o$1;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/g/gysdk/a/o$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/g/gysdk/a/o$1;->c:Ljava/lang/String;

    iput-wide p5, p0, Lcom/g/gysdk/a/o$1;->d:J

    iput-object p7, p0, Lcom/g/gysdk/a/o$1;->e:Lcom/g/gysdk/a/o$d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    iget-object v0, p0, Lcom/g/gysdk/a/o$1;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/g/gysdk/a/o$1;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/g/gysdk/a/o$1;->f:Lcom/g/gysdk/a/o;

    iget-object v2, v2, Lcom/g/gysdk/a/o;->a:Lcom/g/gysdk/a/ax;

    iget-object v3, p0, Lcom/g/gysdk/a/o$1;->c:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lcom/g/gysdk/a/ag;->a(Ljava/lang/String;Ljava/lang/String;Lcom/g/gysdk/a/ax;Ljava/lang/String;)Lcom/g/gysdk/a/ag$b;

    move-result-object v0

    new-instance v1, Lcom/g/gysdk/a/y;

    iget-object v2, p0, Lcom/g/gysdk/a/o$1;->f:Lcom/g/gysdk/a/o;

    iget-object v2, v2, Lcom/g/gysdk/a/o;->a:Lcom/g/gysdk/a/ax;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/g/gysdk/a/ag$b;->g()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    const-string v3, "\u6821\u9a8c-\u7f51\u7edc\u8bf7\u6c42\u9519\u8bef"

    :goto_0
    iget-wide v4, p0, Lcom/g/gysdk/a/o$1;->d:J

    iget-object v6, p0, Lcom/g/gysdk/a/o$1;->c:Ljava/lang/String;

    invoke-direct/range {v1 .. v6}, Lcom/g/gysdk/a/y;-><init>(Lcom/g/gysdk/a/ax;Ljava/lang/String;JLjava/lang/String;)V

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/g/gysdk/a/ag$b;->e()I

    move-result v0

    const/16 v2, 0x4e20

    if-ne v0, v2, :cond_1

    sget-object v0, Lcom/g/gysdk/GyErrorCode;->SUCCESS:Lcom/g/gysdk/GyErrorCode;

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/g/gysdk/GyErrorCode;->SERVER_RETURN_ERROR:Lcom/g/gysdk/GyErrorCode;

    :goto_1
    invoke-virtual {v1, v0}, Lcom/g/gysdk/a/y;->a(Lcom/g/gysdk/GyErrorCode;)V

    iget-object v0, p0, Lcom/g/gysdk/a/o$1;->e:Lcom/g/gysdk/a/o$d;

    invoke-interface {v0, v1}, Lcom/g/gysdk/a/o$d;->a(Lcom/g/gysdk/a/y;)V

    return-void
.end method

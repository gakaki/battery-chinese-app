.class Lcom/g/gysdk/a/t$5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/t;->c()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/a/t;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/t;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/t$5;->a:Lcom/g/gysdk/a/t;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    invoke-static {}, Lcom/g/gysdk/a/ad;->a()Lcom/g/gysdk/a/ad$b;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/g/gysdk/a/t$5;->a:Lcom/g/gysdk/a/t;

    invoke-virtual {v0}, Lcom/g/gysdk/a/ad$b;->d()J

    move-result-wide v3

    invoke-virtual {v0}, Lcom/g/gysdk/a/ad$b;->a()Lcom/g/gysdk/a/ae$a;

    move-result-object v5

    invoke-virtual {v0}, Lcom/g/gysdk/a/ad$b;->c()Lcom/g/gysdk/a/ae$a;

    move-result-object v6

    invoke-virtual {v0}, Lcom/g/gysdk/a/ad$b;->b()Lcom/g/gysdk/a/ae$a;

    move-result-object v7

    const-string v2, "getMenuKey"

    invoke-virtual/range {v1 .. v7}, Lcom/g/gysdk/a/t;->a(Ljava/lang/String;JLcom/g/gysdk/a/ae$a;Lcom/g/gysdk/a/ae$a;Lcom/g/gysdk/a/ae$a;)V

    :cond_0
    return-void
.end method

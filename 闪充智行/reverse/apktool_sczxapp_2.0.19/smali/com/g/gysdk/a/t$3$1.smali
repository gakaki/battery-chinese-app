.class Lcom/g/gysdk/a/t$3$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/a/o$c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/t$3;->a(Lcom/g/gysdk/a/as;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/a/as;

.field final synthetic b:Lcom/g/gysdk/a/t$3;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/t$3;Lcom/g/gysdk/a/as;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/t$3$1;->b:Lcom/g/gysdk/a/t$3;

    iput-object p2, p0, Lcom/g/gysdk/a/t$3$1;->a:Lcom/g/gysdk/a/as;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/g/gysdk/a/x;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/t$3$1;->a:Lcom/g/gysdk/a/as;

    invoke-virtual {p1}, Lcom/g/gysdk/a/x;->i()Lcom/g/gysdk/b;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/g/gysdk/a/as;->a(Ljava/lang/Object;)V

    return-void
.end method

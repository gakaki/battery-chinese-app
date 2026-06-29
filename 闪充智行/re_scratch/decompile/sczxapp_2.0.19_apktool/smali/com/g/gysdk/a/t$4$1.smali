.class Lcom/g/gysdk/a/t$4$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/a/o$d;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/t$4;->a(Ljava/lang/Object;Ljava/lang/Throwable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/a/t$4;


# direct methods
.method constructor <init>(Lcom/g/gysdk/a/t$4;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/t$4$1;->a:Lcom/g/gysdk/a/t$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/g/gysdk/a/y;)V
    .locals 1

    iget-object v0, p0, Lcom/g/gysdk/a/t$4$1;->a:Lcom/g/gysdk/a/t$4;

    iget-object v0, v0, Lcom/g/gysdk/a/t$4;->f:Lcom/g/gysdk/a/s;

    invoke-virtual {p1}, Lcom/g/gysdk/a/y;->i()Lcom/g/gysdk/b;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/g/gysdk/a/s;->a(Lcom/g/gysdk/b;)V

    return-void
.end method

.class Lcom/g/gysdk/view/b$4$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/g/gysdk/a/s;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/view/b$4;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/g/gysdk/view/b$4;


# direct methods
.method constructor <init>(Lcom/g/gysdk/view/b$4;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/view/b$4$1;->a:Lcom/g/gysdk/view/b$4;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Lcom/g/gysdk/b;)V
    .locals 3

    iget-object v0, p0, Lcom/g/gysdk/view/b$4$1;->a:Lcom/g/gysdk/view/b$4;

    iget-object v0, v0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v0}, Lcom/g/gysdk/view/b;->f(Lcom/g/gysdk/view/b;)Ljava/util/concurrent/atomic/AtomicBoolean;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "login, "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/g/gysdk/a/ao;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/g/gysdk/view/b$4$1;->a:Lcom/g/gysdk/view/b$4;

    iget-object v0, v0, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {v0}, Lcom/g/gysdk/view/b;->b(Lcom/g/gysdk/view/b;)Lcom/g/gysdk/a;

    move-result-object v0

    invoke-static {v1, v0, p1}, Lcom/g/gysdk/a;->a(ZLcom/g/gysdk/a;Lcom/g/gysdk/b;)V

    iget-object p1, p0, Lcom/g/gysdk/view/b$4$1;->a:Lcom/g/gysdk/view/b$4;

    iget-object p1, p1, Lcom/g/gysdk/view/b$4;->a:Lcom/g/gysdk/view/b;

    invoke-static {p1}, Lcom/g/gysdk/view/b;->h(Lcom/g/gysdk/view/b;)V

    return-void
.end method

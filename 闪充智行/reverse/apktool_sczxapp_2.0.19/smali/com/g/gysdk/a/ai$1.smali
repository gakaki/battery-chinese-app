.class final Lcom/g/gysdk/a/ai$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/ai;->a(Ljava/lang/String;Ljava/lang/String;Lcom/getui/gtc/base/http/Request$Builder;ILcom/g/gysdk/a/ai$a;Lcom/g/gysdk/a/ai$e;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/getui/gtc/base/http/Request$Builder;

.field final synthetic d:I

.field final synthetic e:Lcom/g/gysdk/a/ai$a;

.field final synthetic f:Lcom/g/gysdk/a/ai$e;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/getui/gtc/base/http/Request$Builder;ILcom/g/gysdk/a/ai$a;Lcom/g/gysdk/a/ai$e;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/ai$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/g/gysdk/a/ai$1;->b:Ljava/lang/String;

    iput-object p3, p0, Lcom/g/gysdk/a/ai$1;->c:Lcom/getui/gtc/base/http/Request$Builder;

    iput p4, p0, Lcom/g/gysdk/a/ai$1;->d:I

    iput-object p5, p0, Lcom/g/gysdk/a/ai$1;->e:Lcom/g/gysdk/a/ai$a;

    iput-object p6, p0, Lcom/g/gysdk/a/ai$1;->f:Lcom/g/gysdk/a/ai$e;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    :try_start_0
    iget-object v0, p0, Lcom/g/gysdk/a/ai$1;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/g/gysdk/a/ai$1;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/g/gysdk/a/ai$1;->c:Lcom/getui/gtc/base/http/Request$Builder;

    iget v3, p0, Lcom/g/gysdk/a/ai$1;->d:I

    iget-object v4, p0, Lcom/g/gysdk/a/ai$1;->e:Lcom/g/gysdk/a/ai$a;

    invoke-static {v0, v1, v2, v3, v4}, Lcom/g/gysdk/a/ai;->a(Ljava/lang/String;Ljava/lang/String;Lcom/getui/gtc/base/http/Request$Builder;ILcom/g/gysdk/a/ai$a;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/g/gysdk/a/ai$1;->f:Lcom/g/gysdk/a/ai$e;

    if-eqz v1, :cond_0

    invoke-interface {v1, v0}, Lcom/g/gysdk/a/ai$e;->a(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v1, "requestAsync error"

    invoke-static {v1, v0}, Lcom/g/gysdk/a/ap;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object v1, p0, Lcom/g/gysdk/a/ai$1;->f:Lcom/g/gysdk/a/ai$e;

    if-eqz v1, :cond_0

    invoke-interface {v1, v0}, Lcom/g/gysdk/a/ai$e;->a(Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

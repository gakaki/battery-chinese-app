.class final Lcom/g/gysdk/a/aq$3;
.super Ljava/util/TimerTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/util/Timer;

.field final synthetic b:Lcom/g/gysdk/a/aq$b;

.field final synthetic c:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Ljava/util/Timer;Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/g/gysdk/a/aq$3;->a:Ljava/util/Timer;

    iput-object p2, p0, Lcom/g/gysdk/a/aq$3;->b:Lcom/g/gysdk/a/aq$b;

    iput-object p3, p0, Lcom/g/gysdk/a/aq$3;->c:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/g/gysdk/a/aq$3;->a:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    iget-object v0, p0, Lcom/g/gysdk/a/aq$3;->b:Lcom/g/gysdk/a/aq$b;

    iget-object v1, p0, Lcom/g/gysdk/a/aq$3;->c:Ljava/lang/Runnable;

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/g/gysdk/a/aq;->a(Lcom/g/gysdk/a/aq$b;Ljava/lang/Runnable;Z)V

    return-void
.end method

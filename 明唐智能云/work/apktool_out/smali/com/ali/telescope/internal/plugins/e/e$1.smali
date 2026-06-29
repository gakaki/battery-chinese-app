.class Lcom/ali/telescope/internal/plugins/e/e$1;
.super Landroid/os/Handler;
.source "PageLoadMonitor.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/e/e;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/ali/telescope/internal/plugins/e/e;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/e/e;)V
    .locals 0

    .line 46
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e$1;->b:Lcom/ali/telescope/internal/plugins/e/e;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 1

    .line 52
    :try_start_0
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x10

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 54
    :cond_0
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e$1;->b:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object p1, p1, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/b;

    if-eqz p1, :cond_1

    .line 55
    iget-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e$1;->b:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object p1, p1, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/b;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/plugins/e/b;->b(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 61
    invoke-virtual {p1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

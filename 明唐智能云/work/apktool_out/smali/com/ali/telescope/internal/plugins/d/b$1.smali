.class Lcom/ali/telescope/internal/plugins/d/b$1;
.super Ljava/lang/Object;
.source "MemoryPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/d/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/d/b;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/d/b;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/d/b$1;->a:Lcom/ali/telescope/internal/plugins/d/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 110
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/d/b$1;->a:Lcom/ali/telescope/internal/plugins/d/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/d/b;->a(Lcom/ali/telescope/internal/plugins/d/b;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 113
    :cond_0
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/d/b$1;->a:Lcom/ali/telescope/internal/plugins/d/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/d/b;->a(Lcom/ali/telescope/internal/plugins/d/b;)V

    .line 114
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/d/b$1;->a:Lcom/ali/telescope/internal/plugins/d/b;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/d/b;->a(Lcom/ali/telescope/internal/plugins/d/b;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/d/b$1;->a:Lcom/ali/telescope/internal/plugins/d/b;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/d/b;->a(Lcom/ali/telescope/internal/plugins/d/b;)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

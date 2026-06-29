.class Lcom/ali/telescope/internal/plugins/e/f$1;
.super Ljava/lang/Object;
.source "PageLoadPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/e/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic b:Lcom/ali/telescope/internal/plugins/e/f;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/e/f;)V
    .locals 0

    .line 101
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/f$1;->b:Lcom/ali/telescope/internal/plugins/e/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 105
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/ali/telescope/internal/plugins/e/f$1$1;

    invoke-direct {v1, p0}, Lcom/ali/telescope/internal/plugins/e/f$1$1;-><init>(Lcom/ali/telescope/internal/plugins/e/f$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 121
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/f$1;->b:Lcom/ali/telescope/internal/plugins/e/f;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/e/f;->a(Lcom/ali/telescope/internal/plugins/e/f;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/f$1;->b:Lcom/ali/telescope/internal/plugins/e/f;

    iget v2, v2, Lcom/ali/telescope/internal/plugins/e/f;->j:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.class Lcom/ali/telescope/internal/plugins/c/b$2;
.super Ljava/lang/Object;
.source "CpuPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/ali/telescope/internal/plugins/c/b;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/c/b;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/c/b;)V
    .locals 0

    .line 130
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/c/b$2;->a:Lcom/ali/telescope/internal/plugins/c/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 133
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/c/b$2;->a:Lcom/ali/telescope/internal/plugins/c/b;

    iget v0, v0, Lcom/ali/telescope/internal/plugins/c/b;->i:I

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/c/b$2;->a:Lcom/ali/telescope/internal/plugins/c/b;

    iget v1, v1, Lcom/ali/telescope/internal/plugins/c/b;->h:I

    if-ge v0, v1, :cond_0

    .line 134
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/c/b$2;->a:Lcom/ali/telescope/internal/plugins/c/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/c/b;->a(Lcom/ali/telescope/internal/plugins/c/b;)V

    .line 135
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/c/b$2;->a:Lcom/ali/telescope/internal/plugins/c/b;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/c/b;->b(Lcom/ali/telescope/internal/plugins/c/b;)Ljava/lang/Runnable;

    move-result-object v1

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/c/b$2;->a:Lcom/ali/telescope/internal/plugins/c/b;

    iget v2, v2, Lcom/ali/telescope/internal/plugins/c/b;->g:I

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 136
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/c/b$2;->a:Lcom/ali/telescope/internal/plugins/c/b;

    iget v1, v0, Lcom/ali/telescope/internal/plugins/c/b;->i:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lcom/ali/telescope/internal/plugins/c/b;->i:I

    :cond_0
    return-void
.end method

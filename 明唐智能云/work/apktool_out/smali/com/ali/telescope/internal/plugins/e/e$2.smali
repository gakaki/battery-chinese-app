.class Lcom/ali/telescope/internal/plugins/e/e$2;
.super Ljava/lang/Object;
.source "PageLoadMonitor.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/plugins/e/e;->c(Landroid/app/Activity;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/e/g;

.field final synthetic b:Lcom/ali/telescope/internal/plugins/e/e;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/e/e;Lcom/ali/telescope/internal/plugins/e/g;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/e$2;->b:Lcom/ali/telescope/internal/plugins/e/e;

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/e/e$2;->a:Lcom/ali/telescope/internal/plugins/e/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 167
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/e$2;->b:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/f;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/f;->d:Ljava/util/List;

    monitor-enter v0

    .line 168
    :try_start_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/e/e$2;->b:Lcom/ali/telescope/internal/plugins/e/e;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/e;->a:Lcom/ali/telescope/internal/plugins/e/f;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/e/f;->d:Ljava/util/List;

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/e$2;->a:Lcom/ali/telescope/internal/plugins/e/g;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 169
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

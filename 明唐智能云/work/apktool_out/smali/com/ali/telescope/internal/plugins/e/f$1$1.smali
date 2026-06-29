.class Lcom/ali/telescope/internal/plugins/e/f$1$1;
.super Ljava/lang/Object;
.source "PageLoadPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/plugins/e/f$1;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/e/f$1;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/e/f$1;)V
    .locals 0

    .line 105
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/e/f$1$1;->a:Lcom/ali/telescope/internal/plugins/e/f$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 108
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/f$1$1;->a:Lcom/ali/telescope/internal/plugins/e/f$1;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/f$1;->b:Lcom/ali/telescope/internal/plugins/e/f;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/f;->d:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/f$1$1;->a:Lcom/ali/telescope/internal/plugins/e/f$1;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/f$1;->b:Lcom/ali/telescope/internal/plugins/e/f;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/f;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 110
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/e/f$1$1;->a:Lcom/ali/telescope/internal/plugins/e/f$1;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/f$1;->b:Lcom/ali/telescope/internal/plugins/e/f;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/f;->d:Ljava/util/List;

    monitor-enter v0

    .line 111
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/f$1$1;->a:Lcom/ali/telescope/internal/plugins/e/f$1;

    iget-object v2, v2, Lcom/ali/telescope/internal/plugins/e/f$1;->b:Lcom/ali/telescope/internal/plugins/e/f;

    iget-object v2, v2, Lcom/ali/telescope/internal/plugins/e/f;->d:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 112
    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/e/f$1$1;->a:Lcom/ali/telescope/internal/plugins/e/f$1;

    iget-object v2, v2, Lcom/ali/telescope/internal/plugins/e/f$1;->b:Lcom/ali/telescope/internal/plugins/e/f;

    iget-object v2, v2, Lcom/ali/telescope/internal/plugins/e/f;->d:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 113
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    new-instance v0, Lcom/ali/telescope/internal/plugins/e/c;

    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v2

    invoke-direct {v0, v2, v3, v1}, Lcom/ali/telescope/internal/plugins/e/c;-><init>(JLjava/util/List;)V

    .line 115
    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/e/c;->body:[B

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 113
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1

    :cond_0
    :goto_0
    return-void
.end method

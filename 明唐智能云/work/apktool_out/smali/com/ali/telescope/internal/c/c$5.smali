.class Lcom/ali/telescope/internal/c/c$5;
.super Ljava/lang/Object;
.source "TelescopeContextImpl.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/c/c;->requestResume(ILjava/lang/String;I)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/c/c;

.field final synthetic a:[Z

.field final synthetic b:I

.field final synthetic c:I

.field final synthetic d:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;I[Z)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/ali/telescope/internal/c/c$5;->a:Lcom/ali/telescope/internal/c/c;

    iput p2, p0, Lcom/ali/telescope/internal/c/c$5;->b:I

    iput-object p3, p0, Lcom/ali/telescope/internal/c/c$5;->d:Ljava/lang/String;

    iput p4, p0, Lcom/ali/telescope/internal/c/c$5;->c:I

    iput-object p5, p0, Lcom/ali/telescope/internal/c/c$5;->a:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 133
    iget-object v0, p0, Lcom/ali/telescope/internal/c/c$5;->a:Lcom/ali/telescope/internal/c/c;

    iget v1, p0, Lcom/ali/telescope/internal/c/c$5;->b:I

    iget-object v2, p0, Lcom/ali/telescope/internal/c/c$5;->d:Ljava/lang/String;

    iget v3, p0, Lcom/ali/telescope/internal/c/c$5;->c:I

    invoke-static {v0, v1, v2, v3}, Lcom/ali/telescope/internal/c/c;->b(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;I)Z

    move-result v0

    .line 135
    iget-object v1, p0, Lcom/ali/telescope/internal/c/c$5;->a:Lcom/ali/telescope/internal/c/c;

    monitor-enter v1

    .line 136
    :try_start_0
    iget-object v2, p0, Lcom/ali/telescope/internal/c/c$5;->a:[Z

    const/4 v3, 0x0

    aput-boolean v0, v2, v3

    .line 137
    iget-object v0, p0, Lcom/ali/telescope/internal/c/c$5;->a:[Z

    const/4 v2, 0x1

    aput-boolean v2, v0, v2

    .line 138
    iget-object v0, p0, Lcom/ali/telescope/internal/c/c$5;->a:Lcom/ali/telescope/internal/c/c;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 139
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

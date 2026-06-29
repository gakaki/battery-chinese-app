.class Lcom/ali/telescope/internal/plugins/i/a$1;
.super Ljava/lang/Thread;
.source "UploadPlugin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/plugins/i/a;->y()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/i/a;

.field final synthetic e:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/i/a;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 197
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/i/a$1;->a:Lcom/ali/telescope/internal/plugins/i/a;

    iput-object p3, p0, Lcom/ali/telescope/internal/plugins/i/a$1;->e:Ljava/util/List;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 200
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    const/4 v0, 0x0

    new-array v1, v0, [Ljava/lang/Object;

    const-string v2, "start upload"

    .line 201
    invoke-static {v2, v1}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 202
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/i/a$1;->a:Lcom/ali/telescope/internal/plugins/i/a;

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/i/a$1;->e:Ljava/util/List;

    invoke-static {v1, v2}, Lcom/ali/telescope/internal/plugins/i/a;->a(Lcom/ali/telescope/internal/plugins/i/a;Ljava/util/List;)Z

    move-result v2

    invoke-static {v1, v2}, Lcom/ali/telescope/internal/plugins/i/a;->a(Lcom/ali/telescope/internal/plugins/i/a;Z)Z

    .line 203
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/i/a$1;->a:Lcom/ali/telescope/internal/plugins/i/a;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/i/a;->a(Lcom/ali/telescope/internal/plugins/i/a;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/i/a$1;->a:Lcom/ali/telescope/internal/plugins/i/a;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/i/a;->b(Lcom/ali/telescope/internal/plugins/i/a;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 205
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/i/a$1;->a:Lcom/ali/telescope/internal/plugins/i/a;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/i/a;->a(Lcom/ali/telescope/internal/plugins/i/a;)Lcom/ali/telescope/internal/plugins/i/a$a;

    move-result-object v1

    const/4 v2, 0x1

    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/i/a$1;->a:Lcom/ali/telescope/internal/plugins/i/a;

    invoke-static {v3}, Lcom/ali/telescope/internal/plugins/i/a;->a(Lcom/ali/telescope/internal/plugins/i/a;)J

    move-result-wide v3

    invoke-virtual {v1, v2, v3, v4}, Lcom/ali/telescope/internal/plugins/i/a$a;->sendEmptyMessageDelayed(IJ)Z

    .line 207
    :cond_0
    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/i/a$1;->a:Lcom/ali/telescope/internal/plugins/i/a;

    invoke-static {v1, v0}, Lcom/ali/telescope/internal/plugins/i/a;->b(Lcom/ali/telescope/internal/plugins/i/a;Z)Z

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "finish upload"

    .line 208
    invoke-static {v1, v0}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    return-void
.end method

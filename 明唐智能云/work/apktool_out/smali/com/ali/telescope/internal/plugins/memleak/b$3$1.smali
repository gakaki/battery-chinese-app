.class Lcom/ali/telescope/internal/plugins/memleak/b$3$1;
.super Ljava/lang/Thread;
.source "MemoryLeakPlugin.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/plugins/memleak/b$3;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/memleak/b$3;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/memleak/b$3;Ljava/lang/String;)V
    .locals 0

    .line 251
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    invoke-direct {p0, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 254
    invoke-super {p0}, Ljava/lang/Thread;->run()V

    const-string v0, "start memory leak"

    .line 255
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "MemoryLeak"

    invoke-static {v1, v0}, Lcom/ali/telescope/util/TelescopeLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 256
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;Z)Z

    .line 257
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/memleak/b;->b(Lcom/ali/telescope/internal/plugins/memleak/b;Z)Z

    .line 259
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/memleak/b;->pluginID:Ljava/lang/String;

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v2, v2, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    iget v2, v2, Lcom/ali/telescope/internal/plugins/memleak/b;->priority:I

    const/4 v3, 0x7

    invoke-interface {v0, v3, v1, v2}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->requestPause(ILjava/lang/String;I)Z

    .line 260
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Landroid/app/Application;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-string v4, "last_memleak_time"

    invoke-static {v0, v4, v1, v2}, Lcom/ali/telescope/util/i;->a(Landroid/content/Context;Ljava/lang/String;J)V

    .line 261
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->b(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/ali/telescope/internal/plugins/memleak/KeyedWeakReference;

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v4, v4, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v4}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Landroid/app/Application;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v1, v2, v4}, Lcom/ali/telescope/internal/plugins/memleak/MemoryLeak;->forkAndAnalyze(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 262
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;)Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    iget-object v1, v1, Lcom/ali/telescope/internal/plugins/memleak/b;->pluginID:Ljava/lang/String;

    iget-object v2, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v2, v2, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    iget v2, v2, Lcom/ali/telescope/internal/plugins/memleak/b;->priority:I

    invoke-interface {v0, v3, v1, v2}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->requestResume(ILjava/lang/String;I)Z

    .line 263
    iget-object v0, p0, Lcom/ali/telescope/internal/plugins/memleak/b$3$1;->a:Lcom/ali/telescope/internal/plugins/memleak/b$3;

    iget-object v0, v0, Lcom/ali/telescope/internal/plugins/memleak/b$3;->a:Lcom/ali/telescope/internal/plugins/memleak/b;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/ali/telescope/internal/plugins/memleak/b;->a(Lcom/ali/telescope/internal/plugins/memleak/b;Z)Z

    return-void
.end method

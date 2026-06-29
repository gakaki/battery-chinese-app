.class Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$3;
.super Ljava/lang/Object;
.source "IOMonitorPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->onWriteToDisk(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;

.field final synthetic a:Lcom/ali/telescope/internal/plugins/threadio/a;

.field final synthetic aN:I

.field final synthetic b:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;Lcom/ali/telescope/internal/plugins/threadio/a;ILjava/lang/Throwable;)V
    .locals 0

    .line 128
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$3;->a:Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;

    iput-object p2, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$3;->a:Lcom/ali/telescope/internal/plugins/threadio/a;

    iput p3, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$3;->aN:I

    iput-object p4, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$3;->b:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 131
    invoke-static {}, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->access$000()Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v0

    invoke-interface {v0}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$3;->a:Lcom/ali/telescope/internal/plugins/threadio/a;

    invoke-interface {v0, v1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    .line 132
    invoke-static {}, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->access$100()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 133
    invoke-static {}, Lcom/ali/telescope/internal/a/a;->a()Lcom/ali/telescope/internal/a/a;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$3;->a:Lcom/ali/telescope/internal/plugins/threadio/a;

    const-string v2, "MainThreadIoPlugin"

    const-string v3, "Write"

    invoke-virtual {v0, v2, v3, v1}, Lcom/ali/telescope/internal/a/a;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 134
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "write time : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$3;->aN:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " stack : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$3;->b:Ljava/lang/Throwable;

    invoke-static {v3}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const-string v1, "IOMonitor"

    invoke-static {v1, v0}, Lcom/ali/telescope/util/TelescopeLog;->d(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_0
    return-void
.end method

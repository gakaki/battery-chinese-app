.class final Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$1;
.super Ljava/lang/Object;
.source "IOMonitorPlugin.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->onSqlTime(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic V:J

.field final synthetic a:Lcom/ali/telescope/internal/plugins/threadio/a;

.field final synthetic b:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/plugins/threadio/a;JLjava/lang/Throwable;)V
    .locals 0

    .line 88
    iput-object p1, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$1;->a:Lcom/ali/telescope/internal/plugins/threadio/a;

    iput-wide p2, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$1;->V:J

    iput-object p4, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$1;->b:Ljava/lang/Throwable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 91
    invoke-static {}, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->access$000()Lcom/ali/telescope/base/plugin/ITelescopeContext;

    move-result-object v0

    invoke-interface {v0}, Lcom/ali/telescope/base/plugin/ITelescopeContext;->getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;

    move-result-object v0

    iget-object v1, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$1;->a:Lcom/ali/telescope/internal/plugins/threadio/a;

    invoke-interface {v0, v1}, Lcom/ali/telescope/base/report/IBeanReport;->send(Lcom/ali/telescope/base/report/IReportBean;)V

    .line 92
    invoke-static {}, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin;->access$100()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    .line 93
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Sql time : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$1;->V:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " stack : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ali/telescope/internal/plugins/threadio/IOMonitorPlugin$1;->b:Ljava/lang/Throwable;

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

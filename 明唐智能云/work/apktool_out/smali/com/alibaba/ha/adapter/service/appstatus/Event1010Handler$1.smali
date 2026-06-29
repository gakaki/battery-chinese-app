.class public Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$1;
.super Ljava/lang/Object;
.source "Event1010Handler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->init(Landroid/app/Application;Ljava/util/Map;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;


# direct methods
.method public constructor <init>(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$1;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 58
    iget-object v0, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$1;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    invoke-static {v0}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$000(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 59
    :try_start_0
    iget-object v1, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$1;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    invoke-static {v1}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$100(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;)Ljava/util/List;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    .line 61
    iget-object v3, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$1;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v3, v4}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$202(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;Ljava/util/List;)Ljava/util/List;

    goto :goto_0

    .line 63
    :cond_0
    iget-object v1, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$1;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    invoke-static {v1, v2}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$202(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;Ljava/util/List;)Ljava/util/List;

    .line 69
    :goto_0
    iget-object v1, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$1;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    invoke-static {v1}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$200(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$1;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    invoke-static {v1}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$200(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_1

    iget-object v1, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$1;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, ""

    :try_start_1
    iget-object v4, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$1;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    invoke-static {v4, v2}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$300(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;Ljava/lang/Long;)Ljava/util/Map;

    move-result-object v2

    invoke-static {v1, v3, v2}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$400(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;Ljava/lang/Object;Ljava/util/Map;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 70
    iget-object v1, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$1;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    invoke-static {v1}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$500(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;)V

    .line 72
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

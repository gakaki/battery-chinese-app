.class public Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$2;
.super Ljava/lang/Object;
.source "Event1010Handler.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->_send1010Hit(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

.field public final synthetic val$aHowLongForegroundStay:J


# direct methods
.method public constructor <init>(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;J)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$2;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    iput-wide p2, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$2;->val$aHowLongForegroundStay:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    .line 83
    iget-object v0, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$2;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    invoke-static {v0}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$000(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 84
    :try_start_0
    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1}, Ljava/util/Date;->getTime()J

    move-result-wide v1

    .line 87
    iget-object v3, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$2;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$2;->val$aHowLongForegroundStay:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$2;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$300(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;Ljava/lang/Long;)Ljava/util/Map;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$400(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;Ljava/lang/Object;Ljava/util/Map;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 90
    iget-object v1, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$2;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    invoke-static {v1}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$500(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;)V

    goto :goto_0

    .line 92
    :cond_0
    iget-object v3, p0, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler$2;->this$0:Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;->access$600(Lcom/alibaba/ha/adapter/service/appstatus/Event1010Handler;Ljava/lang/Long;)V

    .line 95
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

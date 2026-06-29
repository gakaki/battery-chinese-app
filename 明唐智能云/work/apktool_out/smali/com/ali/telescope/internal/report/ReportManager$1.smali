.class Lcom/ali/telescope/internal/report/ReportManager$1;
.super Ljava/lang/Object;
.source "ReportManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ali/telescope/internal/report/ReportManager;

.field final synthetic val$bean:Lcom/ali/telescope/base/report/IReportBean;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/report/ReportManager;Lcom/ali/telescope/base/report/IReportBean;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->this$0:Lcom/ali/telescope/internal/report/ReportManager;

    iput-object p2, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 7

    const/4 v0, 0x0

    .line 60
    :try_start_0
    iget-object v1, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    instance-of v1, v1, Lcom/ali/telescope/base/report/IReportStringBean;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, ", Body:"

    const-string v3, ", time:"

    const-string v4, "send type: 0x"

    const/4 v5, 0x1

    const-string v6, "ReportManager"

    if-eqz v1, :cond_0

    :try_start_1
    new-array v1, v5, [Ljava/lang/String;

    .line 61
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    invoke-interface {v4}, Lcom/ali/telescope/base/report/IReportBean;->getType()S

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    .line 62
    invoke-interface {v3}, Lcom/ali/telescope/base/report/IReportBean;->getTime()J

    move-result-wide v3

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    check-cast v2, Lcom/ali/telescope/base/report/IReportStringBean;

    invoke-interface {v2}, Lcom/ali/telescope/base/report/IReportStringBean;->getBody()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    .line 61
    invoke-static {v6, v1}, Lcom/ali/telescope/util/TelescopeLog;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 64
    iget-object v1, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    check-cast v1, Lcom/ali/telescope/base/report/IReportStringBean;

    invoke-interface {v1}, Lcom/ali/telescope/base/report/IReportStringBean;->getBody()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 65
    iget-object v1, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->this$0:Lcom/ali/telescope/internal/report/ReportManager;

    iget-object v2, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    invoke-interface {v2}, Lcom/ali/telescope/base/report/IReportBean;->getType()S

    move-result v2

    iget-object v3, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    invoke-interface {v3}, Lcom/ali/telescope/base/report/IReportBean;->getTime()J

    move-result-wide v3

    iget-object v5, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    check-cast v5, Lcom/ali/telescope/base/report/IReportStringBean;

    invoke-interface {v5}, Lcom/ali/telescope/base/report/IReportStringBean;->getBody()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v2, v3, v4, v5}, Lcom/ali/telescope/internal/report/ReportManager;->access$200(Lcom/ali/telescope/internal/report/ReportManager;SJLjava/lang/String;)V

    goto/16 :goto_0

    .line 67
    :cond_0
    iget-object v1, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    instance-of v1, v1, Lcom/ali/telescope/base/report/IReportRawByteBean;

    if-eqz v1, :cond_1

    new-array v1, v5, [Ljava/lang/String;

    .line 68
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    invoke-interface {v4}, Lcom/ali/telescope/base/report/IReportBean;->getType()S

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    .line 69
    invoke-interface {v3}, Lcom/ali/telescope/base/report/IReportBean;->getTime()J

    move-result-wide v3

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    check-cast v2, Lcom/ali/telescope/base/report/IReportRawByteBean;

    invoke-interface {v2}, Lcom/ali/telescope/base/report/IReportRawByteBean;->getBody()[B

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    .line 68
    invoke-static {v6, v1}, Lcom/ali/telescope/util/TelescopeLog;->v(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 71
    iget-object v1, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    check-cast v1, Lcom/ali/telescope/base/report/IReportRawByteBean;

    invoke-interface {v1}, Lcom/ali/telescope/base/report/IReportRawByteBean;->getBody()[B

    move-result-object v1

    if-eqz v1, :cond_3

    .line 72
    iget-object v1, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->this$0:Lcom/ali/telescope/internal/report/ReportManager;

    iget-object v2, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    invoke-interface {v2}, Lcom/ali/telescope/base/report/IReportBean;->getType()S

    move-result v2

    iget-object v3, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    invoke-interface {v3}, Lcom/ali/telescope/base/report/IReportBean;->getTime()J

    move-result-wide v3

    iget-object v5, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    check-cast v5, Lcom/ali/telescope/base/report/IReportRawByteBean;

    invoke-interface {v5}, Lcom/ali/telescope/base/report/IReportRawByteBean;->getBody()[B

    move-result-object v5

    invoke-static {v1, v2, v3, v4, v5}, Lcom/ali/telescope/internal/report/ReportManager;->access$300(Lcom/ali/telescope/internal/report/ReportManager;SJ[B)V

    goto :goto_0

    .line 74
    :cond_1
    iget-object v1, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    instance-of v1, v1, Lcom/ali/telescope/base/report/IReportErrorBean;

    if-eqz v1, :cond_2

    .line 75
    iget-object v1, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    check-cast v1, Lcom/ali/telescope/base/report/IReportErrorBean;

    invoke-interface {v1}, Lcom/ali/telescope/base/report/IReportErrorBean;->getBody()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 76
    iget-object v1, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    check-cast v1, Lcom/ali/telescope/base/report/IReportErrorBean;

    invoke-static {v1}, Lcom/ali/telescope/internal/report/ErrorReportManager;->adapter(Lcom/ali/telescope/base/report/IReportErrorBean;)V

    goto :goto_0

    :cond_2
    new-array v1, v5, [Ljava/lang/String;

    .line 79
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "You should pick a right concrete Bean interface, type: 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    invoke-interface {v3}, Lcom/ali/telescope/base/report/IReportBean;->getType()S

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v1, v0

    invoke-static {v6, v1}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 80
    iget-object v1, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->this$0:Lcom/ali/telescope/internal/report/ReportManager;

    iget-object v2, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    invoke-interface {v2}, Lcom/ali/telescope/base/report/IReportBean;->getType()S

    move-result v2

    iget-object v3, p0, Lcom/ali/telescope/internal/report/ReportManager$1;->val$bean:Lcom/ali/telescope/base/report/IReportBean;

    invoke-interface {v3}, Lcom/ali/telescope/base/report/IReportBean;->getTime()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Lcom/ali/telescope/internal/report/ReportManager;->access$400(Lcom/ali/telescope/internal/report/ReportManager;SJ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    .line 83
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "native method not found.\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v1, v0}, Lcom/ali/telescope/util/TelescopeLog;->e(Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_3
    :goto_0
    return-void
.end method

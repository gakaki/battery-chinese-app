.class Lcom/ali/telescope/internal/report/ReportManager$2;
.super Ljava/lang/Object;
.source "ReportManager.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/ali/telescope/internal/report/ReportManager;->initSuperLog(Landroid/app/Application;Ljava/util/HashMap;Ljava/util/HashMap;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/ali/telescope/internal/report/ReportManager;

.field final synthetic val$appInfos:Ljava/util/HashMap;

.field final synthetic val$application:Landroid/app/Application;

.field final synthetic val$deviceInfos:Ljava/util/HashMap;


# direct methods
.method constructor <init>(Lcom/ali/telescope/internal/report/ReportManager;Landroid/app/Application;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .locals 0

    .line 104
    iput-object p1, p0, Lcom/ali/telescope/internal/report/ReportManager$2;->this$0:Lcom/ali/telescope/internal/report/ReportManager;

    iput-object p2, p0, Lcom/ali/telescope/internal/report/ReportManager$2;->val$application:Landroid/app/Application;

    iput-object p3, p0, Lcom/ali/telescope/internal/report/ReportManager$2;->val$appInfos:Ljava/util/HashMap;

    iput-object p4, p0, Lcom/ali/telescope/internal/report/ReportManager$2;->val$deviceInfos:Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 107
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->access$500()B

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string v0, "ReportManager"

    const-string v1, "initing, but so was loaded failed!"

    .line 108
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 112
    :cond_0
    invoke-static {}, Lcom/ali/telescope/internal/report/ProtocolConstants;->getTypeDescriptor()Ljava/util/HashMap;

    move-result-object v7

    .line 114
    iget-object v0, p0, Lcom/ali/telescope/internal/report/ReportManager$2;->val$application:Landroid/app/Application;

    invoke-static {v0}, Lcom/ali/telescope/internal/report/ReportManager;->getPathPrefix(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 115
    iget-object v1, p0, Lcom/ali/telescope/internal/report/ReportManager$2;->val$application:Landroid/app/Application;

    invoke-static {v1}, Lcom/ali/telescope/internal/report/ReportManager;->getPathCachPrefix(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 116
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/ali/telescope/internal/report/ReportManager;->session:J

    .line 117
    iget-object v2, p0, Lcom/ali/telescope/internal/report/ReportManager$2;->this$0:Lcom/ali/telescope/internal/report/ReportManager;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v4, Lcom/ali/telescope/internal/report/ReportManager;->session:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-wide v4, Lcom/ali/telescope/internal/report/ReportManager;->session:J

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lcom/ali/telescope/internal/report/ReportManager$2;->val$appInfos:Ljava/util/HashMap;

    iget-object v6, p0, Lcom/ali/telescope/internal/report/ReportManager$2;->val$deviceInfos:Ljava/util/HashMap;

    invoke-static/range {v2 .. v7}, Lcom/ali/telescope/internal/report/ReportManager;->access$600(Lcom/ali/telescope/internal/report/ReportManager;Ljava/lang/String;Ljava/lang/String;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    .line 118
    invoke-static {v0}, Lcom/ali/telescope/internal/report/ReportManager;->access$502(B)B

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    .line 120
    invoke-static {v0}, Lcom/ali/telescope/internal/report/ReportManager;->access$502(B)B

    :goto_0
    return-void
.end method

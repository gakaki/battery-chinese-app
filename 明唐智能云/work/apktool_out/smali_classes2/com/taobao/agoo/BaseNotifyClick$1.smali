.class Lcom/taobao/agoo/BaseNotifyClick$1;
.super Ljava/lang/Object;
.source "BaseNotifyClick.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/agoo/BaseNotifyClick;->buildMessage(Landroid/content/Intent;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/taobao/agoo/BaseNotifyClick;

.field final synthetic val$intent:Landroid/content/Intent;


# direct methods
.method constructor <init>(Lcom/taobao/agoo/BaseNotifyClick;Landroid/content/Intent;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->this$0:Lcom/taobao/agoo/BaseNotifyClick;

    iput-object p2, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->val$intent:Landroid/content/Intent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    const-string v0, "onMessage"

    const-string v1, "MPS.BaseNotifyClick"

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 53
    :try_start_0
    iget-object v4, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->val$intent:Landroid/content/Intent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v4, :cond_2

    .line 56
    :try_start_1
    iget-object v4, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->this$0:Lcom/taobao/agoo/BaseNotifyClick;

    iget-object v5, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->val$intent:Landroid/content/Intent;

    invoke-static {v4, v5}, Lcom/taobao/agoo/BaseNotifyClick;->access$000(Lcom/taobao/agoo/BaseNotifyClick;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-object v4, v2

    .line 60
    :goto_0
    :try_start_2
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_1

    iget-object v5, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->this$0:Lcom/taobao/agoo/BaseNotifyClick;

    invoke-static {v5}, Lcom/taobao/agoo/BaseNotifyClick;->access$100(Lcom/taobao/agoo/BaseNotifyClick;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-nez v5, :cond_1

    .line 63
    :try_start_3
    invoke-static {}, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->getPushParser()Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushParser;

    move-result-object v5

    iget-object v6, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->this$0:Lcom/taobao/agoo/BaseNotifyClick;

    invoke-static {v6}, Lcom/taobao/agoo/BaseNotifyClick;->access$200(Lcom/taobao/agoo/BaseNotifyClick;)Landroid/content/Context;

    move-result-object v6

    iget-object v7, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->this$0:Lcom/taobao/agoo/BaseNotifyClick;

    invoke-static {v7}, Lcom/taobao/agoo/BaseNotifyClick;->access$100(Lcom/taobao/agoo/BaseNotifyClick;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v6, v4, v7}, Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushParser;->parseMsg(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    nop

    :goto_1
    if-nez v2, :cond_0

    .line 68
    :try_start_4
    iget-object v4, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->this$0:Lcom/taobao/agoo/BaseNotifyClick;

    iget-object v5, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->val$intent:Landroid/content/Intent;

    invoke-virtual {v4, v5}, Lcom/taobao/agoo/BaseNotifyClick;->onParseFailed(Landroid/content/Intent;)V

    goto :goto_2

    .line 70
    :cond_0
    iget-object v4, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->this$0:Lcom/taobao/agoo/BaseNotifyClick;

    invoke-static {v4, v2}, Lcom/taobao/agoo/BaseNotifyClick;->access$300(Lcom/taobao/agoo/BaseNotifyClick;Landroid/content/Intent;)V

    goto :goto_2

    .line 74
    :cond_1
    iget-object v4, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->this$0:Lcom/taobao/agoo/BaseNotifyClick;

    iget-object v5, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->val$intent:Landroid/content/Intent;

    invoke-virtual {v4, v5}, Lcom/taobao/agoo/BaseNotifyClick;->onNotPushData(Landroid/content/Intent;)V

    const-string v4, "parseMsgFromNotifyListener null!!"

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/Object;

    const-string v6, "source"

    aput-object v6, v5, v3

    const/4 v6, 0x1

    .line 75
    iget-object v7, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->this$0:Lcom/taobao/agoo/BaseNotifyClick;

    invoke-static {v7}, Lcom/taobao/agoo/BaseNotifyClick;->access$100(Lcom/taobao/agoo/BaseNotifyClick;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-static {v1, v4, v5}, Lcom/taobao/accs/utl/ALog;->w(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    :cond_2
    :goto_2
    if-eqz v2, :cond_3

    .line 84
    :try_start_5
    iget-object v4, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->this$0:Lcom/taobao/agoo/BaseNotifyClick;

    invoke-virtual {v4, v2}, Lcom/taobao/agoo/BaseNotifyClick;->onMessage(Landroid/content/Intent;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_3

    :catchall_2
    move-exception v2

    new-array v3, v3, [Ljava/lang/Object;

    .line 87
    invoke-static {v1, v0, v2, v3}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    goto :goto_3

    :catchall_3
    move-exception v4

    :try_start_6
    const-string v5, "buildMessage"

    new-array v6, v3, [Ljava/lang/Object;

    .line 79
    invoke-static {v1, v5, v4, v6}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    if-eqz v2, :cond_3

    .line 84
    :try_start_7
    iget-object v4, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->this$0:Lcom/taobao/agoo/BaseNotifyClick;

    invoke-virtual {v4, v2}, Lcom/taobao/agoo/BaseNotifyClick;->onMessage(Landroid/content/Intent;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception v2

    new-array v3, v3, [Ljava/lang/Object;

    .line 87
    invoke-static {v1, v0, v2, v3}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :cond_3
    :goto_3
    return-void

    :catchall_5
    move-exception v4

    if-eqz v2, :cond_4

    .line 84
    :try_start_8
    iget-object v5, p0, Lcom/taobao/agoo/BaseNotifyClick$1;->this$0:Lcom/taobao/agoo/BaseNotifyClick;

    invoke-virtual {v5, v2}, Lcom/taobao/agoo/BaseNotifyClick;->onMessage(Landroid/content/Intent;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_4

    :catchall_6
    move-exception v2

    new-array v3, v3, [Ljava/lang/Object;

    .line 87
    invoke-static {v1, v0, v2, v3}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    .line 90
    :cond_4
    :goto_4
    throw v4
.end method

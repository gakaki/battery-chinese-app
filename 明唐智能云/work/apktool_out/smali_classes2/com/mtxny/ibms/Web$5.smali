.class Lcom/mtxny/ibms/Web$5;
.super Ljava/util/TimerTask;
.source "Web.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Web;->uploadTimerStart()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Web;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 937
    iput-object p1, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 940
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$800(Lcom/mtxny/ibms/Web;)I

    move-result v0

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    .line 941
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/mtxny/ibms/Web;->access$802(Lcom/mtxny/ibms/Web;I)I

    goto :goto_0

    .line 943
    :cond_0
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$808(Lcom/mtxny/ibms/Web;)I

    .line 946
    :goto_0
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$800(Lcom/mtxny/ibms/Web;)I

    move-result v0

    const/4 v1, 0x1

    const-string v2, "nettest"

    if-ne v0, v1, :cond_1

    const-string v0, "--uploadTimerTask  state---"

    .line 948
    invoke-static {v2, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 949
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    const-string v1, "stateread"

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/Web;->sendMsg(Ljava/lang/String;)V

    .line 952
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$800(Lcom/mtxny/ibms/Web;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    const-string v0, "--uploadTimerTask  setting---"

    .line 954
    invoke-static {v2, v0}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 955
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    const-string v1, "settingread"

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/Web;->sendMsg(Ljava/lang/String;)V

    .line 958
    :cond_2
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$800(Lcom/mtxny/ibms/Web;)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_3

    .line 960
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$900(Lcom/mtxny/ibms/Web;)V

    .line 963
    :cond_3
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$800(Lcom/mtxny/ibms/Web;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_4

    .line 964
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$1000(Lcom/mtxny/ibms/Web;)V

    .line 967
    :cond_4
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$800(Lcom/mtxny/ibms/Web;)I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_5

    .line 969
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$1100(Lcom/mtxny/ibms/Web;)V

    .line 972
    :cond_5
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$800(Lcom/mtxny/ibms/Web;)I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_6

    .line 973
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$1200(Lcom/mtxny/ibms/Web;)V

    .line 975
    :cond_6
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$800(Lcom/mtxny/ibms/Web;)I

    move-result v0

    const/4 v1, 0x7

    if-ne v0, v1, :cond_7

    .line 976
    iget-object v0, p0, Lcom/mtxny/ibms/Web$5;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {v0}, Lcom/mtxny/ibms/Web;->access$1300(Lcom/mtxny/ibms/Web;)V

    :cond_7
    return-void
.end method

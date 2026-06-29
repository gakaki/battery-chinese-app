.class Lcom/mtxny/ibms/HomeBottomFragment1$11;
.super Ljava/util/TimerTask;
.source "HomeBottomFragment1.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;->startUpTimer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment1;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 1470
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$11;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "maptest"

    const-string v1, "------upTimerTask-----"

    .line 1474
    invoke-static {v0, v1}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1477
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$11;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1300(Lcom/mtxny/ibms/HomeBottomFragment1;)Landroid/os/Handler;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

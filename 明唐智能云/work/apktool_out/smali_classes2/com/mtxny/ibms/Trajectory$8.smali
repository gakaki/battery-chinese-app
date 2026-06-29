.class Lcom/mtxny/ibms/Trajectory$8;
.super Ljava/util/TimerTask;
.source "Trajectory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Trajectory;->startTrajTimer()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Trajectory;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Trajectory;)V
    .locals 0

    .line 1175
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory$8;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1178
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory$8;->this$0:Lcom/mtxny/ibms/Trajectory;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/mtxny/ibms/Trajectory$8;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-static {v2}, Lcom/mtxny/ibms/Trajectory;->access$1300(Lcom/mtxny/ibms/Trajectory;)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mtxny/ibms/Trajectory;->access$1400(Lcom/mtxny/ibms/Trajectory;Ljava/lang/String;)V

    return-void
.end method

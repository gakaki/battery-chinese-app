.class Lcom/mtxny/ibms/Trajectory$2;
.super Ljava/lang/Object;
.source "Trajectory.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Trajectory;->postGetAppDeviceTrajectory(Ljava/lang/String;Ljava/lang/String;)V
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

    .line 323
    iput-object p1, p0, Lcom/mtxny/ibms/Trajectory$2;->this$0:Lcom/mtxny/ibms/Trajectory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 326
    iget-object v0, p0, Lcom/mtxny/ibms/Trajectory$2;->this$0:Lcom/mtxny/ibms/Trajectory;

    const v1, 0x7f0f0249

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/mtxny/ibms/loading/LoadingDialog;->show(Landroid/content/Context;IZLandroid/content/DialogInterface$OnClickListener;)V

    return-void
.end method

.class Lcom/mtxny/ibms/ElectronicFence$3;
.super Ljava/lang/Object;
.source "ElectronicFence.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ElectronicFence;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ElectronicFence;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ElectronicFence;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$3;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 89
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFence$3;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    const-class v1, Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 90
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFence$3;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v0}, Lcom/mtxny/ibms/ElectronicFence;->access$000(Lcom/mtxny/ibms/ElectronicFence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "device_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 91
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFence$3;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v0}, Lcom/mtxny/ibms/ElectronicFence;->access$100(Lcom/mtxny/ibms/ElectronicFence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "device_no"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "elementNum"

    const-string v1, ""

    .line 92
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "isAddFence"

    const/4 v1, 0x1

    .line 93
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 94
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFence$3;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v0}, Lcom/mtxny/ibms/ElectronicFence;->access$200(Lcom/mtxny/ibms/ElectronicFence;)D

    move-result-wide v0

    const-string v2, "curLat"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    .line 95
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFence$3;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v0}, Lcom/mtxny/ibms/ElectronicFence;->access$300(Lcom/mtxny/ibms/ElectronicFence;)D

    move-result-wide v0

    const-string v2, "curLng"

    invoke-virtual {p1, v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    .line 96
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFence$3;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    iget-object v0, v0, Lcom/mtxny/ibms/ElectronicFence;->existNums:Ljava/util/ArrayList;

    const-string v1, "existNums"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 97
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFence$3;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/ElectronicFence;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

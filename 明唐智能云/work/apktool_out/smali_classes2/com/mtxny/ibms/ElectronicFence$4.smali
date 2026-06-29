.class Lcom/mtxny/ibms/ElectronicFence$4;
.super Ljava/lang/Object;
.source "ElectronicFence.java"

# interfaces
.implements Lcom/mtxny/ibms/ElectronicFenceAdapter$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ElectronicFence;->setAdapter()V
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

    .line 124
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$4;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public ItemClick(Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;)V
    .locals 3

    .line 127
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFence$4;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    const-class v2, Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 128
    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFence$4;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v1}, Lcom/mtxny/ibms/ElectronicFence;->access$000(Lcom/mtxny/ibms/ElectronicFence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "device_id"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 129
    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFence$4;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {v1}, Lcom/mtxny/ibms/ElectronicFence;->access$100(Lcom/mtxny/ibms/ElectronicFence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "device_no"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 130
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->getNumber()Ljava/lang/String;

    move-result-object p1

    const-string v1, "elementNum"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 131
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$4;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFence;->access$200(Lcom/mtxny/ibms/ElectronicFence;)D

    move-result-wide v1

    const-string p1, "curLat"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    .line 132
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$4;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFence;->access$300(Lcom/mtxny/ibms/ElectronicFence;)D

    move-result-wide v1

    const-string p1, "curLng"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    .line 133
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFence$4;->this$0:Lcom/mtxny/ibms/ElectronicFence;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/ElectronicFence;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

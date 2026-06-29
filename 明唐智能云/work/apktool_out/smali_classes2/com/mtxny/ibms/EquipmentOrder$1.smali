.class Lcom/mtxny/ibms/EquipmentOrder$1;
.super Ljava/lang/Object;
.source "EquipmentOrder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/EquipmentOrder;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/EquipmentOrder;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/EquipmentOrder;)V
    .locals 0

    .line 19
    iput-object p1, p0, Lcom/mtxny/ibms/EquipmentOrder$1;->this$0:Lcom/mtxny/ibms/EquipmentOrder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 24
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/EquipmentOrder$1;->this$0:Lcom/mtxny/ibms/EquipmentOrder;

    const-class v1, Lcom/mtxny/ibms/HomeBottom;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 26
    iget-object v0, p0, Lcom/mtxny/ibms/EquipmentOrder$1;->this$0:Lcom/mtxny/ibms/EquipmentOrder;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/EquipmentOrder;->startActivity(Landroid/content/Intent;)V

    .line 27
    iget-object p1, p0, Lcom/mtxny/ibms/EquipmentOrder$1;->this$0:Lcom/mtxny/ibms/EquipmentOrder;

    invoke-virtual {p1}, Lcom/mtxny/ibms/EquipmentOrder;->finish()V

    return-void
.end method

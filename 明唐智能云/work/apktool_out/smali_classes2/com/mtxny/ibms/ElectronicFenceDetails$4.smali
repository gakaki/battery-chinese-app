.class Lcom/mtxny/ibms/ElectronicFenceDetails$4;
.super Ljava/lang/Object;
.source "ElectronicFenceDetails.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ElectronicFenceDetails;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ElectronicFenceDetails;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$4;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 154
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$4;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$100(Lcom/mtxny/ibms/ElectronicFenceDetails;)D

    move-result-wide v0

    iget-object v2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$4;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {v2}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$200(Lcom/mtxny/ibms/ElectronicFenceDetails;)D

    move-result-wide v2

    invoke-static {p1, v0, v1, v2, v3}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$300(Lcom/mtxny/ibms/ElectronicFenceDetails;DD)V

    return-void
.end method

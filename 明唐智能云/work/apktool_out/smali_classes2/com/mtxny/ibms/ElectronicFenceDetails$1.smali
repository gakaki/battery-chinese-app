.class Lcom/mtxny/ibms/ElectronicFenceDetails$1;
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

    .line 131
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$1;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 134
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$1;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->finish()V

    return-void
.end method

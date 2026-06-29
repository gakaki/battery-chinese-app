.class Lcom/mtxny/ibms/ElectronicFenceDetails$6;
.super Ljava/lang/Object;
.source "ElectronicFenceDetails.java"

# interfaces
.implements Ljava/lang/Runnable;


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

    .line 207
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$6;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$6;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$1000(Lcom/mtxny/ibms/ElectronicFenceDetails;)V

    return-void
.end method

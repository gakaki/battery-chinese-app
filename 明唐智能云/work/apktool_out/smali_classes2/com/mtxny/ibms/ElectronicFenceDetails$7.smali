.class Lcom/mtxny/ibms/ElectronicFenceDetails$7;
.super Ljava/lang/Object;
.source "ElectronicFenceDetails.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ElectronicFenceDetails;->showInputDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

.field final synthetic val$alertDialog:Landroid/app/AlertDialog;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ElectronicFenceDetails;Landroid/app/AlertDialog;)V
    .locals 0

    .line 248
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$7;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    iput-object p2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$7;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 251
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$7;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->cancel()V

    .line 252
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$7;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->finish()V

    return-void
.end method

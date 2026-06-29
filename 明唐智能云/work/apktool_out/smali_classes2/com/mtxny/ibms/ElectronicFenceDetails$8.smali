.class Lcom/mtxny/ibms/ElectronicFenceDetails$8;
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

.field final synthetic val$etContent:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ElectronicFenceDetails;Landroid/widget/EditText;Landroid/app/AlertDialog;)V
    .locals 0

    .line 269
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    iput-object p2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->val$etContent:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 273
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$1100(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/util/ArrayList;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->val$etContent:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 274
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    const v0, 0x7f0f02c2

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 278
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->val$etContent:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isNotEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 279
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->val$alertDialog:Landroid/app/AlertDialog;

    invoke-virtual {p1}, Landroid/app/AlertDialog;->cancel()V

    .line 282
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->val$etContent:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$502(Lcom/mtxny/ibms/ElectronicFenceDetails;Ljava/lang/String;)Ljava/lang/String;

    .line 284
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    const v2, 0x7f0f0071

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {v1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$500(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    const v2, 0x7f0f0067

    .line 285
    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {v1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$1200(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mtxny/ibms/ElectronicFenceDetails;->mWindowText:Ljava/lang/String;

    goto :goto_0

    .line 288
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$8;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    const v0, 0x7f0f0075

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

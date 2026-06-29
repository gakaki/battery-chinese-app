.class Lcom/mtxny/ibms/ElectronicFenceAdapter$2$1;
.super Ljava/lang/Object;
.source "ElectronicFenceAdapter.java"

# interfaces
.implements Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ElectronicFenceAdapter$2;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mtxny/ibms/ElectronicFenceAdapter$2;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ElectronicFenceAdapter$2;I)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2$1;->this$1:Lcom/mtxny/ibms/ElectronicFenceAdapter$2;

    iput p2, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onConfirm(Ljava/lang/String;)V
    .locals 2

    .line 100
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2$1;->this$1:Lcom/mtxny/ibms/ElectronicFenceAdapter$2;

    iget-object p1, p1, Lcom/mtxny/ibms/ElectronicFenceAdapter$2;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2$1;->this$1:Lcom/mtxny/ibms/ElectronicFenceAdapter$2;

    iget-object v0, v0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    iget-object v0, v0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->mList:Ljava/util/List;

    iget v1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2$1;->val$position:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;->getNumber()Ljava/lang/String;

    move-result-object v0

    iget v1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2$1;->val$position:I

    invoke-static {p1, v0, v1}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->access$200(Lcom/mtxny/ibms/ElectronicFenceAdapter;Ljava/lang/String;I)V

    return-void
.end method

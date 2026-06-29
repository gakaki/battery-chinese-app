.class Lcom/mtxny/ibms/ElectronicFenceAdapter$2;
.super Ljava/lang/Object;
.source "ElectronicFenceAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ElectronicFenceAdapter;->onBindViewHolder(Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

.field final synthetic val$holder:Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ElectronicFenceAdapter;Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;)V
    .locals 0

    .line 86
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    iput-object p2, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2;->val$holder:Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 89
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2;->val$holder:Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ElectronicFenceAdapter$MyViewHolder;->getLayoutPosition()I

    move-result p1

    .line 91
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    invoke-static {v0}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->access$100(Lcom/mtxny/ibms/ElectronicFenceAdapter;)Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0f006f

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$2;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    .line 92
    invoke-static {v1}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->access$100(Lcom/mtxny/ibms/ElectronicFenceAdapter;)Landroid/content/Context;

    move-result-object v1

    new-instance v2, Lcom/mtxny/ibms/ElectronicFenceAdapter$2$1;

    invoke-direct {v2, p0, p1}, Lcom/mtxny/ibms/ElectronicFenceAdapter$2$1;-><init>(Lcom/mtxny/ibms/ElectronicFenceAdapter$2;I)V

    .line 91
    invoke-static {v0, v1, v2}, Lcom/mtxny/ibms/util/SimpleDialogUtil;->showBaseDialog(Ljava/lang/String;Landroid/content/Context;Lcom/mtxny/ibms/util/SimpleDialogUtil$OnDialogListener;)V

    return-void
.end method

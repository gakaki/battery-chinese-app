.class Lcom/mtxny/ibms/ElectronicFenceAdapter$1;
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

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ElectronicFenceAdapter;I)V
    .locals 0

    .line 76
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$1;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    iput p2, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$1;->val$position:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 79
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$1;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->access$000(Lcom/mtxny/ibms/ElectronicFenceAdapter;)Lcom/mtxny/ibms/ElectronicFenceAdapter$OnItemClickListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 80
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$1;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->access$000(Lcom/mtxny/ibms/ElectronicFenceAdapter;)Lcom/mtxny/ibms/ElectronicFenceAdapter$OnItemClickListener;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$1;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    iget-object v0, v0, Lcom/mtxny/ibms/ElectronicFenceAdapter;->mList:Ljava/util/List;

    iget v1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$1;->val$position:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;

    invoke-interface {p1, v0}, Lcom/mtxny/ibms/ElectronicFenceAdapter$OnItemClickListener;->ItemClick(Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean$RowItem;)V

    :cond_0
    return-void
.end method

.class Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;
.super Ljava/lang/Object;
.source "PopupWindowAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

.field final synthetic val$i:I


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/adapter/PopupWindowAdapter;I)V
    .locals 0

    .line 55
    iput-object p1, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;->this$0:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    iput p2, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;->val$i:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 60
    iget-object p1, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;->this$0:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    invoke-static {p1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->access$000(Lcom/mtxny/ibms/adapter/PopupWindowAdapter;)Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 61
    iget-object p1, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;->this$0:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    invoke-static {p1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->access$000(Lcom/mtxny/ibms/adapter/PopupWindowAdapter;)Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;->this$0:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    invoke-static {v0}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->access$100(Lcom/mtxny/ibms/adapter/PopupWindowAdapter;)Ljava/util/ArrayList;

    move-result-object v0

    iget v1, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;->val$i:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p1, v0}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDelitemListener;->onDelitemListener(Ljava/lang/String;)V

    .line 63
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;->this$0:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    invoke-virtual {p1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->notifyDataSetChanged()V

    .line 64
    iget-object p1, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;->this$0:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    invoke-static {p1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->access$100(Lcom/mtxny/ibms/adapter/PopupWindowAdapter;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_1

    .line 66
    iget-object p1, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;->this$0:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    invoke-static {p1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->access$200(Lcom/mtxny/ibms/adapter/PopupWindowAdapter;)Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 67
    iget-object p1, p0, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$1;->this$0:Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    invoke-static {p1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->access$200(Lcom/mtxny/ibms/adapter/PopupWindowAdapter;)Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;

    move-result-object p1

    invoke-interface {p1}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter$onDismissListener;->onDismissListener()V

    :cond_1
    return-void
.end method

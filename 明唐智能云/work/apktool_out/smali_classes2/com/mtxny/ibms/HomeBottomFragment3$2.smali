.class Lcom/mtxny/ibms/HomeBottomFragment3$2;
.super Ljava/lang/Object;
.source "HomeBottomFragment3.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment3;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment3;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment3;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 116
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment3;->etSearch:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 117
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment3;->access$000(Lcom/mtxny/ibms/HomeBottomFragment3;)V

    return-void
.end method

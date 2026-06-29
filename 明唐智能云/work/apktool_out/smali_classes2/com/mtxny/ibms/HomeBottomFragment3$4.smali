.class Lcom/mtxny/ibms/HomeBottomFragment3$4;
.super Ljava/lang/Object;
.source "HomeBottomFragment3.java"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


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

    .line 146
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x3

    if-ne p2, p1, :cond_0

    .line 151
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment3;->access$000(Lcom/mtxny/ibms/HomeBottomFragment3;)V

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

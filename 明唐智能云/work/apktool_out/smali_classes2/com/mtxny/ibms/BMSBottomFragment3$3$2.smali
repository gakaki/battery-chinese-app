.class Lcom/mtxny/ibms/BMSBottomFragment3$3$2;
.super Ljava/lang/Object;
.source "BMSBottomFragment3.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/BMSBottomFragment3$3;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mtxny/ibms/BMSBottomFragment3$3;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/BMSBottomFragment3$3;)V
    .locals 0

    .line 102
    iput-object p1, p0, Lcom/mtxny/ibms/BMSBottomFragment3$3$2;->this$1:Lcom/mtxny/ibms/BMSBottomFragment3$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 106
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottomFragment3$3$2;->this$1:Lcom/mtxny/ibms/BMSBottomFragment3$3;

    iget-object v0, v0, Lcom/mtxny/ibms/BMSBottomFragment3$3;->this$0:Lcom/mtxny/ibms/BMSBottomFragment3;

    invoke-virtual {v0}, Lcom/mtxny/ibms/BMSBottomFragment3;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/mtxny/ibms/HomeBottom;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x10000000

    .line 107
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 108
    iget-object v0, p0, Lcom/mtxny/ibms/BMSBottomFragment3$3$2;->this$1:Lcom/mtxny/ibms/BMSBottomFragment3$3;

    iget-object v0, v0, Lcom/mtxny/ibms/BMSBottomFragment3$3;->this$0:Lcom/mtxny/ibms/BMSBottomFragment3;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/BMSBottomFragment3;->startActivity(Landroid/content/Intent;)V

    .line 109
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p1

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

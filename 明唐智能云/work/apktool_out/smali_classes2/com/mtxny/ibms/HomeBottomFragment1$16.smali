.class Lcom/mtxny/ibms/HomeBottomFragment1$16;
.super Ljava/lang/Object;
.source "HomeBottomFragment1.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment1;->showBindPhoneDialog()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment1;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment1;)V
    .locals 0

    .line 1630
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 1633
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1400(Lcom/mtxny/ibms/HomeBottomFragment1;)Lcom/mtxny/ibms/widget/IosDialog;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/widget/IosDialog;->dismiss()V

    .line 1634
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment1;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Lcom/mtxny/ibms/Web;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1635
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    const v1, 0x7f0f005a

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "title"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1636
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://app.mtbms.com:883/front/battery_h5_android/dist/index.html#/details?sid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1500(Lcom/mtxny/ibms/HomeBottomFragment1;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&number="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment1$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment1;->access$1600(Lcom/mtxny/ibms/HomeBottomFragment1;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "url"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1637
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment1$16;->this$0:Lcom/mtxny/ibms/HomeBottomFragment1;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/HomeBottomFragment1;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

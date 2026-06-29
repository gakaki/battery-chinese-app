.class Lcom/mtxny/ibms/Login_Activity$16;
.super Ljava/lang/Object;
.source "Login_Activity.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Login_Activity;->initPopupWindow()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Login_Activity;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Login_Activity;)V
    .locals 0

    .line 388
    iput-object p1, p0, Lcom/mtxny/ibms/Login_Activity$16;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const p1, 0x7f090209

    .line 391
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 392
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "usermap"

    .line 393
    invoke-static {p2}, Lcom/mtxny/ibms/util/PreferenceUtil;->getMap(Ljava/lang/String;)Ljava/util/HashMap;

    move-result-object p2

    .line 394
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 395
    iget-object p4, p0, Lcom/mtxny/ibms/Login_Activity$16;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {p4}, Lcom/mtxny/ibms/Login_Activity;->access$200(Lcom/mtxny/ibms/Login_Activity;)Landroid/widget/PopupWindow;

    move-result-object p4

    invoke-virtual {p4}, Landroid/widget/PopupWindow;->dismiss()V

    .line 396
    iget-object p4, p0, Lcom/mtxny/ibms/Login_Activity$16;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {p4}, Lcom/mtxny/ibms/Login_Activity;->access$100(Lcom/mtxny/ibms/Login_Activity;)Ljava/util/ArrayList;

    move-result-object p4

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 397
    iget-object p3, p0, Lcom/mtxny/ibms/Login_Activity$16;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {p3}, Lcom/mtxny/ibms/Login_Activity;->access$100(Lcom/mtxny/ibms/Login_Activity;)Ljava/util/ArrayList;

    move-result-object p3

    const/4 p4, 0x0

    invoke-virtual {p3, p4, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 398
    iget-object p3, p0, Lcom/mtxny/ibms/Login_Activity$16;->this$0:Lcom/mtxny/ibms/Login_Activity;

    invoke-static {p3}, Lcom/mtxny/ibms/Login_Activity;->access$300(Lcom/mtxny/ibms/Login_Activity;)Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    move-result-object p3

    invoke-virtual {p3}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->notifyDataSetChanged()V

    .line 399
    iget-object p3, p0, Lcom/mtxny/ibms/Login_Activity$16;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object p3, p3, Lcom/mtxny/ibms/Login_Activity;->account_number:Landroid/widget/EditText;

    invoke-virtual {p3, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 400
    iget-object p1, p0, Lcom/mtxny/ibms/Login_Activity$16;->this$0:Lcom/mtxny/ibms/Login_Activity;

    iget-object p1, p1, Lcom/mtxny/ibms/Login_Activity;->password_et:Landroid/widget/EditText;

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

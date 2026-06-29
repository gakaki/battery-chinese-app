.class Lcom/mtxny/ibms/HomeBottomFragment2$26;
.super Ljava/lang/Object;
.source "HomeBottomFragment2.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->initPopupWindow(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment2;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;)V
    .locals 0

    .line 1518
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$26;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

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

    .line 1521
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    .line 1522
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1523
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$26;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$1000(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/widget/PopupWindow;

    move-result-object p2

    invoke-virtual {p2}, Landroid/widget/PopupWindow;->dismiss()V

    .line 1524
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$26;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 1525
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$26;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p2, p3, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1526
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$26;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "------test 3----"

    invoke-static {p3, p2}, Lcom/mtxny/ibms/util/LogUtil;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 1527
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$26;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$700(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "\\[|\\]"

    const-string p4, ""

    invoke-virtual {p2, p3, p4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "str_search_list"

    invoke-static {p3, p2}, Lcom/mtxny/ibms/util/PreferenceUtil;->commitString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1528
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$26;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$2300(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/adapter/PopupWindowAdapter;

    move-result-object p2

    invoke-virtual {p2}, Lcom/mtxny/ibms/adapter/PopupWindowAdapter;->notifyDataSetChanged()V

    .line 1529
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$26;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p2, p2, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 1530
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_0

    .line 1531
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$26;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p2, p2, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setSelection(I)V

    .line 1532
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$26;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 1533
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$26;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 1534
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$26;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->etSearch:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    :cond_0
    return-void
.end method

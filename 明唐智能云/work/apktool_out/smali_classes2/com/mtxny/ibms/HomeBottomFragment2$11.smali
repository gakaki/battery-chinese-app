.class Lcom/mtxny/ibms/HomeBottomFragment2$11;
.super Ljava/lang/Object;
.source "HomeBottomFragment2.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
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

    .line 526
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$11;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 534
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const p4, 0x7f09017e

    if-nez p2, :cond_0

    if-lez p3, :cond_0

    const-string p2, ""

    .line 535
    sput-object p2, Lcom/mtxny/ibms/HomeBottomFragment2;->searchText:Ljava/lang/String;

    .line 536
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$11;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$900(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 538
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    const/4 p2, 0x0

    if-lez p1, :cond_1

    .line 539
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$11;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$900(Lcom/mtxny/ibms/HomeBottomFragment2;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 541
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$11;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$000(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result p3

    invoke-static {p1, p3}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$100(Lcom/mtxny/ibms/HomeBottomFragment2;I)V

    .line 542
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$11;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$000(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result p3

    invoke-static {p1, p3}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$200(Lcom/mtxny/ibms/HomeBottomFragment2;I)V

    .line 543
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$11;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$300(Lcom/mtxny/ibms/HomeBottomFragment2;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 544
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$11;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1, p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$002(Lcom/mtxny/ibms/HomeBottomFragment2;I)I

    return-void
.end method

.class Lcom/mtxny/ibms/HomeBottomFragment4$2;
.super Ljava/lang/Object;
.source "HomeBottomFragment4.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment4;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment4;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment4;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment4$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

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

    const/16 p2, 0x8

    const/4 p4, 0x0

    if-lez p3, :cond_0

    .line 171
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p3

    if-nez p3, :cond_0

    .line 173
    iget-object p3, p0, Lcom/mtxny/ibms/HomeBottomFragment4$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {p3}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$000(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/widget/ListView;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 174
    iget-object p3, p0, Lcom/mtxny/ibms/HomeBottomFragment4$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {p3}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$100(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/widget/ListView;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/widget/ListView;->setVisibility(I)V

    .line 176
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p3

    if-lez p3, :cond_1

    .line 177
    iget-object p3, p0, Lcom/mtxny/ibms/HomeBottomFragment4$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {p3}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$000(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/widget/ListView;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/widget/ListView;->setVisibility(I)V

    .line 178
    iget-object p3, p0, Lcom/mtxny/ibms/HomeBottomFragment4$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-static {p3}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$100(Lcom/mtxny/ibms/HomeBottomFragment4;)Landroid/widget/ListView;

    move-result-object p3

    invoke-virtual {p3, p2}, Landroid/widget/ListView;->setVisibility(I)V

    .line 180
    :cond_1
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment4$2;->this$0:Lcom/mtxny/ibms/HomeBottomFragment4;

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lcom/mtxny/ibms/HomeBottomFragment4;->access$200(Lcom/mtxny/ibms/HomeBottomFragment4;Ljava/lang/String;)V

    return-void
.end method

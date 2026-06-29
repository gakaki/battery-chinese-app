.class Lcom/mtxny/ibms/HomeBottomFragment2$4;
.super Ljava/lang/Object;
.source "HomeBottomFragment2.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->onActivityCreated(Landroid/os/Bundle;)V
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

    .line 301
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    .line 304
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$400(Lcom/mtxny/ibms/HomeBottomFragment2;)Lcom/mtxny/ibms/bean/LeftMenuBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/LeftMenuBean;->getData()Lcom/mtxny/ibms/bean/LeftMenuBean$DataBean;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 305
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->btnExpand:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    const v1, 0x7f0f02b5

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const v0, 0x7f0f02be

    if-eqz p1, :cond_0

    .line 306
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->collapseAll()V

    .line 307
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->btnExpand:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v1, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 308
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->btnExpand:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v2, v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 309
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->tView:Lcom/mtxny/ibms/treeview/view/AndroidTreeView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/treeview/view/AndroidTreeView;->expandAll()V

    .line 310
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    iget-object p1, p1, Lcom/mtxny/ibms/HomeBottomFragment2;->btnExpand:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$4;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v0, v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

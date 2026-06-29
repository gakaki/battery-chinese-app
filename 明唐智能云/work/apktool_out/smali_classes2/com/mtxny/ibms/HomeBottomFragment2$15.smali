.class Lcom/mtxny/ibms/HomeBottomFragment2$15;
.super Lcom/lxj/easyadapter/CommonAdapter;
.source "HomeBottomFragment2.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottomFragment2;->initTitleAdapter()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/lxj/easyadapter/CommonAdapter<",
        "Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/HomeBottomFragment2;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottomFragment2;ILjava/util/List;)V
    .locals 0

    .line 699
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-direct {p0, p2, p3}, Lcom/lxj/easyadapter/CommonAdapter;-><init>(ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method protected bind(Lcom/lxj/easyadapter/ViewHolder;Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;I)V
    .locals 3

    .line 702
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->getTitle()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;->getCount()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const v0, 0x7f090355

    invoke-virtual {p1, v0, p2}, Lcom/lxj/easyadapter/ViewHolder;->setText(ILjava/lang/CharSequence;)Lcom/lxj/easyadapter/ViewHolder;

    .line 704
    invoke-virtual {p1, v0}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 705
    invoke-virtual {p2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/HomeBottomFragment2$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v1}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$800(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result v1

    const/4 v2, 0x0

    if-ne v1, p3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 706
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$800(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result v0

    if-ne v0, p3, :cond_1

    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600b2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    goto :goto_1

    .line 707
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottomFragment2$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottomFragment2;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600b3

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 706
    :goto_1
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const p2, 0x7f09036e

    .line 708
    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    .line 709
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment2$15;->this$0:Lcom/mtxny/ibms/HomeBottomFragment2;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment2;->access$800(Lcom/mtxny/ibms/HomeBottomFragment2;)I

    move-result p2

    if-ne p2, p3, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x4

    :goto_2
    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method protected bridge synthetic bind(Lcom/lxj/easyadapter/ViewHolder;Ljava/lang/Object;I)V
    .locals 0

    .line 699
    check-cast p2, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mtxny/ibms/HomeBottomFragment2$15;->bind(Lcom/lxj/easyadapter/ViewHolder;Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;I)V

    return-void
.end method

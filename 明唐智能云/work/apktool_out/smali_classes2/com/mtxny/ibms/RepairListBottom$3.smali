.class Lcom/mtxny/ibms/RepairListBottom$3;
.super Lcom/lxj/easyadapter/CommonAdapter;
.source "RepairListBottom.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/RepairListBottom;->initTitleView()V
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
.field final synthetic this$0:Lcom/mtxny/ibms/RepairListBottom;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/RepairListBottom;ILjava/util/List;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$3;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-direct {p0, p2, p3}, Lcom/lxj/easyadapter/CommonAdapter;-><init>(ILjava/util/List;)V

    return-void
.end method


# virtual methods
.method protected bind(Lcom/lxj/easyadapter/ViewHolder;Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;I)V
    .locals 3

    .line 116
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

    .line 118
    invoke-virtual {p1, v0}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 119
    invoke-virtual {p2}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/RepairListBottom$3;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-static {v1}, Lcom/mtxny/ibms/RepairListBottom;->access$000(Lcom/mtxny/ibms/RepairListBottom;)I

    move-result v1

    const/4 v2, 0x0

    if-ne v1, p3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 120
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom$3;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-static {v0}, Lcom/mtxny/ibms/RepairListBottom;->access$000(Lcom/mtxny/ibms/RepairListBottom;)I

    move-result v0

    if-ne v0, p3, :cond_1

    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom$3;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-virtual {v0}, Lcom/mtxny/ibms/RepairListBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600b2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    goto :goto_1

    .line 121
    :cond_1
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom$3;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-virtual {v0}, Lcom/mtxny/ibms/RepairListBottom;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0600b4

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    .line 120
    :goto_1
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const p2, 0x7f09036e

    .line 122
    invoke-virtual {p1, p2}, Lcom/lxj/easyadapter/ViewHolder;->getView(I)Landroid/view/View;

    move-result-object p1

    .line 123
    iget-object p2, p0, Lcom/mtxny/ibms/RepairListBottom$3;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-static {p2}, Lcom/mtxny/ibms/RepairListBottom;->access$000(Lcom/mtxny/ibms/RepairListBottom;)I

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

    .line 113
    check-cast p2, Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;

    invoke-virtual {p0, p1, p2, p3}, Lcom/mtxny/ibms/RepairListBottom$3;->bind(Lcom/lxj/easyadapter/ViewHolder;Lcom/mtxny/ibms/bean/SatusCountListBean$DataBean;I)V

    return-void
.end method

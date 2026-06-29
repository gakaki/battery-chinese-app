.class Lcom/mtxny/ibms/HomeBottomFragment3$3;
.super Ljava/lang/Object;
.source "HomeBottomFragment3.java"

# interfaces
.implements Landroid/text/TextWatcher;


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

    .line 121
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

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
    .locals 2

    .line 129
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onTextChanged: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "  "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p4, "test"

    invoke-static {p4, p2}, Lcom/mtxny/ibms/util/LogUtil;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const p4, 0x7f090161

    if-nez p2, :cond_0

    if-lez p3, :cond_0

    .line 131
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment3$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment3;->access$000(Lcom/mtxny/ibms/HomeBottomFragment3;)V

    .line 132
    iget-object p2, p0, Lcom/mtxny/ibms/HomeBottomFragment3$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-static {p2}, Lcom/mtxny/ibms/HomeBottomFragment3;->access$100(Lcom/mtxny/ibms/HomeBottomFragment3;)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 134
    :cond_0
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-lez p1, :cond_1

    .line 135
    iget-object p1, p0, Lcom/mtxny/ibms/HomeBottomFragment3$3;->this$0:Lcom/mtxny/ibms/HomeBottomFragment3;

    invoke-static {p1}, Lcom/mtxny/ibms/HomeBottomFragment3;->access$100(Lcom/mtxny/ibms/HomeBottomFragment3;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

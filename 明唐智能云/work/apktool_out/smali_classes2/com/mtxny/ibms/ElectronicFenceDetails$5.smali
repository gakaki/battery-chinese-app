.class Lcom/mtxny/ibms/ElectronicFenceDetails$5;
.super Ljava/lang/Object;
.source "ElectronicFenceDetails.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ElectronicFenceDetails;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ElectronicFenceDetails;)V
    .locals 0

    .line 163
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$5;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 167
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$5;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$400(Lcom/mtxny/ibms/ElectronicFenceDetails;)Z

    move-result p1

    const v0, 0x7f0f0075

    if-eqz p1, :cond_1

    .line 168
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$5;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$500(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 169
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$5;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 172
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$5;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$600(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$5;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {v1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$500(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$700(Lcom/mtxny/ibms/ElectronicFenceDetails;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 176
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$5;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$800(Lcom/mtxny/ibms/ElectronicFenceDetails;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 177
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$5;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$802(Lcom/mtxny/ibms/ElectronicFenceDetails;Z)Z

    .line 178
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$5;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    iget-object p1, p1, Lcom/mtxny/ibms/ElectronicFenceDetails;->tvEdit:Landroid/widget/TextView;

    const v0, 0x7f0f0288

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 181
    :cond_2
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$5;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$500(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/StringUtil;->isEmpty(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 182
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$5;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    return-void

    .line 186
    :cond_3
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$5;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$500(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$900(Lcom/mtxny/ibms/ElectronicFenceDetails;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.class Lcom/mtxny/ibms/Repair_details$3;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "Repair_details.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Repair_details;->getRepairsDetail()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Repair_details;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Repair_details;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/mtxny/ibms/Repair_details$3;->this$0:Lcom/mtxny/ibms/Repair_details;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 81
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Repair_details$3;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 2

    .line 89
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/RepairsDetailBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/RepairsDetailBean;

    if-nez p1, :cond_0

    .line 91
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 92
    iget-object p1, p0, Lcom/mtxny/ibms/Repair_details$3;->this$0:Lcom/mtxny/ibms/Repair_details;

    const v0, 0x7f0f0243

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 96
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsDetailBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 98
    iget-object v0, p0, Lcom/mtxny/ibms/Repair_details$3;->this$0:Lcom/mtxny/ibms/Repair_details;

    iget-object v0, v0, Lcom/mtxny/ibms/Repair_details;->tvDeviceNo:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsDetailBean;->getData()Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->getDevice_no()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 99
    iget-object v0, p0, Lcom/mtxny/ibms/Repair_details$3;->this$0:Lcom/mtxny/ibms/Repair_details;

    iget-object v0, v0, Lcom/mtxny/ibms/Repair_details;->tvIMEI:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsDetailBean;->getData()Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->getDevice_imei()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 100
    iget-object v0, p0, Lcom/mtxny/ibms/Repair_details$3;->this$0:Lcom/mtxny/ibms/Repair_details;

    iget-object v0, v0, Lcom/mtxny/ibms/Repair_details;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsDetailBean;->getData()Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->getStatus_title()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    iget-object v0, p0, Lcom/mtxny/ibms/Repair_details$3;->this$0:Lcom/mtxny/ibms/Repair_details;

    iget-object v0, v0, Lcom/mtxny/ibms/Repair_details;->tvType:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsDetailBean;->getData()Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->getDevice_type_title()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 102
    iget-object v0, p0, Lcom/mtxny/ibms/Repair_details$3;->this$0:Lcom/mtxny/ibms/Repair_details;

    iget-object v0, v0, Lcom/mtxny/ibms/Repair_details;->tvConent:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsDetailBean;->getData()Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/RepairsDetailBean$DataBean;->getReport_content()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    iget-object v0, p0, Lcom/mtxny/ibms/Repair_details$3;->this$0:Lcom/mtxny/ibms/Repair_details;

    invoke-static {v0, p1}, Lcom/mtxny/ibms/Repair_details;->access$000(Lcom/mtxny/ibms/Repair_details;Lcom/mtxny/ibms/bean/RepairsDetailBean;)V

    goto :goto_0

    .line 107
    :cond_1
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/RepairsDetailBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 110
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

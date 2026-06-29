.class Lcom/mtxny/ibms/ElectronicFenceDetails$10;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "ElectronicFenceDetails.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ElectronicFenceDetails;->addElement(Ljava/lang/String;Ljava/lang/String;)V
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

    .line 517
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$10;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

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

    .line 517
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceDetails$10;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 2

    .line 525
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/FenceDetailBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/FenceDetailBean;

    if-nez p1, :cond_0

    .line 527
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$10;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    const v0, 0x7f0f0243

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 530
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/FenceDetailBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 531
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$10;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    const v0, 0x7f0f028a

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V

    .line 532
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$10;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-virtual {p1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->finish()V

    goto :goto_0

    .line 534
    :cond_1
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/FenceDetailBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 537
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

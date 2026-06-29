.class Lcom/mtxny/ibms/ElectronicFenceDetails$9;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "ElectronicFenceDetails.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ElectronicFenceDetails;->getElefenceInfo(Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

.field final synthetic val$elementNum:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ElectronicFenceDetails;Ljava/lang/String;)V
    .locals 0

    .line 454
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    iput-object p2, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->val$elementNum:Ljava/lang/String;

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

    .line 454
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 7

    .line 464
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/FenceDetailBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/FenceDetailBean;

    if-nez p1, :cond_0

    .line 466
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    const v0, 0x7f0f0243

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 469
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/FenceDetailBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 470
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/FenceDetailBean;->getData()Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;->getCoordinate_set()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 471
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/FenceDetailBean;->getData()Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;->getCoordinate_set()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_3

    .line 473
    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0, v1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$1302(Lcom/mtxny/ibms/ElectronicFenceDetails;Ljava/util/List;)Ljava/util/List;

    .line 474
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/FenceDetailBean;->getData()Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean;->getCoordinate_set()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;

    .line 475
    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {v1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$1300(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/amap/api/maps/model/LatLng;

    .line 476
    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;->getLat()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mtxny/ibms/util/CommonUtils;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    .line 477
    invoke-virtual {v0}, Lcom/mtxny/ibms/bean/FenceDetailBean$DataBean$LatLng;->getLng()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-direct {v2, v3, v4, v5, v6}, Lcom/amap/api/maps/model/LatLng;-><init>(DD)V

    .line 475
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 480
    :cond_1
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    iget-object v0, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$1300(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/util/List;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$1400(Lcom/mtxny/ibms/ElectronicFenceDetails;Ljava/util/List;)V

    .line 483
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    const v2, 0x7f0f0071

    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->val$elementNum:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    const v2, 0x7f0f0067

    .line 484
    invoke-virtual {v1, v2}, Lcom/mtxny/ibms/ElectronicFenceDetails;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/ElectronicFenceDetails$9;->this$0:Lcom/mtxny/ibms/ElectronicFenceDetails;

    invoke-static {v1}, Lcom/mtxny/ibms/ElectronicFenceDetails;->access$1200(Lcom/mtxny/ibms/ElectronicFenceDetails;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/mtxny/ibms/ElectronicFenceDetails;->mWindowText:Ljava/lang/String;

    goto :goto_1

    .line 489
    :cond_2
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/FenceDetailBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 492
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_3
    :goto_1
    return-void
.end method

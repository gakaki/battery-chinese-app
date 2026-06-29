.class Lcom/mtxny/ibms/RepairListBottom$5;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "RepairListBottom.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/RepairListBottom;->getSatusCountlist()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/RepairListBottom;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/RepairListBottom;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$5;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 201
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 198
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/RepairListBottom$5;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 2

    .line 206
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 208
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/SatusCountListBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/SatusCountListBean;

    if-nez p1, :cond_0

    .line 210
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 211
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$5;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    const v0, 0x7f0f0243

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 215
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/SatusCountListBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 216
    iget-object v0, p0, Lcom/mtxny/ibms/RepairListBottom$5;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/SatusCountListBean;->getData()Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mtxny/ibms/RepairListBottom;->access$302(Lcom/mtxny/ibms/RepairListBottom;Ljava/util/List;)Ljava/util/List;

    .line 217
    iget-object p1, p0, Lcom/mtxny/ibms/RepairListBottom$5;->this$0:Lcom/mtxny/ibms/RepairListBottom;

    invoke-static {p1}, Lcom/mtxny/ibms/RepairListBottom;->access$400(Lcom/mtxny/ibms/RepairListBottom;)V

    goto :goto_0

    .line 219
    :cond_1
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/SatusCountListBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 222
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

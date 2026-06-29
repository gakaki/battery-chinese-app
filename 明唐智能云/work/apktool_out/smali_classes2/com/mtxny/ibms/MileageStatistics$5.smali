.class Lcom/mtxny/ibms/MileageStatistics$5;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "MileageStatistics.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/MileageStatistics;->postGetMileage()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/MileageStatistics;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/MileageStatistics;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/mtxny/ibms/MileageStatistics$5;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    invoke-direct {p0}, Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/lang/Exception;)V
    .locals 0

    .line 191
    iget-object p1, p0, Lcom/mtxny/ibms/MileageStatistics$5;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    const p2, 0x7f0f0243

    invoke-static {p1, p2}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void
.end method

.method public bridge synthetic onResponse(Ljava/lang/Object;)V
    .locals 0

    .line 187
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/MileageStatistics$5;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 2

    .line 197
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/MileageBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/MileageBean;

    if-nez p1, :cond_0

    .line 199
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 200
    iget-object p1, p0, Lcom/mtxny/ibms/MileageStatistics$5;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    const v0, 0x7f0f0243

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 203
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/MileageBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 204
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 205
    iget-object v0, p0, Lcom/mtxny/ibms/MileageStatistics$5;->this$0:Lcom/mtxny/ibms/MileageStatistics;

    invoke-virtual {v0, p1}, Lcom/mtxny/ibms/MileageStatistics;->initEntriesAndLabelData(Lcom/mtxny/ibms/bean/MileageBean;)V

    goto :goto_0

    .line 208
    :cond_1
    invoke-static {}, Lcom/mtxny/ibms/loading/LoadingDialog;->gone()V

    .line 209
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/MileageBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 212
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

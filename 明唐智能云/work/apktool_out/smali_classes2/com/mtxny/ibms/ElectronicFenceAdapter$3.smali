.class Lcom/mtxny/ibms/ElectronicFenceAdapter$3;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "ElectronicFenceAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/ElectronicFenceAdapter;->delectElefence(Ljava/lang/String;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

.field final synthetic val$position:I


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/ElectronicFenceAdapter;I)V
    .locals 0

    .line 167
    iput-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$3;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    iput p2, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$3;->val$position:I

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

    .line 167
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/ElectronicFenceAdapter$3;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 2

    .line 177
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/ElectronicFenceBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/ElectronicFenceBean;

    if-nez p1, :cond_0

    .line 179
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$3;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    invoke-static {p1}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->access$100(Lcom/mtxny/ibms/ElectronicFenceAdapter;)Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0f0243

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Landroid/content/Context;I)V

    return-void

    .line 182
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 184
    iget-object p1, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$3;->this$0:Lcom/mtxny/ibms/ElectronicFenceAdapter;

    iget v0, p0, Lcom/mtxny/ibms/ElectronicFenceAdapter$3;->val$position:I

    invoke-virtual {p1, v0}, Lcom/mtxny/ibms/ElectronicFenceAdapter;->removeData(I)V

    goto :goto_0

    .line 187
    :cond_1
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/mtxny/ibms/util/ToastUtil;->showMsg(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 190
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.class Lcom/mtxny/ibms/HomeBottom$4$1;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "HomeBottom.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/HomeBottom$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mtxny/ibms/HomeBottom$4;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/HomeBottom$4;)V
    .locals 0

    .line 533
    iput-object p1, p0, Lcom/mtxny/ibms/HomeBottom$4$1;->this$1:Lcom/mtxny/ibms/HomeBottom$4;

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

    .line 533
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/HomeBottom$4$1;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 2

    .line 543
    :try_start_0
    const-class v0, Lcom/mtxny/ibms/bean/VersionBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/VersionBean;

    if-nez p1, :cond_0

    return-void

    .line 547
    :cond_0
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/VersionBean;->getResult()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 548
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$4$1;->this$1:Lcom/mtxny/ibms/HomeBottom$4;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottom$4;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-virtual {v0}, Lcom/mtxny/ibms/HomeBottom;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/mtxny/ibms/util/CommonUtils;->getVersionName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/VersionBean;->getData()Lcom/mtxny/ibms/bean/VersionBean$DataBean;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mtxny/ibms/bean/VersionBean$DataBean;->getVersion()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_1

    .line 551
    iget-object v0, p0, Lcom/mtxny/ibms/HomeBottom$4$1;->this$1:Lcom/mtxny/ibms/HomeBottom$4;

    iget-object v0, v0, Lcom/mtxny/ibms/HomeBottom$4;->this$0:Lcom/mtxny/ibms/HomeBottom;

    invoke-static {v0, p1}, Lcom/mtxny/ibms/HomeBottom;->access$900(Lcom/mtxny/ibms/HomeBottom;Lcom/mtxny/ibms/bean/VersionBean;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 559
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    :goto_0
    return-void
.end method

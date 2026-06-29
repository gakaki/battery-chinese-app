.class Lcom/mtxny/ibms/Web$1;
.super Lcom/mtxny/ibms/okhttp/CallBackUtil$CallBackString;
.source "Web.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/Web;->loadDEviceList(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/Web;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/Web;)V
    .locals 0

    .line 281
    iput-object p1, p0, Lcom/mtxny/ibms/Web$1;->this$0:Lcom/mtxny/ibms/Web;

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

    .line 281
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/mtxny/ibms/Web$1;->onResponse(Ljava/lang/String;)V

    return-void
.end method

.method public onResponse(Ljava/lang/String;)V
    .locals 1

    .line 289
    const-class v0, Lcom/mtxny/ibms/bean/ApplistBean;

    invoke-static {p1, v0}, Lcom/mtxny/ibms/util/GsonUtil;->GsonToBean(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mtxny/ibms/bean/ApplistBean;

    .line 290
    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBean;->getData()Lcom/mtxny/ibms/bean/ApplistBean$ApplistData;

    move-result-object p1

    invoke-virtual {p1}, Lcom/mtxny/ibms/bean/ApplistBean$ApplistData;->getTotal()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_0

    goto :goto_0

    .line 293
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/Web$1;->this$0:Lcom/mtxny/ibms/Web;

    invoke-static {p1}, Lcom/mtxny/ibms/Web;->access$000(Lcom/mtxny/ibms/Web;)V

    .line 295
    :goto_0
    iget-object p1, p0, Lcom/mtxny/ibms/Web$1;->this$0:Lcom/mtxny/ibms/Web;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/mtxny/ibms/Web;->access$102(Lcom/mtxny/ibms/Web;Z)Z

    return-void
.end method

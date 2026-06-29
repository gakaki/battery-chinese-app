.class Lcom/mtxny/ibms/okhttp/RequestUtil$1;
.super Ljava/lang/Object;
.source "RequestUtil.java"

# interfaces
.implements Lokhttp3/Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/okhttp/RequestUtil;->execute()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/mtxny/ibms/okhttp/RequestUtil;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/okhttp/RequestUtil;)V
    .locals 0

    .line 259
    iput-object p1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$1;->this$0:Lcom/mtxny/ibms/okhttp/RequestUtil;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFailure(Lokhttp3/Call;Ljava/io/IOException;)V
    .locals 1

    .line 263
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$1;->this$0:Lcom/mtxny/ibms/okhttp/RequestUtil;

    invoke-static {v0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->access$000(Lcom/mtxny/ibms/okhttp/RequestUtil;)Lcom/mtxny/ibms/okhttp/CallBackUtil;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 264
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$1;->this$0:Lcom/mtxny/ibms/okhttp/RequestUtil;

    invoke-static {v0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->access$000(Lcom/mtxny/ibms/okhttp/RequestUtil;)Lcom/mtxny/ibms/okhttp/CallBackUtil;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mtxny/ibms/okhttp/CallBackUtil;->onError(Lokhttp3/Call;Ljava/lang/Exception;)V

    :cond_0
    return-void
.end method

.method public onResponse(Lokhttp3/Call;Lokhttp3/Response;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 270
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$1;->this$0:Lcom/mtxny/ibms/okhttp/RequestUtil;

    invoke-static {v0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->access$000(Lcom/mtxny/ibms/okhttp/RequestUtil;)Lcom/mtxny/ibms/okhttp/CallBackUtil;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 271
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$1;->this$0:Lcom/mtxny/ibms/okhttp/RequestUtil;

    invoke-static {v0}, Lcom/mtxny/ibms/okhttp/RequestUtil;->access$000(Lcom/mtxny/ibms/okhttp/RequestUtil;)Lcom/mtxny/ibms/okhttp/CallBackUtil;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/mtxny/ibms/okhttp/CallBackUtil;->onSuccess(Lokhttp3/Call;Lokhttp3/Response;)V

    :cond_0
    return-void
.end method

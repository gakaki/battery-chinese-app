.class Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1$1;
.super Ljava/lang/Object;
.source "RequestUtil.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;->write(Lokio/Buffer;J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;

.field final synthetic val$progress:F


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;F)V
    .locals 0

    .line 343
    iput-object p1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1$1;->this$1:Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;

    iput p2, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1$1;->val$progress:F

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 346
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1$1;->this$1:Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;

    iget-object v0, v0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;->this$0:Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;

    invoke-static {v0}, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->access$100(Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;)Lcom/mtxny/ibms/okhttp/CallBackUtil;

    move-result-object v0

    iget v1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1$1;->val$progress:F

    iget-object v2, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1$1;->this$1:Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;

    iget-wide v2, v2, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;->contentLength:J

    invoke-virtual {v0, v1, v2, v3}, Lcom/mtxny/ibms/okhttp/CallBackUtil;->onProgress(FJ)V

    return-void
.end method

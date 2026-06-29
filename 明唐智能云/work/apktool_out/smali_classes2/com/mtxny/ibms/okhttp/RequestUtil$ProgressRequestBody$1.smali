.class Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;
.super Lokio/ForwardingSink;
.source "RequestUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->sink(Lokio/BufferedSink;)Lokio/Sink;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field bytesWritten:J

.field contentLength:J

.field final synthetic this$0:Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;


# direct methods
.method constructor <init>(Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;Lokio/Sink;)V
    .locals 0

    .line 327
    iput-object p1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;->this$0:Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;

    invoke-direct {p0, p2}, Lokio/ForwardingSink;-><init>(Lokio/Sink;)V

    const-wide/16 p1, 0x0

    .line 329
    iput-wide p1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;->bytesWritten:J

    .line 331
    iput-wide p1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;->contentLength:J

    return-void
.end method


# virtual methods
.method public write(Lokio/Buffer;J)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 335
    invoke-super {p0, p1, p2, p3}, Lokio/ForwardingSink;->write(Lokio/Buffer;J)V

    .line 336
    iget-wide v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;->contentLength:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-nez p1, :cond_0

    .line 338
    iget-object p1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;->this$0:Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;

    invoke-virtual {p1}, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->contentLength()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;->contentLength:J

    .line 341
    :cond_0
    iget-wide v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;->bytesWritten:J

    add-long/2addr v0, p2

    iput-wide v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;->bytesWritten:J

    long-to-float p1, v0

    const/high16 p2, 0x3f800000    # 1.0f

    mul-float p1, p1, p2

    .line 342
    iget-wide p2, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;->contentLength:J

    long-to-float p2, p2

    div-float/2addr p1, p2

    .line 343
    sget-object p2, Lcom/mtxny/ibms/okhttp/CallBackUtil;->mMainHandler:Landroid/os/Handler;

    new-instance p3, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1$1;

    invoke-direct {p3, p0, p1}, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1$1;-><init>(Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;F)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

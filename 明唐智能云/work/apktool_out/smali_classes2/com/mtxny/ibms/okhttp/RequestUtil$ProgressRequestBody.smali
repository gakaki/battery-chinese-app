.class Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;
.super Lokhttp3/RequestBody;
.source "RequestUtil.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/okhttp/RequestUtil;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ProgressRequestBody"
.end annotation


# instance fields
.field private bufferedSink:Lokio/BufferedSink;

.field private callBack:Lcom/mtxny/ibms/okhttp/CallBackUtil;

.field private final requestBody:Lokhttp3/RequestBody;


# direct methods
.method constructor <init>(Lokhttp3/RequestBody;Lcom/mtxny/ibms/okhttp/CallBackUtil;)V
    .locals 0

    .line 289
    invoke-direct {p0}, Lokhttp3/RequestBody;-><init>()V

    .line 290
    iput-object p1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->requestBody:Lokhttp3/RequestBody;

    .line 291
    iput-object p2, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->callBack:Lcom/mtxny/ibms/okhttp/CallBackUtil;

    return-void
.end method

.method static synthetic access$100(Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;)Lcom/mtxny/ibms/okhttp/CallBackUtil;
    .locals 0

    .line 282
    iget-object p0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->callBack:Lcom/mtxny/ibms/okhttp/CallBackUtil;

    return-object p0
.end method

.method private sink(Lokio/BufferedSink;)Lokio/Sink;
    .locals 1

    .line 327
    new-instance v0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;

    invoke-direct {v0, p0, p1}, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody$1;-><init>(Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;Lokio/Sink;)V

    return-object v0
.end method


# virtual methods
.method public contentLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 307
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->requestBody:Lokhttp3/RequestBody;

    invoke-virtual {v0}, Lokhttp3/RequestBody;->contentLength()J

    move-result-wide v0

    return-wide v0
.end method

.method public contentType()Lokhttp3/MediaType;
    .locals 1

    .line 299
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->requestBody:Lokhttp3/RequestBody;

    invoke-virtual {v0}, Lokhttp3/RequestBody;->contentType()Lokhttp3/MediaType;

    move-result-object v0

    return-object v0
.end method

.method public writeTo(Lokio/BufferedSink;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 315
    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->bufferedSink:Lokio/BufferedSink;

    if-nez v0, :cond_0

    .line 316
    invoke-direct {p0, p1}, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->sink(Lokio/BufferedSink;)Lokio/Sink;

    move-result-object p1

    invoke-static {p1}, Lokio/Okio;->buffer(Lokio/Sink;)Lokio/BufferedSink;

    move-result-object p1

    iput-object p1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->bufferedSink:Lokio/BufferedSink;

    .line 318
    :cond_0
    iget-object p1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->requestBody:Lokhttp3/RequestBody;

    iget-object v0, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->bufferedSink:Lokio/BufferedSink;

    invoke-virtual {p1, v0}, Lokhttp3/RequestBody;->writeTo(Lokio/BufferedSink;)V

    .line 320
    iget-object p1, p0, Lcom/mtxny/ibms/okhttp/RequestUtil$ProgressRequestBody;->bufferedSink:Lokio/BufferedSink;

    invoke-interface {p1}, Lokio/BufferedSink;->flush()V

    return-void
.end method

.class final Ldc/squareup/okio/Pipe$PipeSink;
.super Ljava/lang/Object;

# interfaces
.implements Ldc/squareup/okio/Sink;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ldc/squareup/okio/Pipe;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x10
    name = "PipeSink"
.end annotation


# instance fields
.field final synthetic this$0:Ldc/squareup/okio/Pipe;

.field final timeout:Ldc/squareup/okio/PushableTimeout;


# direct methods
.method constructor <init>(Ldc/squareup/okio/Pipe;)V
    .locals 0

    iput-object p1, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance p1, Ldc/squareup/okio/PushableTimeout;

    invoke-direct {p1}, Ldc/squareup/okio/PushableTimeout;-><init>()V

    iput-object p1, p0, Ldc/squareup/okio/Pipe$PipeSink;->timeout:Ldc/squareup/okio/PushableTimeout;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 1
    iget-object v0, v0, Ldc/squareup/okio/Pipe;->buffer:Ldc/squareup/okio/Buffer;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 2
    iget-boolean v2, v1, Ldc/squareup/okio/Pipe;->sinkClosed:Z

    if-eqz v2, :cond_0

    monitor-exit v0

    return-void

    .line 4
    :cond_0
    invoke-static {v1}, Ldc/squareup/okio/Pipe;->access$000(Ldc/squareup/okio/Pipe;)Ldc/squareup/okio/Sink;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 5
    invoke-static {v1}, Ldc/squareup/okio/Pipe;->access$000(Ldc/squareup/okio/Pipe;)Ldc/squareup/okio/Sink;

    move-result-object v1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 7
    iget-boolean v2, v1, Ldc/squareup/okio/Pipe;->sourceClosed:Z

    if-eqz v2, :cond_3

    iget-object v1, v1, Ldc/squareup/okio/Pipe;->buffer:Ldc/squareup/okio/Buffer;

    invoke-virtual {v1}, Ldc/squareup/okio/Buffer;->size()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_2

    goto :goto_0

    :cond_2
    new-instance v1, Ljava/io/IOException;

    const-string v2, "source is closed"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3
    :goto_0
    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    const/4 v2, 0x1

    .line 8
    iput-boolean v2, v1, Ldc/squareup/okio/Pipe;->sinkClosed:Z

    .line 9
    iget-object v1, v1, Ldc/squareup/okio/Pipe;->buffer:Ldc/squareup/okio/Buffer;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    const/4 v1, 0x0

    .line 11
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_4

    iget-object v0, p0, Ldc/squareup/okio/Pipe$PipeSink;->timeout:Ldc/squareup/okio/PushableTimeout;

    .line 14
    invoke-interface {v1}, Ldc/squareup/okio/Sink;->timeout()Ldc/squareup/okio/Timeout;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldc/squareup/okio/PushableTimeout;->push(Ldc/squareup/okio/Timeout;)V

    .line 16
    :try_start_1
    invoke-interface {v1}, Ldc/squareup/okio/Sink;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, p0, Ldc/squareup/okio/Pipe$PipeSink;->timeout:Ldc/squareup/okio/PushableTimeout;

    .line 18
    invoke-virtual {v0}, Ldc/squareup/okio/PushableTimeout;->pop()V

    goto :goto_2

    :catchall_0
    move-exception v0

    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->timeout:Ldc/squareup/okio/PushableTimeout;

    invoke-virtual {v1}, Ldc/squareup/okio/PushableTimeout;->pop()V

    .line 19
    throw v0

    :cond_4
    :goto_2
    return-void

    :catchall_1
    move-exception v1

    .line 20
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public flush()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 1
    iget-object v0, v0, Ldc/squareup/okio/Pipe;->buffer:Ldc/squareup/okio/Buffer;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 2
    iget-boolean v2, v1, Ldc/squareup/okio/Pipe;->sinkClosed:Z

    if-nez v2, :cond_4

    .line 4
    invoke-static {v1}, Ldc/squareup/okio/Pipe;->access$000(Ldc/squareup/okio/Pipe;)Ldc/squareup/okio/Sink;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 5
    invoke-static {v1}, Ldc/squareup/okio/Pipe;->access$000(Ldc/squareup/okio/Pipe;)Ldc/squareup/okio/Sink;

    move-result-object v1

    goto :goto_1

    :cond_0
    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 6
    iget-boolean v2, v1, Ldc/squareup/okio/Pipe;->sourceClosed:Z

    if-eqz v2, :cond_2

    iget-object v1, v1, Ldc/squareup/okio/Pipe;->buffer:Ldc/squareup/okio/Buffer;

    invoke-virtual {v1}, Ldc/squareup/okio/Buffer;->size()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-gtz v5, :cond_1

    goto :goto_0

    .line 7
    :cond_1
    new-instance v1, Ljava/io/IOException;

    const-string v2, "source is closed"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2
    :goto_0
    const/4 v1, 0x0

    .line 9
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_3

    iget-object v0, p0, Ldc/squareup/okio/Pipe$PipeSink;->timeout:Ldc/squareup/okio/PushableTimeout;

    .line 12
    invoke-interface {v1}, Ldc/squareup/okio/Sink;->timeout()Ldc/squareup/okio/Timeout;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldc/squareup/okio/PushableTimeout;->push(Ldc/squareup/okio/Timeout;)V

    .line 14
    :try_start_1
    invoke-interface {v1}, Ldc/squareup/okio/Sink;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object v0, p0, Ldc/squareup/okio/Pipe$PipeSink;->timeout:Ldc/squareup/okio/PushableTimeout;

    .line 16
    invoke-virtual {v0}, Ldc/squareup/okio/PushableTimeout;->pop()V

    goto :goto_2

    :catchall_0
    move-exception v0

    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->timeout:Ldc/squareup/okio/PushableTimeout;

    invoke-virtual {v1}, Ldc/squareup/okio/PushableTimeout;->pop()V

    .line 17
    throw v0

    :cond_3
    :goto_2
    return-void

    .line 18
    :cond_4
    :try_start_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "closed"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :catchall_1
    move-exception v1

    .line 25
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public timeout()Ldc/squareup/okio/Timeout;
    .locals 1

    iget-object v0, p0, Ldc/squareup/okio/Pipe$PipeSink;->timeout:Ldc/squareup/okio/PushableTimeout;

    return-object v0
.end method

.method public write(Ldc/squareup/okio/Buffer;J)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 1
    iget-object v0, v0, Ldc/squareup/okio/Pipe;->buffer:Ldc/squareup/okio/Buffer;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 2
    iget-boolean v1, v1, Ldc/squareup/okio/Pipe;->sinkClosed:Z

    if-nez v1, :cond_5

    :goto_0
    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-lez v3, :cond_3

    iget-object v3, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 5
    invoke-static {v3}, Ldc/squareup/okio/Pipe;->access$000(Ldc/squareup/okio/Pipe;)Ldc/squareup/okio/Sink;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 6
    invoke-static {v1}, Ldc/squareup/okio/Pipe;->access$000(Ldc/squareup/okio/Pipe;)Ldc/squareup/okio/Sink;

    move-result-object v1

    goto :goto_1

    :cond_0
    iget-object v3, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 10
    iget-boolean v4, v3, Ldc/squareup/okio/Pipe;->sourceClosed:Z

    if-nez v4, :cond_2

    .line 12
    iget-wide v4, v3, Ldc/squareup/okio/Pipe;->maxBufferSize:J

    iget-object v3, v3, Ldc/squareup/okio/Pipe;->buffer:Ldc/squareup/okio/Buffer;

    invoke-virtual {v3}, Ldc/squareup/okio/Buffer;->size()J

    move-result-wide v6

    sub-long/2addr v4, v6

    cmp-long v3, v4, v1

    if-nez v3, :cond_1

    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->timeout:Ldc/squareup/okio/PushableTimeout;

    iget-object v2, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 14
    iget-object v2, v2, Ldc/squareup/okio/Pipe;->buffer:Ldc/squareup/okio/Buffer;

    invoke-virtual {v1, v2}, Ldc/squareup/okio/Timeout;->waitUntilNotified(Ljava/lang/Object;)V

    goto :goto_0

    .line 18
    :cond_1
    invoke-static {v4, v5, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    iget-object v3, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 19
    iget-object v3, v3, Ldc/squareup/okio/Pipe;->buffer:Ldc/squareup/okio/Buffer;

    invoke-virtual {v3, p1, v1, v2}, Ldc/squareup/okio/Buffer;->write(Ldc/squareup/okio/Buffer;J)V

    sub-long/2addr p2, v1

    iget-object v1, p0, Ldc/squareup/okio/Pipe$PipeSink;->this$0:Ldc/squareup/okio/Pipe;

    .line 21
    iget-object v1, v1, Ldc/squareup/okio/Pipe;->buffer:Ldc/squareup/okio/Buffer;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    goto :goto_0

    .line 22
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "source is closed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    const/4 v1, 0x0

    .line 35
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_4

    iget-object v0, p0, Ldc/squareup/okio/Pipe$PipeSink;->timeout:Ldc/squareup/okio/PushableTimeout;

    .line 38
    invoke-interface {v1}, Ldc/squareup/okio/Sink;->timeout()Ldc/squareup/okio/Timeout;

    move-result-object v2

    invoke-virtual {v0, v2}, Ldc/squareup/okio/PushableTimeout;->push(Ldc/squareup/okio/Timeout;)V

    .line 40
    :try_start_1
    invoke-interface {v1, p1, p2, p3}, Ldc/squareup/okio/Sink;->write(Ldc/squareup/okio/Buffer;J)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    iget-object p1, p0, Ldc/squareup/okio/Pipe$PipeSink;->timeout:Ldc/squareup/okio/PushableTimeout;

    .line 42
    invoke-virtual {p1}, Ldc/squareup/okio/PushableTimeout;->pop()V

    goto :goto_2

    :catchall_0
    move-exception p1

    iget-object p2, p0, Ldc/squareup/okio/Pipe$PipeSink;->timeout:Ldc/squareup/okio/PushableTimeout;

    invoke-virtual {p2}, Ldc/squareup/okio/PushableTimeout;->pop()V

    .line 43
    throw p1

    :cond_4
    :goto_2
    return-void

    .line 44
    :cond_5
    :try_start_2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "closed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_1
    move-exception p1

    .line 65
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_4

    :goto_3
    throw p1

    :goto_4
    goto :goto_3
.end method

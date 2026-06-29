.class Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread$1;
.super Ljava/lang/Object;
.source "HeapDumpReplyTask.java"

# interfaces
.implements Lcom/taobao/tao/log/upload/FileUploadListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread;


# direct methods
.method constructor <init>(Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread$1;->this$1:Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread$1;->this$1:Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread;

    invoke-static {v0}, Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread;->access$000(Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread;)Lcom/taobao/tao/log/godeye/api/file/FileUploadListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/taobao/tao/log/godeye/api/file/FileUploadListener;->onError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSucessed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread$1;->this$1:Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread;

    invoke-static {v0}, Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread;->access$000(Lcom/taobao/tao/log/task/HeapDumpReplyTask$HeapDumpThread;)Lcom/taobao/tao/log/godeye/api/file/FileUploadListener;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/taobao/tao/log/godeye/api/file/FileUploadListener;->onSucess(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

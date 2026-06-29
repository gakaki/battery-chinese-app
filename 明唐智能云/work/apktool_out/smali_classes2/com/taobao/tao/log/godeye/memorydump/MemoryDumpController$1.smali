.class Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$1;
.super Landroid/os/AsyncTask;
.source "MemoryDumpController.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->tryDumpHprof()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;


# direct methods
.method constructor <init>(Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;)V
    .locals 0

    .line 187
    iput-object p1, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$1;->this$0:Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 187
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$1;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 2

    .line 191
    :try_start_0
    iget-object p1, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$1;->this$0:Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;

    invoke-virtual {p1}, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->dumpHprof()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string v0, "god_eye_memorydump"

    const-string v1, "tryDumpHprof error"

    .line 194
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

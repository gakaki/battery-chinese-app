.class public Lcom/taobao/tao/log/godeye/methodtrace/file/TraceFileUploadListener;
.super Ljava/lang/Object;
.source "TraceFileUploadListener.java"

# interfaces
.implements Lcom/taobao/tao/log/godeye/api/file/FileUploadListener;


# instance fields
.field private final mMethodTraceController:Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceController;

.field private final mTraceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;


# direct methods
.method public constructor <init>(Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceController;Lcom/taobao/tao/log/godeye/api/command/TraceTask;)V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p2, p0, Lcom/taobao/tao/log/godeye/methodtrace/file/TraceFileUploadListener;->mTraceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    .line 24
    iput-object p1, p0, Lcom/taobao/tao/log/godeye/methodtrace/file/TraceFileUploadListener;->mMethodTraceController:Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceController;

    return-void
.end method


# virtual methods
.method public onError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 29
    iget-object p1, p0, Lcom/taobao/tao/log/godeye/methodtrace/file/TraceFileUploadListener;->mTraceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    if-nez p1, :cond_0

    return-void

    .line 32
    :cond_0
    sget-object p2, Lcom/taobao/tao/log/godeye/api/command/TraceProgress;->EXCEPTION_ON_UPLOAD:Lcom/taobao/tao/log/godeye/api/command/TraceProgress;

    invoke-virtual {p2}, Lcom/taobao/tao/log/godeye/api/command/TraceProgress;->name()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lcom/taobao/tao/log/godeye/api/command/TraceTask;->progress:Ljava/lang/String;

    .line 33
    iget-object p1, p0, Lcom/taobao/tao/log/godeye/methodtrace/file/TraceFileUploadListener;->mMethodTraceController:Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceController;

    iget-object p2, p0, Lcom/taobao/tao/log/godeye/methodtrace/file/TraceFileUploadListener;->mTraceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    invoke-virtual {p1, p2}, Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceController;->saveTaskRunningStatus(Lcom/taobao/tao/log/godeye/api/command/TraceTask;)V

    .line 34
    sget-object p1, Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceInitializer;->sGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    iget-object p2, p0, Lcom/taobao/tao/log/godeye/methodtrace/file/TraceFileUploadListener;->mMethodTraceController:Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceController;

    new-instance v0, Lcom/taobao/tao/log/godeye/api/command/ResponseData;

    const/4 v1, 0x6

    const/4 v2, 0x0

    invoke-direct {v0, v1, p3, v2}, Lcom/taobao/tao/log/godeye/api/command/ResponseData;-><init>(ILjava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-interface {p1, p2, v0}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->response(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;Lcom/taobao/tao/log/godeye/api/command/ResponseData;)V

    return-void
.end method

.method public onSucess(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 39
    iget-object v0, p0, Lcom/taobao/tao/log/godeye/methodtrace/file/TraceFileUploadListener;->mTraceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    if-nez v0, :cond_0

    return-void

    .line 42
    :cond_0
    iget-object v1, p0, Lcom/taobao/tao/log/godeye/methodtrace/file/TraceFileUploadListener;->mMethodTraceController:Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceController;

    invoke-virtual {v1, v0}, Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceController;->saveTaskRunningStatus(Lcom/taobao/tao/log/godeye/api/command/TraceTask;)V

    .line 43
    new-instance v0, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v0}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    const-string v1, "fileName"

    .line 44
    invoke-virtual {v0, v1, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "tfsPath"

    .line 45
    invoke-virtual {v0, v1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    sget-object p2, Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceInitializer;->sGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    iget-object v1, p0, Lcom/taobao/tao/log/godeye/methodtrace/file/TraceFileUploadListener;->mMethodTraceController:Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceController;

    new-instance v2, Lcom/taobao/tao/log/godeye/api/command/ResponseData;

    const/4 v3, 0x5

    const-string v4, "file-upload-success"

    invoke-direct {v2, v3, v4, v0}, Lcom/taobao/tao/log/godeye/api/command/ResponseData;-><init>(ILjava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-interface {p2, v1, v2}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->response(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;Lcom/taobao/tao/log/godeye/api/command/ResponseData;)V

    .line 50
    sget-object p2, Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceInitializer;->sGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    invoke-interface {p2}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->defaultCommandManager()Lcom/taobao/tao/log/godeye/api/command/ICommandManager;

    move-result-object p2

    iget-object v0, p0, Lcom/taobao/tao/log/godeye/methodtrace/file/TraceFileUploadListener;->mMethodTraceController:Lcom/taobao/tao/log/godeye/methodtrace/MethodTraceController;

    invoke-interface {p2, v0}, Lcom/taobao/tao/log/godeye/api/command/ICommandManager;->removeLocalCommand(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;)V

    .line 53
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 54
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 55
    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    :cond_1
    return-void
.end method

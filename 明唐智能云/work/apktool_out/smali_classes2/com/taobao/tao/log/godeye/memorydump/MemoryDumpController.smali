.class public Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;
.super Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;
.source "MemoryDumpController.java"

# interfaces
.implements Lcom/taobao/tao/log/godeye/api/command/InstructionHandler;
.implements Lcom/taobao/tao/log/godeye/memorydump/dump/MemoryDump$MemoryDumpCallBack;
.implements Lcom/taobao/tao/log/godeye/api/file/FileUploadListener;


# static fields
.field private static final KEY_ALLOC_MEMORY_LEVEL:Ljava/lang/String; = "allocMemoryLevel"

.field private static final KEY_SP_HAS_DUMP_Flag:Ljava/lang/String; = "MemoryDumpflag"

.field private static final KEY_THRESHOLD:Ljava/lang/String; = "threshold"

.field public static final SPGROUPNAME:Ljava/lang/String; = "memory_dump_sdk"

.field private static final defaultSequence:Ljava/lang/String; = "gated_dump"

.field private static final opCode:Ljava/lang/String; = "RDWP_HEAP_DUMP"


# instance fields
.field private allocMemory:J

.field private context:Landroid/content/Context;

.field private hasRegister:Z

.field private mLocalCommandSyncUtil:Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;

.field private maxMemory:J

.field private traceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-string v0, "RDWP_HEAP_DUMP"

    .line 48
    invoke-direct {p0, v0}, Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;-><init>(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->hasRegister:Z

    .line 49
    new-instance v0, Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;

    const-string v1, "memory_dump_sdk"

    invoke-direct {v0, p1, v1}, Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->mLocalCommandSyncUtil:Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;

    .line 50
    iput-object p1, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->context:Landroid/content/Context;

    return-void
.end method

.method static synthetic access$000(Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->tryDumpHprof()V

    return-void
.end method

.method private isOverThreshold()Z
    .locals 6

    .line 55
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->maxMemory()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->maxMemory:J

    .line 56
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v0

    .line 57
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 58
    iput-wide v2, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->allocMemory:J

    .line 60
    iget-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->traceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    if-nez v0, :cond_0

    .line 61
    iget-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->mLocalCommandSyncUtil:Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;

    invoke-virtual {v0, p0}, Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;->getRawCommandString(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;)Ljava/lang/String;

    move-result-object v0

    .line 63
    :try_start_0
    const-class v1, Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    invoke-static {v0, v1}, Lcom/alibaba/fastjson/JSON;->parseObject(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    iput-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->traceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "god_eye_memorydump"

    const-string v2, "parseObject error"

    .line 66
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 69
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->traceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    .line 73
    :cond_1
    iget-wide v2, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->allocMemory:J

    iget-object v0, v0, Lcom/taobao/tao/log/godeye/api/command/TraceTask;->allocMemoryLevel:Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-gtz v0, :cond_3

    iget-wide v2, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->allocMemory:J

    iget-wide v4, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->maxMemory:J

    div-long/2addr v2, v4

    long-to-double v2, v2

    iget-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->traceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    iget-object v0, v0, Lcom/taobao/tao/log/godeye/api/command/TraceTask;->threshold:Ljava/lang/Double;

    invoke-virtual {v0}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v4

    cmpl-double v0, v2, v4

    if-lez v0, :cond_2

    goto :goto_1

    :cond_2
    return v1

    :cond_3
    :goto_1
    const/4 v0, 0x1

    return v0
.end method

.method private tryDumpHprof()V
    .locals 4

    .line 173
    :try_start_0
    iget-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->context:Landroid/content/Context;

    invoke-static {v0}, Lcom/taobao/tao/log/godeye/memorydump/DumpCheckUtil;->isWifi(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 176
    :cond_0
    iget-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->context:Landroid/content/Context;

    const-string v1, "memory_dump_sdk"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "MemoryDumpflag"

    const/4 v3, 0x0

    .line 177
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    .line 178
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 181
    :cond_1
    invoke-direct {p0}, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->isOverThreshold()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    .line 184
    :cond_2
    invoke-static {}, Lcom/taobao/tao/log/godeye/memorydump/DumpCheckUtil;->isLimitDump()Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    .line 187
    :cond_3
    new-instance v0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$1;

    invoke-direct {v0, p0}, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$1;-><init>(Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;)V

    new-array v1, v2, [Ljava/lang/Void;

    .line 198
    invoke-virtual {v0, v1}, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$1;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "god_eye_memorydump"

    const-string v2, "doCallback error"

    .line 201
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method


# virtual methods
.method public dumpError()V
    .locals 5

    .line 118
    sget-object v0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    new-instance v1, Lcom/taobao/tao/log/godeye/api/command/ResponseData;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hprof-file-dumpError"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->allocMemory:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-direct {v1, v3, v2, v4}, Lcom/taobao/tao/log/godeye/api/command/ResponseData;-><init>(ILjava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-interface {v0, p0, v1}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->response(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;Lcom/taobao/tao/log/godeye/api/command/ResponseData;)V

    return-void
.end method

.method public dumpHprof()V
    .locals 7

    .line 81
    iget-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->context:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    .line 84
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 85
    iget-object v1, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->context:Landroid/content/Context;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    .line 86
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "_android_heap.hprof"

    .line 88
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 89
    sget-object v1, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    new-instance v3, Lcom/taobao/tao/log/godeye/api/command/ResponseData;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "start-dump-hproffile"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->allocMemory:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v3, v5, v4, v2}, Lcom/taobao/tao/log/godeye/api/command/ResponseData;-><init>(ILjava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-interface {v1, p0, v3}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->response(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;Lcom/taobao/tao/log/godeye/api/command/ResponseData;)V

    .line 93
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/taobao/tao/log/godeye/memorydump/dump/MemoryDump;->dumpHprof(Ljava/lang/String;Lcom/taobao/tao/log/godeye/memorydump/dump/MemoryDump$MemoryDumpCallBack;)V

    .line 94
    sget-object v0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    new-instance v1, Lcom/taobao/tao/log/godeye/api/command/ResponseData;

    const-string v3, "end-dump-hproffile"

    invoke-direct {v1, v5, v3, v2}, Lcom/taobao/tao/log/godeye/api/command/ResponseData;-><init>(ILjava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-interface {v0, p0, v1}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->response(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;Lcom/taobao/tao/log/godeye/api/command/ResponseData;)V

    .line 97
    iget-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->mLocalCommandSyncUtil:Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;

    invoke-virtual {v0, p0}, Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;->removeLocalCommand(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;)V

    return-void
.end method

.method public dumpSuccess(Ljava/lang/String;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    .line 106
    :cond_0
    iget-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->context:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "memory_dump_sdk"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 107
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "MemoryDumpflag"

    const-string v3, "1"

    .line 108
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 109
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 110
    sget-object v0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    new-instance v2, Lcom/taobao/tao/log/godeye/api/command/ResponseData;

    const/4 v3, 0x0

    const-string v4, "start-upload-file"

    invoke-direct {v2, v1, v4, v3}, Lcom/taobao/tao/log/godeye/api/command/ResponseData;-><init>(ILjava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-interface {v0, p0, v2}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->response(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;Lcom/taobao/tao/log/godeye/api/command/ResponseData;)V

    .line 113
    sget-object v0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    invoke-interface {v0, p0, p1, p0}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->upload(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;Ljava/lang/String;Lcom/taobao/tao/log/godeye/api/file/FileUploadListener;)V

    return-void
.end method

.method public getInstructionHandler()Lcom/taobao/tao/log/godeye/api/command/InstructionHandler;
    .locals 0

    return-object p0
.end method

.method public getRequestId()Ljava/lang/String;
    .locals 1

    .line 158
    iget-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->traceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    if-eqz v0, :cond_0

    .line 159
    iget-object v0, v0, Lcom/taobao/tao/log/godeye/api/command/TraceTask;->requestId:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getUploadId()Ljava/lang/String;
    .locals 1

    .line 151
    iget-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->traceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    if-eqz v0, :cond_0

    .line 152
    iget-object v0, v0, Lcom/taobao/tao/log/godeye/api/command/TraceTask;->uploadId:Ljava/lang/String;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public handleInstruction(Lcom/taobao/tao/log/godeye/api/command/TraceTask;Z)V
    .locals 5

    .line 241
    :try_start_0
    iget-object p2, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->traceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    if-eqz p2, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 248
    :cond_1
    iput-object p1, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->traceTask:Lcom/taobao/tao/log/godeye/api/command/TraceTask;

    .line 250
    iget-object p2, p1, Lcom/taobao/tao/log/godeye/api/command/TraceTask;->start:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPoint;

    if-nez p2, :cond_2

    return-void

    .line 253
    :cond_2
    iget-object p2, p1, Lcom/taobao/tao/log/godeye/api/command/TraceTask;->start:Lcom/taobao/android/tlog/protocol/model/joint/point/JointPoint;

    iget-object p2, p2, Lcom/taobao/android/tlog/protocol/model/joint/point/JointPoint;->type:Ljava/lang/String;

    if-nez p2, :cond_3

    return-void

    .line 258
    :cond_3
    iget-object v0, p1, Lcom/taobao/tao/log/godeye/api/command/TraceTask;->allowForeground:Ljava/lang/Boolean;

    const-string v0, "background"

    .line 263
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_4

    return-void

    .line 268
    :cond_4
    iget-object p2, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->context:Landroid/content/Context;

    const-string v0, "memory_dump_sdk"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    .line 269
    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "MemoryDumpflag"

    const-string v2, "0"

    .line 270
    invoke-interface {p2, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 271
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 272
    sget-object p2, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    new-instance v0, Lcom/taobao/tao/log/godeye/api/command/ResponseData;

    const/4 v2, 0x2

    const-string v3, "receive-new-dump-command"

    const/4 v4, 0x0

    invoke-direct {v0, v2, v3, v4}, Lcom/taobao/tao/log/godeye/api/command/ResponseData;-><init>(ILjava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-interface {p2, p0, v0}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->response(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;Lcom/taobao/tao/log/godeye/api/command/ResponseData;)V

    .line 276
    iget-object p2, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->mLocalCommandSyncUtil:Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;

    const/4 v0, 0x1

    new-array v0, v0, [Lcom/alibaba/fastjson/serializer/SerializerFeature;

    sget-object v2, Lcom/alibaba/fastjson/serializer/SerializerFeature;->WriteClassName:Lcom/alibaba/fastjson/serializer/SerializerFeature;

    aput-object v2, v0, v1

    invoke-static {p1, v0}, Lcom/alibaba/fastjson/JSONObject;->toJSONString(Ljava/lang/Object;[Lcom/alibaba/fastjson/serializer/SerializerFeature;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p0, p1}, Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;->saveRawCommandString(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;Ljava/lang/String;)V

    .line 279
    invoke-virtual {p0}, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->installJointPoints()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string p2, "god_eye_memorydump"

    const-string v0, "handleInstruction error"

    .line 281
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method

.method public installJointPoints()V
    .locals 6

    .line 206
    new-instance v3, Lcom/taobao/android/tlog/protocol/model/joint/point/BackgroundJointPoint;

    invoke-direct {v3}, Lcom/taobao/android/tlog/protocol/model/joint/point/BackgroundJointPoint;-><init>()V

    .line 207
    iget-boolean v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->hasRegister:Z

    if-eqz v0, :cond_0

    return-void

    .line 210
    :cond_0
    sget-object v0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    invoke-interface {v0}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->defaultGodeyeJointPointCenter()Lcom/taobao/tao/log/godeye/api/control/IGodeyeJointPointCenter;

    move-result-object v0

    new-instance v2, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$2;

    invoke-direct {v2, p0}, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$2;-><init>(Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;)V

    new-instance v4, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$3;

    invoke-direct {v4, p0}, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController$3;-><init>(Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;)V

    const/4 v5, 0x0

    move-object v1, v3

    invoke-interface/range {v0 .. v5}, Lcom/taobao/tao/log/godeye/api/control/IGodeyeJointPointCenter;->installJointPoints(Lcom/taobao/android/tlog/protocol/model/joint/point/JointPoint;Lcom/taobao/tao/log/godeye/api/control/IGodeyeJointPointCenter$GodeyeJointPointCallback;Lcom/taobao/android/tlog/protocol/model/joint/point/JointPoint;Lcom/taobao/tao/log/godeye/api/control/IGodeyeJointPointCenter$GodeyeJointPointCallback;Z)V

    const/4 v0, 0x1

    .line 233
    iput-boolean v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->hasRegister:Z

    return-void
.end method

.method public onError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 125
    invoke-static {p1}, Lcom/taobao/tao/log/godeye/memorydump/dump/MemoryFileZip;->deleteFile(Ljava/lang/String;)V

    .line 127
    sget-object p1, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    new-instance p2, Lcom/taobao/tao/log/godeye/api/command/ResponseData;

    const/4 v0, 0x7

    const/4 v1, 0x0

    invoke-direct {p2, v0, p3, v1}, Lcom/taobao/tao/log/godeye/api/command/ResponseData;-><init>(ILjava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-interface {p1, p0, p2}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->response(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;Lcom/taobao/tao/log/godeye/api/command/ResponseData;)V

    const-string p1, "god_eye_memorydump"

    const-string p2, "FileUploadListener error"

    .line 129
    invoke-static {p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onSucess(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const-string v0, "|"

    .line 135
    invoke-static {p1}, Lcom/taobao/tao/log/godeye/memorydump/dump/MemoryFileZip;->deleteFile(Ljava/lang/String;)V

    .line 136
    new-instance v1, Lcom/alibaba/fastjson/JSONObject;

    invoke-direct {v1}, Lcom/alibaba/fastjson/JSONObject;-><init>()V

    const-string v2, "fileName"

    .line 137
    invoke-virtual {v1, v2, p1}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "tfsPath"

    .line 138
    invoke-virtual {v1, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    :try_start_0
    const-string p1, "data"

    .line 140
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-wide v2, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->maxMemory:J

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->allocMemory:J

    invoke-virtual {p2, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    invoke-interface {v0}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->defaultGodeyeJointPointCenter()Lcom/taobao/tao/log/godeye/api/control/IGodeyeJointPointCenter;

    move-result-object v0

    invoke-interface {v0}, Lcom/taobao/tao/log/godeye/api/control/IGodeyeJointPointCenter;->getLastVisitedPage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Lcom/alibaba/fastjson/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    const-string p2, "god_eye_memorydump"

    const-string v0, "FileUploadListener error"

    .line 143
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 146
    :goto_0
    sget-object p1, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    new-instance p2, Lcom/taobao/tao/log/godeye/api/command/ResponseData;

    const/4 v0, 0x5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hprof-file-upload-success-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->allocMemory:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p2, v0, v2, v1}, Lcom/taobao/tao/log/godeye/api/command/ResponseData;-><init>(ILjava/lang/String;Lcom/alibaba/fastjson/JSONObject;)V

    invoke-interface {p1, p0, p2}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->response(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;Lcom/taobao/tao/log/godeye/api/command/ResponseData;)V

    return-void
.end method

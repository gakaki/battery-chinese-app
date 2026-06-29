.class public Lcom/taobao/android/tlog/uploader/TLogUploader;
.super Ljava/lang/Object;
.source "TLogUploader.java"

# interfaces
.implements Lcom/taobao/tao/log/upload/LogUploader;


# static fields
.field private static TAG:Ljava/lang/String; = "TLogUploader"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 35
    sget-object v0, Lcom/taobao/android/tlog/uploader/TLogUploader;->TAG:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public cancel()V
    .locals 0

    return-void
.end method

.method public getUploadInfo()Lcom/taobao/tao/log/upload/UploaderInfo;
    .locals 2

    .line 165
    new-instance v0, Lcom/taobao/tao/log/upload/UploaderInfo;

    invoke-direct {v0}, Lcom/taobao/tao/log/upload/UploaderInfo;-><init>()V

    const-string v1, "oss"

    .line 166
    iput-object v1, v0, Lcom/taobao/tao/log/upload/UploaderInfo;->type:Ljava/lang/String;

    return-object v0
.end method

.method public setMetaInfo(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public startUpload(Lcom/taobao/tao/log/upload/UploaderParam;Ljava/lang/String;Lcom/taobao/tao/log/upload/FileUploadListener;)V
    .locals 15

    move-object/from16 v0, p1

    const-string v1, "UPLOAD LOG BY OSS"

    .line 47
    iget-object v2, v0, Lcom/taobao/tao/log/upload/UploaderParam;->context:Landroid/content/Context;

    .line 48
    iget-object v3, v0, Lcom/taobao/tao/log/upload/UploaderParam;->params:Ljava/util/Map;

    const-string v4, "ossAccessKey"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 49
    iget-object v4, v0, Lcom/taobao/tao/log/upload/UploaderParam;->params:Ljava/util/Map;

    const-string v5, "ossSecretKey"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 50
    iget-object v5, v0, Lcom/taobao/tao/log/upload/UploaderParam;->params:Ljava/util/Map;

    const-string v6, "ossSecurityToken"

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 51
    iget-object v6, v0, Lcom/taobao/tao/log/upload/UploaderParam;->params:Ljava/util/Map;

    const-string v7, "ossEndpoint"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 55
    :try_start_0
    new-instance v7, Lcom/alibaba/sdk/android/oss/ClientConfiguration;

    invoke-direct {v7}, Lcom/alibaba/sdk/android/oss/ClientConfiguration;-><init>()V

    const/16 v8, 0x3a98

    .line 56
    invoke-virtual {v7, v8}, Lcom/alibaba/sdk/android/oss/ClientConfiguration;->setConnectionTimeout(I)V

    .line 57
    invoke-virtual {v7, v8}, Lcom/alibaba/sdk/android/oss/ClientConfiguration;->setSocketTimeout(I)V

    const/4 v8, 0x5

    .line 58
    invoke-virtual {v7, v8}, Lcom/alibaba/sdk/android/oss/ClientConfiguration;->setMaxConcurrentRequest(I)V

    const/4 v8, 0x2

    .line 59
    invoke-virtual {v7, v8}, Lcom/alibaba/sdk/android/oss/ClientConfiguration;->setMaxErrorRetry(I)V

    .line 60
    invoke-static {}, Lcom/alibaba/sdk/android/oss/common/OSSLog;->enableLog()V

    .line 61
    new-instance v8, Lcom/alibaba/sdk/android/oss/common/auth/OSSStsTokenCredentialProvider;

    invoke-direct {v8, v3, v4, v5}, Lcom/alibaba/sdk/android/oss/common/auth/OSSStsTokenCredentialProvider;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    new-instance v12, Lcom/alibaba/sdk/android/oss/OSSClient;

    invoke-direct {v12, v2, v6, v8, v7}, Lcom/alibaba/sdk/android/oss/OSSClient;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/alibaba/sdk/android/oss/common/auth/OSSCredentialProvider;Lcom/alibaba/sdk/android/oss/ClientConfiguration;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 70
    iget-object v2, v0, Lcom/taobao/tao/log/upload/UploaderParam;->params:Ljava/util/Map;

    const-string v6, "ossObjectKey"

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Ljava/lang/String;

    .line 71
    iget-object v2, v0, Lcom/taobao/tao/log/upload/UploaderParam;->params:Ljava/util/Map;

    const-string v6, "ossBucketName"

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Ljava/lang/String;

    if-eqz v14, :cond_3

    if-eqz v13, :cond_3

    if-eqz v5, :cond_3

    if-eqz v4, :cond_3

    if-nez v3, :cond_0

    goto :goto_2

    .line 82
    :cond_0
    iget-object v0, v0, Lcom/taobao/tao/log/upload/UploaderParam;->logFilePathTmp:Ljava/lang/String;

    .line 83
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 84
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    .line 85
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 87
    :cond_1
    new-instance v0, Ljava/io/File;

    move-object/from16 v3, p2

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 89
    :try_start_1
    new-instance v4, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v4}, Lcom/taobao/android/tlog/uploader/TLogFileUtils;->copyFile(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 90
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 91
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    goto :goto_0

    :cond_2
    move-object v10, v3

    :goto_0
    move-object v9, p0

    move-object/from16 v11, p3

    .line 93
    invoke-virtual/range {v9 .. v14}, Lcom/taobao/android/tlog/uploader/TLogUploader;->upload(Ljava/lang/String;Lcom/taobao/tao/log/upload/FileUploadListener;Lcom/alibaba/sdk/android/oss/OSS;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 95
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 96
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/taobao/tao/log/TLogInitializer;->gettLogMonitor()Lcom/taobao/tao/log/monitor/TLogMonitor;

    move-result-object v2

    sget-object v3, Lcom/taobao/tao/log/monitor/TLogStage;->MSG_LOG_UPLOAD:Ljava/lang/String;

    invoke-interface {v2, v3, v1, v0}, Lcom/taobao/tao/log/monitor/TLogMonitor;->stageError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    return-void

    :cond_3
    :goto_2
    const-string v0, "ossParmsNull"

    const-string v2, "empty"

    const-string v3, "has oss param is null"

    move-object/from16 v4, p3

    .line 75
    invoke-interface {v4, v0, v2, v3}, Lcom/taobao/tao/log/upload/FileUploadListener;->onError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    sget-object v0, Lcom/taobao/android/tlog/uploader/TLogUploader;->TAG:Ljava/lang/String;

    const-string v2, " file upload to oss failure : has oss param is null"

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/tao/log/TLogInitializer;->gettLogMonitor()Lcom/taobao/tao/log/monitor/TLogMonitor;

    move-result-object v0

    sget-object v3, Lcom/taobao/tao/log/monitor/TLogStage;->MSG_LOG_UPLOAD:Ljava/lang/String;

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/tao/log/monitor/TLogMonitor;->stageError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_1
    move-exception v0

    .line 65
    sget-object v2, Lcom/taobao/android/tlog/uploader/TLogUploader;->TAG:Ljava/lang/String;

    const-string v3, " file upload to oss failure : oss create failuere"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 66
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/taobao/tao/log/TLogInitializer;->gettLogMonitor()Lcom/taobao/tao/log/monitor/TLogMonitor;

    move-result-object v2

    sget-object v3, Lcom/taobao/tao/log/monitor/TLogStage;->MSG_LOG_UPLOAD:Ljava/lang/String;

    invoke-interface {v2, v3, v1, v0}, Lcom/taobao/tao/log/monitor/TLogMonitor;->stageError(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public upload(Ljava/lang/String;Lcom/taobao/tao/log/upload/FileUploadListener;Lcom/alibaba/sdk/android/oss/OSS;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 108
    sget-object v0, Lcom/taobao/android/tlog/uploader/TLogUploader;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "the file "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " is addTask to the uploader thread!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    new-instance v0, Lcom/alibaba/sdk/android/oss/model/PutObjectRequest;

    invoke-direct {v0, p4, p5, p1}, Lcom/alibaba/sdk/android/oss/model/PutObjectRequest;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p1, Lcom/taobao/android/tlog/uploader/TLogUploader$1;

    invoke-direct {p1, p0, p2, p5}, Lcom/taobao/android/tlog/uploader/TLogUploader$1;-><init>(Lcom/taobao/android/tlog/uploader/TLogUploader;Lcom/taobao/tao/log/upload/FileUploadListener;Ljava/lang/String;)V

    invoke-interface {p3, v0, p1}, Lcom/alibaba/sdk/android/oss/OSS;->asyncPutObject(Lcom/alibaba/sdk/android/oss/model/PutObjectRequest;Lcom/alibaba/sdk/android/oss/callback/OSSCompletedCallback;)Lcom/alibaba/sdk/android/oss/internal/OSSAsyncTask;

    return-void
.end method

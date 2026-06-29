.class public Lcom/taobao/tao/log/TLogInitializer;
.super Ljava/lang/Object;
.source "TLogInitializer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/taobao/tao/log/TLogInitializer$SingletonHolder;
    }
.end annotation


# static fields
.field private static final DEFAULT_DIR:Ljava/lang/String; = "logs"

.field public static final INIT_END:I = 0x2

.field public static final INIT_ING:I = 0x1

.field public static final INIT_NO:I = 0x0

.field private static final NAMEPREFIX:Ljava/lang/String; = "TAOBAO"

.field private static final TAG:Ljava/lang/String; = "TLOG.TLogInitializer"


# instance fields
.field public accsServiceId:Ljava/lang/String;

.field public accsTag:Ljava/lang/String;

.field private appId:Ljava/lang/String;

.field private appVersion:Ljava/lang/String;

.field private appkey:Ljava/lang/String;

.field private application:Landroid/app/Application;

.field private authCode:Ljava/lang/String;

.field private context:Landroid/content/Context;

.field private debugByUsr:Z

.field private isDebug:Z

.field private isVersionUpdate:Z

.field private logDir:Ljava/io/File;

.field private logLevel:Lcom/taobao/tao/log/LogLevel;

.field private logUploader:Lcom/taobao/tao/log/upload/LogUploader;

.field private volatile mInitState:I

.field private mInitSync:Z

.field private mRandomSecret:Ljava/lang/String;

.field public messageHostName:Ljava/lang/String;

.field private messageSender:Lcom/taobao/tao/log/message/MessageSender;

.field private namePrefix:Ljava/lang/String;

.field public ossBucketName:Ljava/lang/String;

.field private storeLogOnInternal:Z

.field private tLogMonitor:Lcom/taobao/tao/log/monitor/TLogMonitor;

.field private ttid:Ljava/lang/String;

.field private userNick:Ljava/lang/String;

.field private utdid:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 3

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-boolean v0, p0, Lcom/taobao/tao/log/TLogInitializer;->isDebug:Z

    const-string v1, ""

    .line 50
    iput-object v1, p0, Lcom/taobao/tao/log/TLogInitializer;->appVersion:Ljava/lang/String;

    const-string v2, "bbbbbbbbbbbbbbbbb"

    .line 51
    iput-object v2, p0, Lcom/taobao/tao/log/TLogInitializer;->utdid:Ljava/lang/String;

    const-string v2, "-"

    .line 52
    iput-object v2, p0, Lcom/taobao/tao/log/TLogInitializer;->ttid:Ljava/lang/String;

    .line 53
    iput-object v1, p0, Lcom/taobao/tao/log/TLogInitializer;->userNick:Ljava/lang/String;

    .line 54
    sget-object v2, Lcom/taobao/tao/log/LogLevel;->I:Lcom/taobao/tao/log/LogLevel;

    iput-object v2, p0, Lcom/taobao/tao/log/TLogInitializer;->logLevel:Lcom/taobao/tao/log/LogLevel;

    .line 57
    iput-boolean v0, p0, Lcom/taobao/tao/log/TLogInitializer;->debugByUsr:Z

    const/4 v2, 0x1

    .line 58
    iput-boolean v2, p0, Lcom/taobao/tao/log/TLogInitializer;->mInitSync:Z

    .line 61
    iput v0, p0, Lcom/taobao/tao/log/TLogInitializer;->mInitState:I

    const-string v2, "ha-remote-log"

    .line 64
    iput-object v2, p0, Lcom/taobao/tao/log/TLogInitializer;->ossBucketName:Ljava/lang/String;

    const-string v2, "adash.emas-ha.cn"

    .line 65
    iput-object v2, p0, Lcom/taobao/tao/log/TLogInitializer;->messageHostName:Ljava/lang/String;

    const-string v2, "emas-ha"

    .line 66
    iput-object v2, p0, Lcom/taobao/tao/log/TLogInitializer;->accsServiceId:Ljava/lang/String;

    const/4 v2, 0x0

    .line 67
    iput-object v2, p0, Lcom/taobao/tao/log/TLogInitializer;->accsTag:Ljava/lang/String;

    .line 74
    iput-object v2, p0, Lcom/taobao/tao/log/TLogInitializer;->logUploader:Lcom/taobao/tao/log/upload/LogUploader;

    .line 76
    iput-object v2, p0, Lcom/taobao/tao/log/TLogInitializer;->messageSender:Lcom/taobao/tao/log/message/MessageSender;

    .line 79
    iput-object v2, p0, Lcom/taobao/tao/log/TLogInitializer;->tLogMonitor:Lcom/taobao/tao/log/monitor/TLogMonitor;

    .line 85
    iput-boolean v0, p0, Lcom/taobao/tao/log/TLogInitializer;->isVersionUpdate:Z

    .line 86
    iput-object v1, p0, Lcom/taobao/tao/log/TLogInitializer;->authCode:Ljava/lang/String;

    .line 87
    iput-boolean v0, p0, Lcom/taobao/tao/log/TLogInitializer;->storeLogOnInternal:Z

    return-void
.end method

.method synthetic constructor <init>(Lcom/taobao/tao/log/TLogInitializer$1;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Lcom/taobao/tao/log/TLogInitializer;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/taobao/tao/log/TLogInitializer;
    .locals 1

    .line 97
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer$SingletonHolder;->access$100()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    return-object v0
.end method

.method public static getTLogControler()Lcom/taobao/tao/log/ITLogController;
    .locals 1

    .line 395
    invoke-static {}, Lcom/taobao/tao/log/TLogController;->getInstance()Lcom/taobao/tao/log/TLogController;

    move-result-object v0

    return-object v0
.end method

.method public static getUTDID()Ljava/lang/String;
    .locals 1

    .line 455
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    iget-object v0, v0, Lcom/taobao/tao/log/TLogInitializer;->utdid:Ljava/lang/String;

    return-object v0
.end method

.method private godeyeInit()V
    .locals 3

    .line 163
    invoke-static {}, Lcom/taobao/tao/log/godeye/GodeyeInitializer;->getInstance()Lcom/taobao/tao/log/godeye/GodeyeInitializer;

    move-result-object v0

    new-instance v1, Lcom/taobao/tao/log/task/MethodTraceReplyTask;

    invoke-direct {v1}, Lcom/taobao/tao/log/task/MethodTraceReplyTask;-><init>()V

    const-string v2, "RDWP_METHOD_TRACE_DUMP"

    invoke-virtual {v0, v2, v1}, Lcom/taobao/tao/log/godeye/GodeyeInitializer;->registGodEyeReponse(Ljava/lang/String;Lcom/taobao/tao/log/godeye/core/GodEyeReponse;)V

    .line 164
    invoke-static {}, Lcom/taobao/tao/log/godeye/GodeyeInitializer;->getInstance()Lcom/taobao/tao/log/godeye/GodeyeInitializer;

    move-result-object v0

    new-instance v1, Lcom/taobao/tao/log/task/HeapDumpReplyTask;

    invoke-direct {v1}, Lcom/taobao/tao/log/task/HeapDumpReplyTask;-><init>()V

    const-string v2, "RDWP_HEAP_DUMP"

    invoke-virtual {v0, v2, v1}, Lcom/taobao/tao/log/godeye/GodeyeInitializer;->registGodEyeReponse(Ljava/lang/String;Lcom/taobao/tao/log/godeye/core/GodEyeReponse;)V

    .line 166
    new-instance v0, Lcom/taobao/tao/log/godeye/GodeyeConfig;

    invoke-direct {v0}, Lcom/taobao/tao/log/godeye/GodeyeConfig;-><init>()V

    .line 167
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/taobao/tao/log/TLogInitializer;->getAppVersion()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/taobao/tao/log/godeye/GodeyeConfig;->appVersion:Ljava/lang/String;

    const/4 v1, 0x0

    .line 168
    iput-object v1, v0, Lcom/taobao/tao/log/godeye/GodeyeConfig;->packageTag:Ljava/lang/String;

    .line 169
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getUTDID()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/taobao/tao/log/godeye/GodeyeConfig;->utdid:Ljava/lang/String;

    .line 170
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/taobao/tao/log/TLogInitializer;->getAppId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/taobao/tao/log/godeye/GodeyeConfig;->appId:Ljava/lang/String;

    .line 171
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/taobao/tao/log/TLogInitializer;->getApplication()Landroid/app/Application;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 173
    invoke-static {}, Lcom/taobao/tao/log/godeye/GodeyeInitializer;->getInstance()Lcom/taobao/tao/log/godeye/GodeyeInitializer;

    move-result-object v1

    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/taobao/tao/log/TLogInitializer;->getApplication()Landroid/app/Application;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Lcom/taobao/tao/log/godeye/GodeyeInitializer;->init(Landroid/app/Application;Lcom/taobao/tao/log/godeye/GodeyeConfig;)V

    :cond_0
    return-void
.end method

.method private isAPKDebug(Landroid/content/Context;)Z
    .locals 1

    .line 476
    iget-boolean v0, p0, Lcom/taobao/tao/log/TLogInitializer;->debugByUsr:Z

    if-eqz v0, :cond_0

    iget-boolean p1, p0, Lcom/taobao/tao/log/TLogInitializer;->isDebug:Z

    return p1

    :cond_0
    const/4 v0, 0x0

    .line 478
    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    .line 479
    iget p1, p1, Landroid/content/pm/ApplicationInfo;->flags:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    and-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    :catch_0
    :cond_1
    return v0
.end method


# virtual methods
.method public builder(Landroid/content/Context;Lcom/taobao/tao/log/LogLevel;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 1

    .line 181
    iget v0, p0, Lcom/taobao/tao/log/TLogInitializer;->mInitState:I

    if-eqz v0, :cond_0

    return-object p0

    .line 182
    :cond_0
    invoke-direct {p0, p1}, Lcom/taobao/tao/log/TLogInitializer;->isAPKDebug(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/taobao/tao/log/TLogInitializer;->isDebug:Z

    .line 183
    iput-object p2, p0, Lcom/taobao/tao/log/TLogInitializer;->logLevel:Lcom/taobao/tao/log/LogLevel;

    .line 184
    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->context:Landroid/content/Context;

    .line 185
    iput-object p5, p0, Lcom/taobao/tao/log/TLogInitializer;->appkey:Ljava/lang/String;

    .line 186
    iput-object p6, p0, Lcom/taobao/tao/log/TLogInitializer;->appVersion:Ljava/lang/String;

    .line 188
    invoke-static {p4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    const-string p4, "TAOBAO"

    :cond_1
    iput-object p4, p0, Lcom/taobao/tao/log/TLogInitializer;->namePrefix:Ljava/lang/String;

    .line 190
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_2

    const-string p3, "logs"

    .line 191
    :cond_2
    iget-boolean p2, p0, Lcom/taobao/tao/log/TLogInitializer;->storeLogOnInternal:Z

    const/4 p4, 0x0

    if-eqz p2, :cond_3

    .line 192
    invoke-virtual {p1, p3, p4}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->logDir:Ljava/io/File;

    goto :goto_1

    :cond_3
    const/4 p2, 0x0

    .line 197
    :try_start_0
    invoke-virtual {p1, p3}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p5

    .line 199
    invoke-virtual {p5}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    if-nez p2, :cond_4

    .line 201
    invoke-virtual {p1, p3, p4}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object p2

    :cond_4
    iput-object p2, p0, Lcom/taobao/tao/log/TLogInitializer;->logDir:Ljava/io/File;

    :goto_1
    return-object p0
.end method

.method public changeRsaPublishKey(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 1

    if-eqz p1, :cond_0

    .line 261
    invoke-static {}, Lcom/taobao/android/tlog/protocol/TLogSecret;->getInstance()Lcom/taobao/android/tlog/protocol/TLogSecret;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/taobao/android/tlog/protocol/TLogSecret;->setRsapublickey(Ljava/lang/String;)V

    :cond_0
    return-object p0
.end method

.method public getAppId()Ljava/lang/String;
    .locals 2

    .line 439
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->appId:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 441
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/taobao/tao/log/TLogInitializer;->appkey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "@android"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->appId:Ljava/lang/String;

    .line 443
    :cond_0
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->appId:Ljava/lang/String;

    return-object v0
.end method

.method public getAppVersion()Ljava/lang/String;
    .locals 1

    .line 451
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->appVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getAppkey()Ljava/lang/String;
    .locals 1

    .line 447
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->appkey:Ljava/lang/String;

    return-object v0
.end method

.method public getApplication()Landroid/app/Application;
    .locals 1

    .line 431
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->application:Landroid/app/Application;

    return-object v0
.end method

.method public getAuthCode()Ljava/lang/String;
    .locals 1

    .line 468
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->authCode:Ljava/lang/String;

    return-object v0
.end method

.method public getContext()Landroid/content/Context;
    .locals 1

    .line 427
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->context:Landroid/content/Context;

    return-object v0
.end method

.method public getFileDir()Ljava/lang/String;
    .locals 1

    .line 464
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->logDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getInitState()I
    .locals 1

    .line 379
    iget v0, p0, Lcom/taobao/tao/log/TLogInitializer;->mInitState:I

    return v0
.end method

.method public getLogUploader()Lcom/taobao/tao/log/upload/LogUploader;
    .locals 1

    .line 408
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->logUploader:Lcom/taobao/tao/log/upload/LogUploader;

    return-object v0
.end method

.method public getMessageSender()Lcom/taobao/tao/log/message/MessageSender;
    .locals 1

    .line 412
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->messageSender:Lcom/taobao/tao/log/message/MessageSender;

    return-object v0
.end method

.method public getNameprefix()Ljava/lang/String;
    .locals 1

    .line 404
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->namePrefix:Ljava/lang/String;

    return-object v0
.end method

.method public getSecurityKey()Ljava/lang/String;
    .locals 1

    .line 435
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->mRandomSecret:Ljava/lang/String;

    return-object v0
.end method

.method public getTtid()Ljava/lang/String;
    .locals 1

    .line 423
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->ttid:Ljava/lang/String;

    return-object v0
.end method

.method public getUserNick()Ljava/lang/String;
    .locals 1

    .line 459
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->userNick:Ljava/lang/String;

    return-object v0
.end method

.method public gettLogMonitor()Lcom/taobao/tao/log/monitor/TLogMonitor;
    .locals 1

    .line 416
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->tLogMonitor:Lcom/taobao/tao/log/monitor/TLogMonitor;

    if-nez v0, :cond_0

    .line 417
    new-instance v0, Lcom/taobao/tao/log/monitor/DefaultTLogMonitorImpl;

    invoke-direct {v0}, Lcom/taobao/tao/log/monitor/DefaultTLogMonitorImpl;-><init>()V

    iput-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->tLogMonitor:Lcom/taobao/tao/log/monitor/TLogMonitor;

    .line 419
    :cond_0
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->tLogMonitor:Lcom/taobao/tao/log/monitor/TLogMonitor;

    return-object v0
.end method

.method public init()Lcom/taobao/tao/log/TLogInitializer;
    .locals 8

    const-string v0, "tlog_module"

    const-string v1, "tlog_level"

    const-string v2, "tlog_version"

    .line 105
    iget v3, p0, Lcom/taobao/tao/log/TLogInitializer;->mInitState:I

    if-eqz v3, :cond_0

    return-object p0

    :cond_0
    const/4 v3, 0x1

    .line 108
    iput v3, p0, Lcom/taobao/tao/log/TLogInitializer;->mInitState:I

    const/4 v4, 0x0

    .line 111
    :try_start_0
    iget-object v5, p0, Lcom/taobao/tao/log/TLogInitializer;->context:Landroid/content/Context;

    invoke-static {v5}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 112
    invoke-interface {v5, v2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x0

    if-eqz v6, :cond_2

    .line 114
    invoke-interface {v5, v2, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 115
    iget-object v6, p0, Lcom/taobao/tao/log/TLogInitializer;->appVersion:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 116
    iput-boolean v4, p0, Lcom/taobao/tao/log/TLogInitializer;->isVersionUpdate:Z

    goto :goto_0

    .line 118
    :cond_1
    iput-boolean v3, p0, Lcom/taobao/tao/log/TLogInitializer;->isVersionUpdate:Z

    goto :goto_0

    .line 121
    :cond_2
    iput-boolean v3, p0, Lcom/taobao/tao/log/TLogInitializer;->isVersionUpdate:Z

    .line 124
    :goto_0
    invoke-interface {v5, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    iget-boolean v2, p0, Lcom/taobao/tao/log/TLogInitializer;->isVersionUpdate:Z

    if-nez v2, :cond_3

    const-string v2, "ERROR"

    .line 125
    invoke-interface {v5, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 126
    invoke-static {v1}, Lcom/taobao/tao/log/TLogUtils;->convertLogLevel(Ljava/lang/String;)Lcom/taobao/tao/log/LogLevel;

    move-result-object v1

    iput-object v1, p0, Lcom/taobao/tao/log/TLogInitializer;->logLevel:Lcom/taobao/tao/log/LogLevel;

    .line 127
    invoke-static {}, Lcom/taobao/tao/log/TLogController;->getInstance()Lcom/taobao/tao/log/TLogController;

    move-result-object v1

    iget-object v2, p0, Lcom/taobao/tao/log/TLogInitializer;->logLevel:Lcom/taobao/tao/log/LogLevel;

    invoke-virtual {v1, v2}, Lcom/taobao/tao/log/TLogController;->updateLogLevel(Lcom/taobao/tao/log/LogLevel;)V

    .line 130
    :cond_3
    invoke-interface {v5, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-boolean v1, p0, Lcom/taobao/tao/log/TLogInitializer;->isVersionUpdate:Z

    if-nez v1, :cond_4

    .line 131
    invoke-interface {v5, v0, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 132
    invoke-static {v0}, Lcom/taobao/tao/log/TLogUtils;->makeModule(Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    .line 133
    invoke-static {}, Lcom/taobao/tao/log/TLogController;->getInstance()Lcom/taobao/tao/log/TLogController;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/taobao/tao/log/TLogController;->addModuleFilter(Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 136
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 139
    :cond_4
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/taobao/tao/log/TLogInitializer;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "logs"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 140
    iget-object v1, p0, Lcom/taobao/tao/log/TLogInitializer;->logLevel:Lcom/taobao/tao/log/LogLevel;

    invoke-virtual {v1}, Lcom/taobao/tao/log/LogLevel;->getIndex()I

    move-result v1

    iget-object v2, p0, Lcom/taobao/tao/log/TLogInitializer;->logDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/taobao/tao/log/TLogInitializer;->namePrefix:Ljava/lang/String;

    iget-object v5, p0, Lcom/taobao/tao/log/TLogInitializer;->appkey:Ljava/lang/String;

    invoke-static {v1, v0, v2, v3, v5}, Lcom/taobao/tao/log/TLogNative;->appenderOpen(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    invoke-static {}, Lcom/taobao/tao/log/TLogNative;->isSoOpen()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 142
    invoke-static {v4}, Lcom/taobao/tao/log/TLogNative;->setConsoleLogOpen(Z)V

    .line 144
    :cond_5
    invoke-static {}, Lcom/taobao/tao/log/TLogController;->getInstance()Lcom/taobao/tao/log/TLogController;

    move-result-object v0

    iget-object v1, p0, Lcom/taobao/tao/log/TLogInitializer;->logLevel:Lcom/taobao/tao/log/LogLevel;

    invoke-virtual {v0, v1}, Lcom/taobao/tao/log/TLogController;->updateLogLevel(Lcom/taobao/tao/log/LogLevel;)V

    .line 145
    invoke-static {}, Lcom/taobao/tao/log/task/CommandManager;->getInstance()Lcom/taobao/tao/log/task/CommandManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/tao/log/task/CommandManager;->init()V

    const/4 v0, 0x2

    .line 146
    iput v0, p0, Lcom/taobao/tao/log/TLogInitializer;->mInitState:I

    const-string v0, "tlog"

    const-string v1, "init"

    const-string v2, "tlog init end !"

    .line 147
    invoke-static {v0, v1, v2}, Lcom/taobao/tao/log/TLog;->loge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    iget-boolean v0, p0, Lcom/taobao/tao/log/TLogInitializer;->mInitSync:Z

    if-nez v0, :cond_6

    .line 149
    invoke-static {}, Lcom/taobao/tao/log/TLogController;->getInstance()Lcom/taobao/tao/log/TLogController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/tao/log/TLogController;->updateAsyncConfig()V

    .line 153
    :cond_6
    invoke-direct {p0}, Lcom/taobao/tao/log/TLogInitializer;->godeyeInit()V

    return-object p0
.end method

.method public isDebugable()Z
    .locals 1

    .line 472
    iget-boolean v0, p0, Lcom/taobao/tao/log/TLogInitializer;->isDebug:Z

    return v0
.end method

.method public isInitSync()Z
    .locals 1

    .line 375
    iget-boolean v0, p0, Lcom/taobao/tao/log/TLogInitializer;->mInitSync:Z

    return v0
.end method

.method public setAppId(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 0

    .line 212
    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->appId:Ljava/lang/String;

    return-object p0
.end method

.method public setAppVersion(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 0

    .line 230
    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->appVersion:Ljava/lang/String;

    return-object p0
.end method

.method public setApplication(Landroid/app/Application;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 0

    .line 220
    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->application:Landroid/app/Application;

    return-object p0
.end method

.method public setAuthCode(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 0

    .line 316
    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->authCode:Ljava/lang/String;

    return-object p0
.end method

.method public setDebugMode(Z)Lcom/taobao/tao/log/TLogInitializer;
    .locals 1

    const/4 v0, 0x1

    .line 336
    iput-boolean v0, p0, Lcom/taobao/tao/log/TLogInitializer;->debugByUsr:Z

    .line 337
    iput-boolean p1, p0, Lcom/taobao/tao/log/TLogInitializer;->isDebug:Z

    return-object p0
.end method

.method public setInitSync(Z)Lcom/taobao/tao/log/TLogInitializer;
    .locals 0

    .line 347
    iput-boolean p1, p0, Lcom/taobao/tao/log/TLogInitializer;->mInitSync:Z

    return-object p0
.end method

.method public setLogUploader(Lcom/taobao/tao/log/upload/LogUploader;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 0

    .line 296
    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->logUploader:Lcom/taobao/tao/log/upload/LogUploader;

    return-object p0
.end method

.method public setMessageSender(Lcom/taobao/tao/log/message/MessageSender;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 1

    .line 272
    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->messageSender:Lcom/taobao/tao/log/message/MessageSender;

    if-eqz p1, :cond_0

    .line 275
    new-instance p1, Lcom/taobao/tao/log/message/MessageInfo;

    invoke-direct {p1}, Lcom/taobao/tao/log/message/MessageInfo;-><init>()V

    .line 276
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->context:Landroid/content/Context;

    iput-object v0, p1, Lcom/taobao/tao/log/message/MessageInfo;->context:Landroid/content/Context;

    .line 277
    invoke-static {}, Lcom/taobao/tao/log/TLogInitializer;->getInstance()Lcom/taobao/tao/log/TLogInitializer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/taobao/tao/log/TLogInitializer;->getAppkey()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lcom/taobao/tao/log/message/MessageInfo;->appKey:Ljava/lang/String;

    .line 278
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->accsServiceId:Ljava/lang/String;

    iput-object v0, p1, Lcom/taobao/tao/log/message/MessageInfo;->accsServiceId:Ljava/lang/String;

    .line 279
    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->messageSender:Lcom/taobao/tao/log/message/MessageSender;

    invoke-interface {v0, p1}, Lcom/taobao/tao/log/message/MessageSender;->init(Lcom/taobao/tao/log/message/MessageInfo;)V

    .line 282
    invoke-static {}, Lcom/taobao/tao/log/task/StartUpRequestTask;->execute()V

    .line 285
    invoke-static {}, Lcom/taobao/tao/log/task/PullTask;->getInstance()Lcom/taobao/tao/log/task/PullTask;

    move-result-object p1

    invoke-virtual {p1}, Lcom/taobao/tao/log/task/PullTask;->start()V

    :cond_0
    return-object p0
.end method

.method public setSecurityKey(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 0

    .line 250
    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->mRandomSecret:Ljava/lang/String;

    return-object p0
.end method

.method public setTTid(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 0

    .line 306
    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->ttid:Ljava/lang/String;

    return-object p0
.end method

.method public setUserNick(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 0

    .line 399
    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->userNick:Ljava/lang/String;

    return-object p0
.end method

.method public setUtdid(Ljava/lang/String;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 0

    .line 240
    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->utdid:Ljava/lang/String;

    return-object p0
.end method

.method public settLogMonitor(Lcom/taobao/tao/log/monitor/TLogMonitor;)Lcom/taobao/tao/log/TLogInitializer;
    .locals 0

    .line 357
    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->tLogMonitor:Lcom/taobao/tao/log/monitor/TLogMonitor;

    return-object p0
.end method

.method public startUpSampling(Ljava/lang/Integer;)V
    .locals 0

    .line 386
    invoke-static {p1}, Lcom/taobao/tao/log/task/StartUpRequestTask;->updateSample(Ljava/lang/Integer;)V

    return-void
.end method

.method public updateLogLevel(Ljava/lang/String;)V
    .locals 1

    .line 367
    :try_start_0
    invoke-static {p1}, Lcom/taobao/tao/log/TLogUtils;->convertLogLevel(Ljava/lang/String;)Lcom/taobao/tao/log/LogLevel;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/tao/log/TLogInitializer;->logLevel:Lcom/taobao/tao/log/LogLevel;

    .line 368
    invoke-static {}, Lcom/taobao/tao/log/TLogController;->getInstance()Lcom/taobao/tao/log/TLogController;

    move-result-object p1

    iget-object v0, p0, Lcom/taobao/tao/log/TLogInitializer;->logLevel:Lcom/taobao/tao/log/LogLevel;

    invoke-virtual {p1, v0}, Lcom/taobao/tao/log/TLogController;->setLogLevel(Lcom/taobao/tao/log/LogLevel;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 370
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method public useDataStoreLog(Z)Lcom/taobao/tao/log/TLogInitializer;
    .locals 0

    .line 326
    iput-boolean p1, p0, Lcom/taobao/tao/log/TLogInitializer;->storeLogOnInternal:Z

    return-object p0
.end method

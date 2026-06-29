.class public Lcom/alibaba/sdk/android/push/register/ReporterFactory;
.super Ljava/lang/Object;
.source "ReporterFactory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushReporter;,
        Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushParser;,
        Lcom/alibaba/sdk/android/push/register/ReporterFactory$IMsgReporter;,
        Lcom/alibaba/sdk/android/push/register/ReporterFactory$ITokenReporterV2;,
        Lcom/alibaba/sdk/android/push/register/ReporterFactory$ITokenReporter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;

.field private static volatile mMsgReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IMsgReporter;

.field private static volatile mTokenReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$ITokenReporter;

.field private static volatile pushParser:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushParser;

.field private static volatile pushReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushReporter;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MPS:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory;

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->TAG:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Ljava/lang/String;
    .locals 1

    .line 20
    sget-object v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public static addPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    .line 66
    :goto_0
    invoke-static {}, Lcom/alibaba/sdk/android/push/register/ThirdPushManager$ThirdPushReportKeyword;->values()[Lcom/alibaba/sdk/android/push/register/ThirdPushManager$ThirdPushReportKeyword;

    move-result-object v1

    array-length v1, v1

    if-ge v0, v1, :cond_1

    .line 67
    invoke-static {}, Lcom/alibaba/sdk/android/push/register/ThirdPushManager$ThirdPushReportKeyword;->values()[Lcom/alibaba/sdk/android/push/register/ThirdPushManager$ThirdPushReportKeyword;

    move-result-object v1

    aget-object v1, v1, v0

    iget-object v1, v1, Lcom/alibaba/sdk/android/push/register/ThirdPushManager$ThirdPushReportKeyword;->thirdTokenKeyword:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 68
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/alibaba/sdk/android/push/register/ThirdPushManager$ThirdPushReportKeyword;->values()[Lcom/alibaba/sdk/android/push/register/ThirdPushManager$ThirdPushReportKeyword;

    move-result-object v1

    aget-object v0, v1, v0

    iget-object v0, v0, Lcom/alibaba/sdk/android/push/register/ThirdPushManager$ThirdPushReportKeyword;->thirdSdkVersionPrefix:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 72
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getMsgReporter()Lcom/alibaba/sdk/android/push/register/ReporterFactory$IMsgReporter;
    .locals 2

    .line 89
    sget-object v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->mMsgReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IMsgReporter;

    if-nez v0, :cond_1

    .line 90
    const-class v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;

    monitor-enter v0

    .line 91
    :try_start_0
    sget-object v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->mMsgReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IMsgReporter;

    if-nez v1, :cond_0

    .line 93
    new-instance v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory$2;

    invoke-direct {v1}, Lcom/alibaba/sdk/android/push/register/ReporterFactory$2;-><init>()V

    sput-object v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->mMsgReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IMsgReporter;

    .line 105
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 107
    :cond_1
    :goto_0
    sget-object v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->mMsgReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IMsgReporter;

    return-object v0
.end method

.method public static getPushParser()Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushParser;
    .locals 2

    .line 177
    sget-object v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->pushParser:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushParser;

    if-nez v0, :cond_1

    .line 178
    const-class v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;

    monitor-enter v0

    .line 179
    :try_start_0
    sget-object v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->pushParser:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushParser;

    if-nez v1, :cond_0

    .line 181
    new-instance v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory$3;

    invoke-direct {v1}, Lcom/alibaba/sdk/android/push/register/ReporterFactory$3;-><init>()V

    sput-object v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->pushParser:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushParser;

    .line 208
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 210
    :cond_1
    :goto_0
    sget-object v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->pushParser:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushParser;

    return-object v0
.end method

.method public static getPushReporter()Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushReporter;
    .locals 2

    .line 231
    sget-object v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->pushReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushReporter;

    if-nez v0, :cond_1

    .line 232
    const-class v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;

    monitor-enter v0

    .line 233
    :try_start_0
    sget-object v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->pushReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushReporter;

    if-nez v1, :cond_0

    .line 234
    new-instance v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory$4;

    invoke-direct {v1}, Lcom/alibaba/sdk/android/push/register/ReporterFactory$4;-><init>()V

    sput-object v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->pushReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushReporter;

    .line 241
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 243
    :cond_1
    :goto_0
    sget-object v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->pushReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushReporter;

    return-object v0
.end method

.method public static getTokenRepoter()Lcom/alibaba/sdk/android/push/register/ReporterFactory$ITokenReporter;
    .locals 2

    .line 33
    sget-object v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->mTokenReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$ITokenReporter;

    if-nez v0, :cond_1

    .line 34
    const-class v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->mTokenReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$ITokenReporter;

    if-nez v1, :cond_0

    .line 37
    new-instance v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory$1;

    invoke-direct {v1}, Lcom/alibaba/sdk/android/push/register/ReporterFactory$1;-><init>()V

    sput-object v1, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->mTokenReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$ITokenReporter;

    .line 57
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 59
    :cond_1
    :goto_0
    sget-object v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->mTokenReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$ITokenReporter;

    return-object v0
.end method

.method public static setMsgReporter(Lcom/alibaba/sdk/android/push/register/ReporterFactory$IMsgReporter;)V
    .locals 1

    .line 82
    const-class v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;

    monitor-enter v0

    .line 83
    :try_start_0
    sput-object p0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->mMsgReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IMsgReporter;

    .line 84
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static setPushParser(Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushParser;)V
    .locals 1

    .line 170
    const-class v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;

    monitor-enter v0

    .line 171
    :try_start_0
    sput-object p0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->pushParser:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushParser;

    .line 172
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static setPushReporter(Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushReporter;)V
    .locals 1

    .line 225
    const-class v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;

    monitor-enter v0

    .line 226
    :try_start_0
    sput-object p0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->pushReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$IPushReporter;

    .line 227
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static setTokenReporter(Lcom/alibaba/sdk/android/push/register/ReporterFactory$ITokenReporter;)V
    .locals 1

    .line 76
    const-class v0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;

    monitor-enter v0

    .line 77
    :try_start_0
    sput-object p0, Lcom/alibaba/sdk/android/push/register/ReporterFactory;->mTokenReporter:Lcom/alibaba/sdk/android/push/register/ReporterFactory$ITokenReporter;

    .line 78
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

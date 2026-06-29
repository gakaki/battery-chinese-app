.class public Lcom/alibaba/sdk/android/push/utils/SysUtils;
.super Ljava/lang/Object;
.source "SysUtils.java"


# static fields
.field private static isMainProcess:Ljava/lang/Boolean;

.field private static log:Lcom/alibaba/sdk/android/logger/ILog;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 9
    const-class v0, Lcom/alibaba/sdk/android/push/utils/SysUtils;

    invoke-static {v0}, Lcom/alibaba/sdk/android/push/utils/ThirdPushLogger;->getLogger(Ljava/lang/Object;)Lcom/alibaba/sdk/android/logger/ILog;

    move-result-object v0

    sput-object v0, Lcom/alibaba/sdk/android/push/utils/SysUtils;->log:Lcom/alibaba/sdk/android/logger/ILog;

    const/4 v0, 0x0

    .line 11
    sput-object v0, Lcom/alibaba/sdk/android/push/utils/SysUtils;->isMainProcess:Ljava/lang/Boolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static isMainProcess(Landroid/content/Context;)Z
    .locals 2

    .line 14
    sget-object v0, Lcom/alibaba/sdk/android/push/utils/SysUtils;->isMainProcess:Ljava/lang/Boolean;

    if-eqz v0, :cond_0

    .line 15
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 19
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/taobao/accs/utl/AdapterUtilityImpl;->isMainProcess(Landroid/content/Context;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lcom/alibaba/sdk/android/push/utils/SysUtils;->isMainProcess:Ljava/lang/Boolean;

    .line 20
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    .line 22
    sget-object v0, Lcom/alibaba/sdk/android/push/utils/SysUtils;->log:Lcom/alibaba/sdk/android/logger/ILog;

    const-string v1, "isMainProcess exception!! third push will be disabled"

    invoke-interface {v0, v1, p0}, Lcom/alibaba/sdk/android/logger/ILog;->e(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

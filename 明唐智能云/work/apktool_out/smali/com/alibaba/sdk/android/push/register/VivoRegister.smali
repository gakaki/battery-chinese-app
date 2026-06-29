.class public Lcom/alibaba/sdk/android/push/register/VivoRegister;
.super Ljava/lang/Object;
.source "VivoRegister.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "MPS:vPush"

.field private static mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static register(Landroid/content/Context;)Z
    .locals 4

    const-string v0, "MPS:vPush"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    .line 40
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    sput-object v2, Lcom/alibaba/sdk/android/push/register/VivoRegister;->mContext:Landroid/content/Context;

    .line 42
    invoke-static {p0}, Lcom/alibaba/sdk/android/push/utils/SysUtils;->isMainProcess(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string p0, "not in main process, return"

    new-array v2, v1, [Ljava/lang/Object;

    .line 43
    invoke-static {v0, p0, v2}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v1

    .line 47
    :cond_1
    invoke-static {p0}, Lcom/vivo/push/PushClient;->getInstance(Landroid/content/Context;)Lcom/vivo/push/PushClient;

    move-result-object v2

    invoke-virtual {v2}, Lcom/vivo/push/PushClient;->isSupport()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "register start"

    new-array v3, v1, [Ljava/lang/Object;

    .line 48
    invoke-static {v0, v2, v3}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 49
    new-instance v2, Lcom/alibaba/sdk/android/push/impl/VivoMsgParseImpl;

    invoke-direct {v2}, Lcom/alibaba/sdk/android/push/impl/VivoMsgParseImpl;-><init>()V

    .line 50
    sget-object v3, Lcom/alibaba/sdk/android/push/register/VivoRegister;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/alibaba/sdk/android/push/impl/VivoMsgParseImpl;->setContext(Landroid/content/Context;)V

    .line 51
    invoke-static {v2}, Lcom/alibaba/sdk/android/push/register/ThirdPushManager;->registerImpl(Lcom/taobao/agoo/BaseNotifyClickActivity$INotifyListener;)V

    .line 52
    invoke-static {p0}, Lcom/vivo/push/PushClient;->getInstance(Landroid/content/Context;)Lcom/vivo/push/PushClient;

    move-result-object v2

    invoke-virtual {v2}, Lcom/vivo/push/PushClient;->initialize()V

    .line 53
    invoke-static {p0}, Lcom/vivo/push/PushClient;->getInstance(Landroid/content/Context;)Lcom/vivo/push/PushClient;

    move-result-object v2

    new-instance v3, Lcom/alibaba/sdk/android/push/register/VivoRegister$2;

    invoke-direct {v3, p0}, Lcom/alibaba/sdk/android/push/register/VivoRegister$2;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Lcom/vivo/push/PushClient;->turnOnPush(Lcom/vivo/push/IPushActionListener;)V

    const/4 p0, 0x1

    return p0

    :cond_2
    const-string p0, "this device is not support vPush"

    new-array v2, v1, [Ljava/lang/Object;

    .line 70
    invoke-static {v0, p0, v2}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    new-array v2, v1, [Ljava/lang/Object;

    const-string v3, "register"

    .line 73
    invoke-static {v0, v3, p0, v2}, Lcom/taobao/accs/utl/ALog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;[Ljava/lang/Object;)V

    :goto_0
    return v1
.end method

.method public static registerAsync(Landroid/content/Context;)V
    .locals 2

    .line 27
    invoke-static {}, Lcom/alibaba/sdk/android/push/utils/ThreadUtil;->getExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    new-instance v1, Lcom/alibaba/sdk/android/push/register/VivoRegister$1;

    invoke-direct {v1, p0}, Lcom/alibaba/sdk/android/push/register/VivoRegister$1;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method public static unregister()V
    .locals 3

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    const-string v1, "MPS:vPush"

    const-string v2, "unregister"

    .line 80
    invoke-static {v1, v2, v0}, Lcom/taobao/accs/utl/ALog;->i(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 81
    sget-object v0, Lcom/alibaba/sdk/android/push/register/VivoRegister;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/vivo/push/PushClient;->getInstance(Landroid/content/Context;)Lcom/vivo/push/PushClient;

    move-result-object v0

    new-instance v1, Lcom/alibaba/sdk/android/push/register/VivoRegister$3;

    invoke-direct {v1}, Lcom/alibaba/sdk/android/push/register/VivoRegister$3;-><init>()V

    invoke-virtual {v0, v1}, Lcom/vivo/push/PushClient;->turnOffPush(Lcom/vivo/push/IPushActionListener;)V

    return-void
.end method

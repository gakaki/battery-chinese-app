.class public Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;
.super Ljava/lang/Object;
.source "MemoryDumpInitializer.java"

# interfaces
.implements Lcom/taobao/tao/log/godeye/api/plugin/IPluginInitializerContextAware;


# static fields
.field public static mGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

.field private static mInstance:Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;


# instance fields
.field mApplication:Landroid/app/Application;

.field private mGodeyeJointPointCenter:Lcom/taobao/tao/log/godeye/api/control/IGodeyeJointPointCenter;

.field mLocalCommandSyncUtil:Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;

.field private mMemoryDumpController:Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public init(Landroid/app/Application;Lcom/taobao/tao/log/godeye/api/control/IGodeye;)V
    .locals 3

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_0

    .line 39
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Application;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 40
    invoke-virtual {p1}, Landroid/app/Application;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 41
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    const-string v1, "\\."

    .line 43
    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x3

    if-gt v0, v1, :cond_1

    return-void

    .line 52
    :cond_1
    iput-object p1, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mApplication:Landroid/app/Application;

    .line 53
    sput-object p2, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mGodeye:Lcom/taobao/tao/log/godeye/api/control/IGodeye;

    .line 55
    new-instance v0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;

    invoke-direct {v0, p1}, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mMemoryDumpController:Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;

    .line 56
    new-instance p1, Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;

    iget-object v0, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mApplication:Landroid/app/Application;

    const-string v1, "memory_dump_sdk"

    invoke-direct {p1, v0, v1}, Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mLocalCommandSyncUtil:Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;

    .line 57
    iget-object p1, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mMemoryDumpController:Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;

    invoke-interface {p2, p1}, Lcom/taobao/tao/log/godeye/api/control/IGodeye;->registerCommandController(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;)V

    .line 58
    iget-object p1, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mLocalCommandSyncUtil:Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;

    iget-object p2, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mMemoryDumpController:Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;

    invoke-virtual {p1, p2}, Lcom/taobao/tao/log/godeye/memorydump/LocalCommandSyncUtil;->getRawCommandString(Lcom/taobao/tao/log/godeye/api/control/AbsCommandController;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_2

    return-void

    .line 62
    :cond_2
    iget-object p1, p0, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpInitializer;->mMemoryDumpController:Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;

    invoke-virtual {p1}, Lcom/taobao/tao/log/godeye/memorydump/MemoryDumpController;->installJointPoints()V

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "god_eye_memorydump"

    const-string v0, "init error"

    .line 47
    invoke-static {p2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_3
    :goto_0
    return-void
.end method

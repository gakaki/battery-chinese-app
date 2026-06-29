.class public Lcom/ali/telescope/internal/plugins/d/d;
.super Ljava/lang/Object;
.source "MemoryTracker.java"


# static fields
.field public static volatile a:Lcom/ali/telescope/internal/plugins/d/c;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private static a(Landroid/content/Context;)Landroid/os/Debug$MemoryInfo;
    .locals 4

    const-string v0, "activity"

    .line 68
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    .line 70
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result v1

    const/16 v2, 0x17

    if-lt v1, v2, :cond_0

    const/4 v1, 0x1

    new-array v1, v1, [I

    .line 71
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 72
    invoke-virtual {p0, v1}, Landroid/app/ActivityManager;->getProcessMemoryInfo([I)[Landroid/os/Debug$MemoryInfo;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 74
    aget-object p0, p0, v3

    move-object v0, p0

    goto :goto_0

    .line 77
    :cond_0
    new-instance v0, Landroid/os/Debug$MemoryInfo;

    invoke-direct {v0}, Landroid/os/Debug$MemoryInfo;-><init>()V

    .line 78
    invoke-static {v0}, Landroid/os/Debug;->getMemoryInfo(Landroid/os/Debug$MemoryInfo;)V

    .line 79
    invoke-virtual {v0}, Landroid/os/Debug$MemoryInfo;->getTotalPrivateDirty()I

    move-result p0

    if-nez p0, :cond_1

    .line 81
    invoke-static {v0}, Landroid/os/Debug;->getMemoryInfo(Landroid/os/Debug$MemoryInfo;)V

    :cond_1
    :goto_0
    return-object v0
.end method

.method public static a()Lcom/ali/telescope/internal/plugins/d/c;
    .locals 1

    .line 55
    sget-object v0, Lcom/ali/telescope/internal/plugins/d/d;->a:Lcom/ali/telescope/internal/plugins/d/c;

    return-object v0
.end method

.method public static a(Landroid/content/Context;)Lcom/ali/telescope/internal/plugins/d/c;
    .locals 3

    .line 27
    invoke-static {p0}, Lcom/ali/telescope/internal/plugins/d/d;->a(Landroid/content/Context;)Landroid/os/Debug$MemoryInfo;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 29
    new-instance v0, Lcom/ali/telescope/internal/plugins/d/c;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/d/c;-><init>()V

    .line 30
    invoke-static {}, Lcom/ali/telescope/util/m;->getTime()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/ali/telescope/internal/plugins/d/c;->a:J

    .line 32
    invoke-virtual {p0}, Landroid/os/Debug$MemoryInfo;->getTotalPss()I

    move-result v1

    div-int/lit16 v1, v1, 0x400

    iput v1, v0, Lcom/ali/telescope/internal/plugins/d/c;->o:I

    .line 34
    iget v1, p0, Landroid/os/Debug$MemoryInfo;->dalvikPss:I

    div-int/lit16 v1, v1, 0x400

    if-nez v1, :cond_0

    .line 36
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    .line 37
    invoke-virtual {v1}, Ljava/lang/Runtime;->totalMemory()J

    move-result-wide v1

    long-to-int v2, v1

    div-int/lit16 v2, v2, 0x400

    div-int/lit16 v1, v2, 0x400

    .line 39
    :cond_0
    iput v1, v0, Lcom/ali/telescope/internal/plugins/d/c;->dalvikPss:I

    .line 41
    iget p0, p0, Landroid/os/Debug$MemoryInfo;->nativePss:I

    div-int/lit16 p0, p0, 0x400

    if-nez p0, :cond_1

    .line 43
    invoke-static {}, Landroid/os/Debug;->getNativeHeapSize()J

    move-result-wide v1

    long-to-int p0, v1

    div-int/lit16 p0, p0, 0x400

    div-int/lit16 p0, p0, 0x400

    .line 45
    :cond_1
    iput p0, v0, Lcom/ali/telescope/internal/plugins/d/c;->nativePss:I

    const/4 p0, 0x6

    new-array p0, p0, [Ljava/io/Serializable;

    const/4 v1, 0x0

    const-string v2, "memoryRecord.dalvikPss:"

    aput-object v2, p0, v1

    const/4 v1, 0x1

    .line 46
    iget v2, v0, Lcom/ali/telescope/internal/plugins/d/c;->dalvikPss:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, p0, v1

    const/4 v1, 0x2

    const-string v2, "memoryRecord.nativePss:"

    aput-object v2, p0, v1

    const/4 v1, 0x3

    iget v2, v0, Lcom/ali/telescope/internal/plugins/d/c;->nativePss:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, p0, v1

    const/4 v1, 0x4

    const-string v2, "memoryRecord.totalPss:"

    aput-object v2, p0, v1

    const/4 v1, 0x5

    iget v2, v0, Lcom/ali/telescope/internal/plugins/d/c;->o:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, p0, v1

    const-string v1, "memory"

    invoke-static {v1, p0}, Lcom/ali/telescope/util/TelescopeLog;->i(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 47
    sput-object v0, Lcom/ali/telescope/internal/plugins/d/d;->a:Lcom/ali/telescope/internal/plugins/d/c;

    return-object v0

    :cond_2
    const/4 p0, 0x0

    .line 50
    sput-object p0, Lcom/ali/telescope/internal/plugins/d/d;->a:Lcom/ali/telescope/internal/plugins/d/c;

    return-object p0
.end method

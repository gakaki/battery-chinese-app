.class public Lcom/ali/telescope/internal/c/c;
.super Ljava/lang/Object;
.source "TelescopeContextImpl.java"

# interfaces
.implements Lcom/ali/telescope/base/plugin/ITelescopeContext;


# instance fields
.field private a:Lcom/ali/telescope/base/plugin/INameConverter;

.field private a:Lcom/ali/telescope/internal/report/BeanReportImpl;

.field private a:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public b:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/ali/telescope/interfaces/OnAccurateBootListener;",
            ">;"
        }
    .end annotation
.end field

.field private c:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/c/c;->a:Ljava/util/HashMap;

    .line 34
    new-instance v0, Lcom/ali/telescope/internal/report/BeanReportImpl;

    invoke-direct {v0}, Lcom/ali/telescope/internal/report/BeanReportImpl;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/c/c;->a:Lcom/ali/telescope/internal/report/BeanReportImpl;

    .line 40
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/ali/telescope/internal/c/c;->b:Ljava/util/ArrayList;

    return-void
.end method

.method private a(ILjava/lang/String;)V
    .locals 1

    .line 302
    iget-object v0, p0, Lcom/ali/telescope/internal/c/c;->a:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    if-eqz p1, :cond_0

    .line 304
    invoke-interface {p1, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method private a(Lcom/ali/telescope/base/event/Event;)V
    .locals 3

    .line 253
    iget-object v0, p0, Lcom/ali/telescope/internal/c/c;->a:Ljava/util/HashMap;

    iget v1, p1, Lcom/ali/telescope/base/event/Event;->eventType:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz v0, :cond_1

    .line 255
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 256
    invoke-static {v1}, Lcom/ali/telescope/internal/c/b;->a(Ljava/lang/String;)Lcom/ali/telescope/base/plugin/Plugin;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 258
    iget v2, p1, Lcom/ali/telescope/base/event/Event;->eventType:I

    invoke-virtual {v1, v2, p1}, Lcom/ali/telescope/base/plugin/Plugin;->onEvent(ILcom/ali/telescope/base/event/Event;)V

    goto :goto_0

    :cond_1
    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/ali/telescope/internal/c/c;->b(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic a(Lcom/ali/telescope/internal/c/c;Lcom/ali/telescope/base/event/Event;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/c/c;->a(Lcom/ali/telescope/base/event/Event;)V

    return-void
.end method

.method private a()Z
    .locals 2

    .line 318
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private a(ILjava/lang/String;)Z
    .locals 5

    .line 204
    iget-boolean v0, p0, Lcom/ali/telescope/internal/c/c;->c:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 205
    invoke-static {}, Lcom/ali/telescope/internal/c/b;->a()Ljava/util/Collection;

    move-result-object v0

    const/4 v2, 0x1

    .line 207
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/ali/telescope/base/plugin/Plugin;

    if-eqz v3, :cond_0

    .line 208
    iget-object v4, v3, Lcom/ali/telescope/base/plugin/Plugin;->pluginID:Ljava/lang/String;

    invoke-virtual {v4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v3, p1}, Lcom/ali/telescope/base/plugin/Plugin;->isMatchBoundType(I)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 209
    invoke-virtual {v3}, Lcom/ali/telescope/base/plugin/Plugin;->isPaused()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    :cond_2
    :goto_0
    return v1
.end method

.method private a(ILjava/lang/String;I)Z
    .locals 4

    .line 221
    iget-boolean v0, p0, Lcom/ali/telescope/internal/c/c;->c:Z

    if-nez v0, :cond_2

    const/4 v0, 0x1

    .line 222
    iput-boolean v0, p0, Lcom/ali/telescope/internal/c/c;->c:Z

    .line 223
    invoke-static {}, Lcom/ali/telescope/internal/c/b;->a()Ljava/util/Collection;

    move-result-object v1

    .line 224
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/ali/telescope/base/plugin/Plugin;

    if-eqz v2, :cond_0

    .line 225
    iget-object v3, v2, Lcom/ali/telescope/base/plugin/Plugin;->pluginID:Ljava/lang/String;

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2, p1}, Lcom/ali/telescope/base/plugin/Plugin;->isMatchBoundType(I)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 226
    invoke-virtual {v2, p1, p3}, Lcom/ali/telescope/base/plugin/Plugin;->onPause(II)V

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    const-string p1, "one pause request is already exist, may forget call resume...."

    .line 231
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const-string p2, "TelescopeContextImpl"

    invoke-static {p2, p1}, Lcom/ali/telescope/util/TelescopeLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 p1, 0x0

    return p1
.end method

.method static synthetic a(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;)Z
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/ali/telescope/internal/c/c;->a(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic a(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;I)Z
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/ali/telescope/internal/c/c;->a(ILjava/lang/String;I)Z

    move-result p0

    return p0
.end method

.method private b(ILjava/lang/String;)V
    .locals 2

    .line 309
    iget-object v0, p0, Lcom/ali/telescope/internal/c/c;->a:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-nez v0, :cond_0

    .line 311
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 312
    iget-object v1, p0, Lcom/ali/telescope/internal/c/c;->a:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    :cond_0
    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private b(Lcom/ali/telescope/base/event/Event;)V
    .locals 3

    .line 266
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 267
    sget-object v1, Lcom/ali/telescope/data/AppConfig;->appKey:Ljava/lang/String;

    const-string v2, "appKey"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    sget-object v1, Lcom/ali/telescope/data/AppConfig;->versionName:Ljava/lang/String;

    const-string v2, "versionName"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    sget-object v1, Lcom/ali/telescope/data/AppConfig;->packageName:Ljava/lang/String;

    const-string v2, "packageName"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    sget-object v1, Lcom/ali/telescope/data/AppConfig;->utdid:Ljava/lang/String;

    const-string v2, "utdid"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getIsRooted()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "isRooted"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->isEmulator()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "isEmulator"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getMobileBrand()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "mobileBrand"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 275
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getMobileModel()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "mobileModel"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getApiLevel()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "apiLevel"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 277
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getStoreTotalSize()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "storeTotalSize"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 278
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getDeviceTotalMemory()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "deviceTotalMemory"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getMemoryThreshold()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "memoryThreshold"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuModel()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cpuModel"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuBrand()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cpuBrand"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuArch()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cpuArch"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 283
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuProcessCount()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cpuProcessCount"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 284
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuFreqArray()[F

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->toString([F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cpuFreqArray"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 285
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuMaxFreq()F

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cpuMaxFreq"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 286
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getCpuMinFreq()F

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "cpuMinFreq"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 287
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getGpuMaxFreq()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "gpuMaxFreq"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 288
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getScreenWidth()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "screenWidth"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getScreenHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "screenHeight"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    invoke-static {}, Lcom/ali/telescope/data/DeviceInfoManager;->instance()Lcom/ali/telescope/data/DeviceInfoManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/telescope/data/DeviceInfoManager;->getScreenDensity()F

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "screenDensity"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    iget p1, p1, Lcom/ali/telescope/base/event/Event;->eventType:I

    const/4 v1, 0x3

    if-eq p1, v1, :cond_0

    goto :goto_1

    .line 293
    :cond_0
    iget-object p1, p0, Lcom/ali/telescope/internal/c/c;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-nez p1, :cond_1

    goto :goto_1

    .line 294
    :cond_1
    iget-object p1, p0, Lcom/ali/telescope/internal/c/c;->b:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ali/telescope/interfaces/OnAccurateBootListener;

    .line 295
    invoke-interface {v1, v0}, Lcom/ali/telescope/interfaces/OnAccurateBootListener;->OnAccurateBootFinished(Ljava/util/HashMap;)V

    goto :goto_0

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic b(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2}, Lcom/ali/telescope/internal/c/c;->a(ILjava/lang/String;)V

    return-void
.end method

.method static synthetic b(Lcom/ali/telescope/internal/c/c;Lcom/ali/telescope/base/event/Event;)V
    .locals 0

    .line 28
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/c/c;->b(Lcom/ali/telescope/base/event/Event;)V

    return-void
.end method

.method private b(ILjava/lang/String;I)Z
    .locals 3

    .line 237
    iget-boolean v0, p0, Lcom/ali/telescope/internal/c/c;->c:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 238
    iput-boolean v1, p0, Lcom/ali/telescope/internal/c/c;->c:Z

    .line 239
    invoke-static {}, Lcom/ali/telescope/internal/c/b;->a()Ljava/util/Collection;

    move-result-object v0

    .line 240
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/ali/telescope/base/plugin/Plugin;

    if-eqz v1, :cond_0

    .line 241
    iget-object v2, v1, Lcom/ali/telescope/base/plugin/Plugin;->pluginID:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1, p1}, Lcom/ali/telescope/base/plugin/Plugin;->isMatchBoundType(I)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 242
    invoke-virtual {v1, p1, p3}, Lcom/ali/telescope/base/plugin/Plugin;->onResume(II)V

    goto :goto_0

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    const-string p1, "none pause is exist..."

    .line 247
    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const-string p2, "TelescopeContextImpl"

    invoke-static {p2, p1}, Lcom/ali/telescope/util/TelescopeLog;->w(Ljava/lang/String;[Ljava/lang/Object;)V

    return v1
.end method

.method static synthetic b(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;I)Z
    .locals 0

    .line 28
    invoke-direct {p0, p1, p2, p3}, Lcom/ali/telescope/internal/c/c;->b(ILjava/lang/String;I)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public a(Lcom/ali/telescope/base/plugin/INameConverter;)V
    .locals 0

    .line 190
    iput-object p1, p0, Lcom/ali/telescope/internal/c/c;->a:Lcom/ali/telescope/base/plugin/INameConverter;

    return-void
.end method

.method public addOnAccurateBootListener(Lcom/ali/telescope/interfaces/OnAccurateBootListener;)V
    .locals 1

    .line 322
    iget-object v0, p0, Lcom/ali/telescope/internal/c/c;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public broadcastEvent(Lcom/ali/telescope/base/event/Event;)V
    .locals 2

    .line 47
    invoke-direct {p0}, Lcom/ali/telescope/internal/c/c;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 48
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/c/c;->a(Lcom/ali/telescope/base/event/Event;)V

    .line 49
    invoke-direct {p0, p1}, Lcom/ali/telescope/internal/c/c;->b(Lcom/ali/telescope/base/event/Event;)V

    goto :goto_0

    .line 51
    :cond_0
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/ali/telescope/internal/c/c$1;

    invoke-direct {v1, p0, p1}, Lcom/ali/telescope/internal/c/c$1;-><init>(Lcom/ali/telescope/internal/c/c;Lcom/ali/telescope/base/event/Event;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public getBeanReport()Lcom/ali/telescope/base/report/IBeanReport;
    .locals 1

    .line 200
    iget-object v0, p0, Lcom/ali/telescope/internal/c/c;->a:Lcom/ali/telescope/internal/report/BeanReportImpl;

    return-object v0
.end method

.method public getNameConverter()Lcom/ali/telescope/base/plugin/INameConverter;
    .locals 1

    .line 195
    iget-object v0, p0, Lcom/ali/telescope/internal/c/c;->a:Lcom/ali/telescope/base/plugin/INameConverter;

    return-object v0
.end method

.method public isMatchedPluginOnPauseState(ILjava/lang/String;)Z
    .locals 3

    .line 158
    invoke-direct {p0}, Lcom/ali/telescope/internal/c/c;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 159
    invoke-direct {p0, p1, p2}, Lcom/ali/telescope/internal/c/c;->a(ILjava/lang/String;)Z

    move-result p1

    return p1

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Z

    .line 162
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/ali/telescope/internal/c/c$6;

    invoke-direct {v2, p0, p1, p2, v0}, Lcom/ali/telescope/internal/c/c$6;-><init>(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;[Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 176
    monitor-enter p0

    :goto_0
    const/4 p1, 0x1

    .line 178
    :try_start_0
    aget-boolean p1, v0, p1

    if-nez p1, :cond_1

    .line 179
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 182
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_1
    const/4 p1, 0x0

    .line 184
    aget-boolean p1, v0, p1

    monitor-exit p0

    return p1

    .line 185
    :goto_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public registerBroadcast(ILjava/lang/String;)V
    .locals 2

    .line 63
    invoke-direct {p0}, Lcom/ali/telescope/internal/c/c;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 64
    invoke-direct {p0, p1, p2}, Lcom/ali/telescope/internal/c/c;->b(ILjava/lang/String;)V

    goto :goto_0

    .line 66
    :cond_0
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/ali/telescope/internal/c/c$2;

    invoke-direct {v1, p0, p1, p2}, Lcom/ali/telescope/internal/c/c$2;-><init>(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

.method public requestPause(ILjava/lang/String;I)Z
    .locals 9

    .line 91
    invoke-direct {p0}, Lcom/ali/telescope/internal/c/c;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 92
    invoke-direct {p0, p1, p2, p3}, Lcom/ali/telescope/internal/c/c;->a(ILjava/lang/String;I)Z

    move-result p1

    return p1

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Z

    .line 96
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v7

    new-instance v8, Lcom/ali/telescope/internal/c/c$4;

    move-object v1, v8

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/ali/telescope/internal/c/c$4;-><init>(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;I[Z)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 110
    monitor-enter p0

    :goto_0
    const/4 p1, 0x1

    .line 112
    :try_start_0
    aget-boolean p1, v0, p1

    if-nez p1, :cond_1

    .line 113
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 116
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_1
    const/4 p1, 0x0

    .line 118
    aget-boolean p1, v0, p1

    monitor-exit p0

    return p1

    .line 119
    :goto_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public requestResume(ILjava/lang/String;I)Z
    .locals 9

    .line 125
    invoke-direct {p0}, Lcom/ali/telescope/internal/c/c;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 126
    invoke-direct {p0, p1, p2, p3}, Lcom/ali/telescope/internal/c/c;->b(ILjava/lang/String;I)Z

    move-result p1

    return p1

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Z

    .line 129
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v7

    new-instance v8, Lcom/ali/telescope/internal/c/c$5;

    move-object v1, v8

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/ali/telescope/internal/c/c$5;-><init>(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;I[Z)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 143
    monitor-enter p0

    :goto_0
    const/4 p1, 0x1

    .line 145
    :try_start_0
    aget-boolean p1, v0, p1

    if-nez p1, :cond_1

    .line 146
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 149
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/InterruptedException;->printStackTrace()V

    :cond_1
    const/4 p1, 0x0

    .line 151
    aget-boolean p1, v0, p1

    monitor-exit p0

    return p1

    .line 152
    :goto_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public unregisterBroadcast(ILjava/lang/String;)V
    .locals 2

    .line 77
    invoke-direct {p0}, Lcom/ali/telescope/internal/c/c;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    invoke-direct {p0, p1, p2}, Lcom/ali/telescope/internal/c/c;->a(ILjava/lang/String;)V

    goto :goto_0

    .line 80
    :cond_0
    invoke-static {}, Lcom/ali/telescope/internal/b/a;->a()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/ali/telescope/internal/c/c$3;

    invoke-direct {v1, p0, p1, p2}, Lcom/ali/telescope/internal/c/c$3;-><init>(Lcom/ali/telescope/internal/c/c;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void
.end method

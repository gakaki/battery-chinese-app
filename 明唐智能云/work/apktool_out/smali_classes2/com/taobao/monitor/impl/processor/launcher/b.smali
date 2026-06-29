.class public Lcom/taobao/monitor/impl/processor/launcher/b;
.super Lcom/taobao/monitor/impl/processor/a;
.source "LauncherProcessor.java"

# interfaces
.implements Lcom/taobao/monitor/impl/data/h;
.implements Lcom/taobao/monitor/impl/processor/pageload/e$a;
.implements Lcom/taobao/monitor/impl/trace/b$a;
.implements Lcom/taobao/monitor/impl/trace/d$a;
.implements Lcom/taobao/monitor/impl/trace/e$a;
.implements Lcom/taobao/monitor/impl/trace/f$a;
.implements Lcom/taobao/monitor/impl/trace/i$a;
.implements Lcom/taobao/monitor/impl/trace/k;
.implements Lcom/taobao/monitor/impl/trace/m$a;
.implements Lcom/taobao/monitor/impl/trace/n$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/taobao/monitor/impl/processor/a;",
        "Lcom/taobao/monitor/impl/data/h<",
        "Landroid/app/Activity;",
        ">;",
        "Lcom/taobao/monitor/impl/processor/pageload/e$a;",
        "Lcom/taobao/monitor/impl/trace/b$a;",
        "Lcom/taobao/monitor/impl/trace/d$a;",
        "Lcom/taobao/monitor/impl/trace/e$a;",
        "Lcom/taobao/monitor/impl/trace/f$a;",
        "Lcom/taobao/monitor/impl/trace/i$a;",
        "Lcom/taobao/monitor/impl/trace/k;",
        "Lcom/taobao/monitor/impl/trace/m$a;",
        "Lcom/taobao/monitor/impl/trace/n$a;"
    }
.end annotation


# static fields
.field public static volatile c:Ljava/lang/String; = "COLD"

.field public static isBackgroundLaunch:Z = false


# instance fields
.field private a:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private a:Lcom/taobao/monitor/procedure/IProcedure;

.field b:Lcom/taobao/application/common/IAppLaunchListener;

.field private b:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private c:I

.field private c:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private c:[J

.field private d:Landroid/app/Activity;

.field private d:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private d:Ljava/lang/String;

.field private e:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private e:Ljava/lang/String;

.field private f:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private f:Ljava/lang/String;

.field private g:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private h:Lcom/taobao/monitor/impl/trace/IDispatcher;

.field private i:J

.field private i:Z

.field private l:I

.field private n:I

.field private o:I

.field private o:Z

.field private p:I

.field private q:I

.field private r:I

.field private r:Z

.field private s:I

.field private s:Z

.field private t:I

.field private t:Z

.field private u:I

.field private u:Z

.field private volatile v:Z


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    .line 125
    invoke-direct {p0, v0}, Lcom/taobao/monitor/impl/processor/a;-><init>(Z)V

    const/4 v1, 0x0

    .line 81
    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Landroid/app/Activity;

    .line 93
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/util/List;

    .line 94
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Ljava/util/List;

    .line 95
    iput v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:I

    .line 96
    iput v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->l:I

    .line 100
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->u:Z

    .line 104
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Ljava/util/HashMap;

    .line 106
    sget-object v1, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/lang/String;

    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->f:Ljava/lang/String;

    .line 108
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->v:Z

    .line 110
    invoke-static {}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/impl/b;

    move-result-object v1

    invoke-virtual {v1}, Lcom/taobao/application/common/impl/b;->a()Lcom/taobao/application/common/IAppLaunchListener;

    move-result-object v1

    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Lcom/taobao/application/common/IAppLaunchListener;

    const/4 v1, 0x1

    .line 306
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->o:Z

    .line 336
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->r:Z

    .line 368
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->s:Z

    .line 401
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->t:Z

    .line 431
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->i:Z

    return-void
.end method

.method private a()I
    .locals 2

    .line 357
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->f:Ljava/lang/String;

    const-string v1, "COLD"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private p()V
    .locals 5

    .line 181
    sget-object v0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/lang/String;

    const-string v1, "COLD"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-wide v0, Lcom/taobao/monitor/impl/data/GlobalStats;->launchStartTime:J

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v0

    :goto_0
    iput-wide v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->i:J

    .line 182
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "errorCode"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 183
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v1, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/lang/String;

    const-string v2, "launchType"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 184
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-boolean v1, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstInstall:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isFirstInstall"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 185
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-boolean v1, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstLaunch:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "isFirstLaunch"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 186
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v1, Lcom/taobao/monitor/impl/data/GlobalStats;->installType:Ljava/lang/String;

    const-string v2, "installType"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 187
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-object v1, Lcom/taobao/monitor/impl/data/GlobalStats;->oppoCPUResource:Ljava/lang/String;

    const-string v2, "oppoCPUResource"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 188
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v1, "leaveType"

    const-string v2, "other"

    invoke-interface {v0, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 189
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-wide v1, Lcom/taobao/monitor/impl/data/GlobalStats;->lastProcessStartTime:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "lastProcessStartTime"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 190
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-wide v1, Lcom/taobao/monitor/impl/data/GlobalStats;->launchStartTime:J

    sget-wide v3, Lcom/taobao/monitor/impl/data/GlobalStats;->processStartTime:J

    sub-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "systemInitDuration"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 191
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-wide v1, Lcom/taobao/monitor/impl/data/GlobalStats;->processStartTime:J

    const-string v3, "processStartTime"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 192
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-wide v1, Lcom/taobao/monitor/impl/data/GlobalStats;->launchStartTime:J

    const-string v3, "launchStartTime"

    invoke-interface {v0, v3, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method private q()V
    .locals 4

    .line 518
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->v:Z

    if-nez v0, :cond_0

    .line 519
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Lcom/taobao/application/common/IAppLaunchListener;

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->f:Ljava/lang/String;

    const-string v2, "COLD"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    const/4 v3, 0x4

    invoke-interface {v0, v1, v3}, Lcom/taobao/application/common/IAppLaunchListener;->onLaunchChanged(II)V

    .line 520
    iput-boolean v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->v:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public a(Landroid/app/Activity;FJ)V
    .locals 1

    .line 362
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Landroid/app/Activity;

    if-ne p1, v0, :cond_0

    .line 363
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    const-string v0, "onRenderPercent"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 364
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "drawPercentTime"

    invoke-interface {p1, p3, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    :cond_0
    return-void
.end method

.method public a(Landroid/app/Activity;IIJ)V
    .locals 3

    .line 372
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->s:Z

    if-nez v0, :cond_0

    return-void

    .line 375
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Landroid/app/Activity;

    if-ne p1, v0, :cond_1

    const/4 p1, 0x2

    if-ne p2, p1, :cond_1

    .line 377
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "errorCode"

    invoke-interface {p2, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 378
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->i:J

    sub-long v1, p4, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "interactiveDuration"

    invoke-interface {p2, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 379
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->i:J

    sub-long v1, p4, v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "launchDuration"

    invoke-interface {p2, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 380
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getInstance()Lcom/ali/alihadeviceevaluator/AliHAHardware;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getOutlineInfo()Lcom/ali/alihadeviceevaluator/AliHAHardware$OutlineInfo;

    move-result-object v1

    iget v1, v1, Lcom/ali/alihadeviceevaluator/AliHAHardware$OutlineInfo;->deviceLevel:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "deviceLevel"

    invoke-interface {p2, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 381
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getInstance()Lcom/ali/alihadeviceevaluator/AliHAHardware;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getOutlineInfo()Lcom/ali/alihadeviceevaluator/AliHAHardware$OutlineInfo;

    move-result-object v1

    iget v1, v1, Lcom/ali/alihadeviceevaluator/AliHAHardware$OutlineInfo;->runtimeLevel:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "runtimeLevel"

    invoke-interface {p2, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 382
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getInstance()Lcom/ali/alihadeviceevaluator/AliHAHardware;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getCpuInfo()Lcom/ali/alihadeviceevaluator/AliHAHardware$CPUInfo;

    move-result-object v1

    iget v1, v1, Lcom/ali/alihadeviceevaluator/AliHAHardware$CPUInfo;->cpuUsageOfDevcie:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const-string v2, "cpuUsageOfDevcie"

    invoke-interface {p2, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 383
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getInstance()Lcom/ali/alihadeviceevaluator/AliHAHardware;

    move-result-object v1

    invoke-virtual {v1}, Lcom/ali/alihadeviceevaluator/AliHAHardware;->getMemoryInfo()Lcom/ali/alihadeviceevaluator/AliHAHardware$MemoryInfo;

    move-result-object v1

    iget v1, v1, Lcom/ali/alihadeviceevaluator/AliHAHardware$MemoryInfo;->runtimeLevel:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "memoryRuntimeLevel"

    invoke-interface {p2, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 384
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const-string v1, "usableChangeType"

    invoke-interface {p2, v1, p3}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 386
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "interactiveTime"

    invoke-interface {p2, p3, p4, p5}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 388
    new-instance p2, Lcom/ali/ha/fulltrace/event/LauncherUsableEvent;

    invoke-direct {p2}, Lcom/ali/ha/fulltrace/event/LauncherUsableEvent;-><init>()V

    .line 389
    iget-wide v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->i:J

    sub-long/2addr p4, v1

    long-to-float p3, p4

    iput p3, p2, Lcom/ali/ha/fulltrace/event/UsableEvent;->duration:F

    .line 390
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p3

    invoke-virtual {p3, p2}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    .line 393
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Lcom/taobao/application/common/IAppLaunchListener;

    invoke-direct {p0}, Lcom/taobao/monitor/impl/processor/launcher/b;->a()I

    move-result p3

    invoke-interface {p2, p3, p1}, Lcom/taobao/application/common/IAppLaunchListener;->onLaunchChanged(II)V

    .line 395
    invoke-direct {p0}, Lcom/taobao/monitor/impl/processor/launcher/b;->q()V

    .line 397
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->s:Z

    :cond_1
    return-void
.end method

.method public a(Landroid/app/Activity;IJ)V
    .locals 2

    .line 405
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->t:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    .line 410
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->e:Ljava/lang/String;

    invoke-static {v1}, Lcom/taobao/monitor/impl/processor/launcher/PageList;->inBlackList(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 411
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 412
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->e:Ljava/lang/String;

    iput-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    .line 417
    :cond_1
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Landroid/app/Activity;

    if-ne p1, v1, :cond_2

    if-ne p2, v0, :cond_2

    .line 420
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->i:J

    sub-long v0, p3, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string v0, "displayDuration"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 421
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "displayedTime"

    invoke-interface {p1, p2, p3, p4}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 423
    new-instance p1, Lcom/ali/ha/fulltrace/event/DisplayedEvent;

    invoke-direct {p1}, Lcom/ali/ha/fulltrace/event/DisplayedEvent;-><init>()V

    .line 424
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    .line 426
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Lcom/taobao/application/common/IAppLaunchListener;

    invoke-direct {p0}, Lcom/taobao/monitor/impl/processor/launcher/b;->a()I

    move-result p2

    const/4 p3, 0x1

    invoke-interface {p1, p2, p3}, Lcom/taobao/application/common/IAppLaunchListener;->onLaunchChanged(II)V

    const/4 p1, 0x0

    .line 427
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->t:Z

    :cond_2
    return-void
.end method

.method public a(Landroid/app/Activity;J)V
    .locals 2

    .line 254
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 255
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {v0, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->b(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "pageName"

    invoke-virtual {v0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "onActivityStarted"

    invoke-interface {p1, p2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/os/Bundle;J)V
    .locals 4

    .line 197
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->b(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p2

    .line 198
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->e:Ljava/lang/String;

    .line 200
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->u:Z

    if-nez v0, :cond_2

    .line 201
    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Landroid/app/Activity;

    .line 202
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/launcher/b;->n()V

    .line 204
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "systemRecovery"

    invoke-interface {v0, v2, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 205
    sget-object v0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/lang/String;

    const-string v1, "COLD"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 207
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->e:Ljava/lang/String;

    sget-object v3, Lcom/taobao/monitor/impl/data/GlobalStats;->lastTopActivity:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 209
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->e:Ljava/lang/String;

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    .line 210
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 214
    :cond_0
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 216
    invoke-virtual {p1}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    move-result-object p1

    .line 217
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 218
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "schemaUrl"

    invoke-interface {v0, v2, p1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 219
    new-instance v0, Lcom/ali/ha/fulltrace/event/OpenAppFromURL;

    invoke-direct {v0}, Lcom/ali/ha/fulltrace/event/OpenAppFromURL;-><init>()V

    .line 220
    iput-object p1, v0, Lcom/ali/ha/fulltrace/event/OpenAppFromURL;->url:Ljava/lang/String;

    .line 221
    iput-wide p3, v0, Lcom/ali/ha/fulltrace/event/OpenAppFromURL;->time:J

    .line 222
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    .line 225
    :cond_1
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "firstPageName"

    invoke-interface {p1, v0, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 226
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "firstPageCreateTime"

    invoke-interface {p1, v0, p3, p4}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 228
    sget-object p1, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/lang/String;

    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->f:Ljava/lang/String;

    const-string p1, "HOT"

    .line 229
    sput-object p1, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/lang/String;

    .line 230
    iput-boolean v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->u:Z

    .line 233
    :cond_2
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0xa

    if-ge p1, v0, :cond_3

    .line 235
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 236
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 240
    :cond_3
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 241
    invoke-static {}, Lcom/taobao/monitor/impl/processor/launcher/PageList;->isWhiteListEmpty()Z

    move-result p1

    if-nez p1, :cond_4

    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->e:Ljava/lang/String;

    invoke-static {p1}, Lcom/taobao/monitor/impl/processor/launcher/PageList;->inWhiteList(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 242
    :cond_4
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->e:Ljava/lang/String;

    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    .line 246
    :cond_5
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 247
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const-string p4, "timestamp"

    invoke-virtual {p1, p4, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p3, "pageName"

    .line 248
    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onActivityCreated"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/view/KeyEvent;J)V
    .locals 3

    .line 526
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/taobao/monitor/impl/processor/launcher/PageList;->inBlackList(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 530
    :cond_0
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Landroid/app/Activity;

    if-ne p1, v0, :cond_4

    .line 531
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    .line 532
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    if-nez v0, :cond_4

    const/4 v0, 0x4

    const/4 v2, 0x3

    if-eq v1, v0, :cond_1

    if-ne v1, v2, :cond_4

    .line 536
    :cond_1
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 537
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    :cond_2
    const-string p1, "leaveType"

    if-ne v1, v2, :cond_3

    .line 541
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v1, "home"

    invoke-interface {v0, p1, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    goto :goto_0

    .line 543
    :cond_3
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v1, "back"

    invoke-interface {v0, p1, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 546
    :goto_0
    new-instance p1, Ljava/util/HashMap;

    const/4 v0, 0x2

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 547
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    const-string p4, "timestamp"

    invoke-virtual {p1, p4, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 548
    invoke-virtual {p2}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p2

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const-string p3, "key"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 549
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "keyEvent"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    :cond_4
    return-void
.end method

.method public a(Landroid/app/Activity;Landroid/view/MotionEvent;J)V
    .locals 2

    .line 311
    iget-boolean p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->o:Z

    if-eqz p2, :cond_2

    .line 313
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/taobao/monitor/impl/processor/launcher/PageList;->inBlackList(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    return-void

    .line 317
    :cond_0
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 318
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->a(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    .line 321
    :cond_1
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Landroid/app/Activity;

    if-ne p1, p2, :cond_2

    .line 323
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "firstInteractiveTime"

    invoke-interface {p1, p2, p3, p4}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 324
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->i:J

    sub-long/2addr p3, v0

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "firstInteractiveDuration"

    invoke-interface {p1, p3, p2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 325
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "leaveType"

    const-string p3, "touch"

    invoke-interface {p1, p2, p3}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 326
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    const-string p4, "errorCode"

    invoke-interface {p1, p4, p3}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 328
    new-instance p1, Lcom/ali/ha/fulltrace/event/FirstInteractionEvent;

    invoke-direct {p1}, Lcom/ali/ha/fulltrace/event/FirstInteractionEvent;-><init>()V

    .line 329
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p3

    invoke-virtual {p3, p1}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    .line 331
    iput-boolean p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->o:Z

    :cond_2
    return-void
.end method

.method public a(Landroid/app/Activity;Landroidx/fragment/app/Fragment;Ljava/lang/String;J)V
    .locals 1

    if-nez p2, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    return-void

    .line 586
    :cond_1
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Landroid/app/Activity;

    if-eq p1, v0, :cond_2

    return-void

    .line 588
    :cond_2
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    .line 589
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 591
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Ljava/util/HashMap;

    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    if-nez p2, :cond_3

    const/4 p2, 0x0

    .line 593
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    goto :goto_0

    .line 595
    :cond_3
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    add-int/lit8 p2, p2, 0x1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 597
    :goto_0
    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Ljava/util/HashMap;

    invoke-virtual {p3, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 598
    iget-object p3, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, p1, p4, p5}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;FJ)V
    .locals 0

    .line 60
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Landroid/app/Activity;FJ)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;IIJ)V
    .locals 0

    .line 60
    check-cast p1, Landroid/app/Activity;

    invoke-virtual/range {p0 .. p5}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Landroid/app/Activity;IIJ)V

    return-void
.end method

.method public bridge synthetic a(Ljava/lang/Object;IJ)V
    .locals 0

    .line 60
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Landroid/app/Activity;IJ)V

    return-void
.end method

.method public synthetic a(Ljava/lang/Object;J)V
    .locals 0

    .line 60
    check-cast p1, Landroid/app/Activity;

    invoke-virtual {p0, p1, p2, p3}, Lcom/taobao/monitor/impl/processor/launcher/b;->f(Landroid/app/Activity;J)V

    return-void
.end method

.method public b(I)V
    .locals 2

    .line 492
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0xc8

    if-ge v0, v1, :cond_0

    .line 493
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Ljava/util/List;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public b(Landroid/app/Activity;J)V
    .locals 2

    .line 262
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 263
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {v0, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->b(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "pageName"

    invoke-virtual {v0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "onActivityResumed"

    invoke-interface {p1, p2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public c(I)V
    .locals 1

    .line 499
    iget v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:I

    return-void
.end method

.method public c(IJ)V
    .locals 1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 510
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1, v0}, Ljava/util/HashMap;-><init>(I)V

    .line 511
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {p1, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 512
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "foreground2Background"

    invoke-interface {p2, p3, p1}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 513
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/launcher/b;->o()V

    :cond_0
    return-void
.end method

.method public c(Landroid/app/Activity;J)V
    .locals 2

    .line 270
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 271
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {v0, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->b(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "pageName"

    invoke-virtual {v0, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 273
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p2, "onActivityPaused"

    invoke-interface {p1, p2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.method public d(I)V
    .locals 2

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 557
    iget p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->n:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->n:I

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 559
    iget p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->o:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->o:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 561
    iget p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->p:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->p:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne p1, v1, :cond_3

    .line 563
    iget p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->q:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->q:I

    :cond_3
    :goto_0
    return-void
.end method

.method public d(Landroid/app/Activity;J)V
    .locals 2

    .line 278
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 279
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {v0, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 280
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->b(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "pageName"

    invoke-virtual {v0, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onActivityStopped"

    invoke-interface {p2, p3, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 282
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Landroid/app/Activity;

    if-ne p1, p2, :cond_0

    .line 283
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/launcher/b;->o()V

    :cond_0
    return-void
.end method

.method public e(I)V
    .locals 2

    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 570
    iget p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->r:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->r:I

    goto :goto_0

    :cond_0
    if-ne p1, v0, :cond_1

    .line 572
    iget p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->s:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->s:I

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 574
    iget p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->t:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->t:I

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne p1, v1, :cond_3

    .line 576
    iget p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->u:I

    add-int/2addr p1, v0

    iput p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->u:I

    :cond_3
    :goto_0
    return-void
.end method

.method public e(Landroid/app/Activity;J)V
    .locals 2

    .line 289
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 290
    invoke-static {p2, p3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const-string p3, "timestamp"

    invoke-virtual {v0, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    invoke-static {p1}, Lcom/taobao/monitor/impl/util/a;->b(Landroid/app/Activity;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "pageName"

    invoke-virtual {v0, p3, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string p3, "onActivityDestroyed"

    invoke-interface {p2, p3, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 293
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Landroid/app/Activity;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    .line 294
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->r:Z

    .line 295
    invoke-virtual {p0}, Lcom/taobao/monitor/impl/processor/launcher/b;->o()V

    :cond_0
    return-void
.end method

.method public f(Landroid/app/Activity;J)V
    .locals 2

    .line 341
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->r:Z

    if-eqz v0, :cond_0

    .line 342
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Landroid/app/Activity;

    if-ne p1, v0, :cond_0

    .line 344
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-wide v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->i:J

    sub-long v0, p2, v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "appInitDuration"

    invoke-interface {p1, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 345
    iget-object p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "renderStartTime"

    invoke-interface {p1, v0, p2, p3}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 347
    new-instance p1, Lcom/ali/ha/fulltrace/event/FirstDrawEvent;

    invoke-direct {p1}, Lcom/ali/ha/fulltrace/event/FirstDrawEvent;-><init>()V

    .line 348
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    const/4 p1, 0x0

    .line 350
    iput-boolean p1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->r:Z

    .line 351
    iget-object p2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Lcom/taobao/application/common/IAppLaunchListener;

    invoke-direct {p0}, Lcom/taobao/monitor/impl/processor/launcher/b;->a()I

    move-result p3

    invoke-interface {p2, p3, p1}, Lcom/taobao/application/common/IAppLaunchListener;->onLaunchChanged(II)V

    :cond_0
    return-void
.end method

.method public gc()V
    .locals 1

    .line 504
    iget v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->l:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->l:I

    return-void
.end method

.method protected n()V
    .locals 5

    .line 130
    invoke-super {p0}, Lcom/taobao/monitor/impl/processor/a;->n()V

    .line 132
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:[J

    .line 133
    new-instance v0, Lcom/taobao/application/common/data/c;

    invoke-direct {v0}, Lcom/taobao/application/common/data/c;-><init>()V

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->f:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/taobao/application/common/data/c;->a(Ljava/lang/String;)V

    .line 135
    sget-object v0, Lcom/taobao/monitor/procedure/ProcedureManagerProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureManagerProxy;

    invoke-virtual {v0}, Lcom/taobao/monitor/procedure/ProcedureManagerProxy;->getLauncherProcedure()Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 136
    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->isAlive()Z

    move-result v0

    if-nez v0, :cond_1

    .line 137
    :cond_0
    new-instance v0, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    invoke-direct {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;-><init>()V

    .line 138
    invoke-virtual {v0, v1}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setIndependent(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    const/4 v2, 0x1

    .line 139
    invoke-virtual {v0, v2}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setUpload(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 140
    invoke-virtual {v0, v2}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParentNeedStats(Z)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    const/4 v2, 0x0

    .line 141
    invoke-virtual {v0, v2}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->setParent(Lcom/taobao/monitor/procedure/IProcedure;)Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;

    move-result-object v0

    .line 142
    invoke-virtual {v0}, Lcom/taobao/monitor/procedure/ProcedureConfig$Builder;->build()Lcom/taobao/monitor/procedure/ProcedureConfig;

    move-result-object v0

    .line 144
    sget-object v2, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->PROXY:Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;

    const-string v3, "/startup"

    invoke-static {v3}, Lcom/taobao/monitor/impl/util/TopicUtils;->getFullTopic(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Lcom/taobao/monitor/procedure/ProcedureFactoryProxy;->createProcedure(Ljava/lang/String;Lcom/taobao/monitor/procedure/ProcedureConfig;)Lcom/taobao/monitor/procedure/IProcedure;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    .line 145
    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->begin()Lcom/taobao/monitor/procedure/IProcedure;

    .line 146
    invoke-static {}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->instance()Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;

    move-result-object v0

    iget-object v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-virtual {v0, v2}, Lcom/taobao/monitor/impl/processor/pageload/ProcedureManagerSetter;->setCurrentLauncherProcedure(Lcom/taobao/monitor/procedure/IProcedure;)V

    .line 149
    :cond_1
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v2

    .line 150
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v4, "procedureStartTime"

    invoke-interface {v0, v4, v2, v3}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    const-string v0, "ACTIVITY_EVENT_DISPATCHER"

    .line 152
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_LOW_MEMORY_DISPATCHER"

    .line 153
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "ACTIVITY_USABLE_VISIBLE_DISPATCHER"

    .line 154
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->e:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "ACTIVITY_FPS_DISPATCHER"

    .line 155
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_GC_DISPATCHER"

    .line 156
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "APPLICATION_BACKGROUND_CHANGED_DISPATCHER"

    .line 157
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->f:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "NETWORK_STAGE_DISPATCHER"

    .line 158
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->g:Lcom/taobao/monitor/impl/trace/IDispatcher;

    const-string v0, "IMAGE_STAGE_DISPATCHER"

    .line 159
    invoke-virtual {p0, v0}, Lcom/taobao/monitor/impl/processor/launcher/b;->a(Ljava/lang/String;)Lcom/taobao/monitor/impl/trace/IDispatcher;

    move-result-object v0

    iput-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->h:Lcom/taobao/monitor/impl/trace/IDispatcher;

    .line 161
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 162
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 163
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 164
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 165
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->e:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 166
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->f:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 167
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->g:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 168
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->h:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->addListener(Ljava/lang/Object;)V

    .line 169
    sget-object v0, Lcom/taobao/monitor/impl/trace/j;->b:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {v0, p0}, Lcom/taobao/monitor/impl/trace/j;->addListener(Ljava/lang/Object;)V

    .line 171
    invoke-direct {p0}, Lcom/taobao/monitor/impl/processor/launcher/b;->p()V

    .line 172
    new-instance v0, Lcom/ali/ha/fulltrace/event/StartUpBeginEvent;

    invoke-direct {v0}, Lcom/ali/ha/fulltrace/event/StartUpBeginEvent;-><init>()V

    .line 173
    sget-boolean v2, Lcom/taobao/monitor/impl/data/GlobalStats;->isFirstInstall:Z

    iput-boolean v2, v0, Lcom/ali/ha/fulltrace/event/StartUpBeginEvent;->firstInstall:Z

    .line 174
    sget-object v2, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/lang/String;

    iput-object v2, v0, Lcom/ali/ha/fulltrace/event/StartUpBeginEvent;->launchType:Ljava/lang/String;

    .line 175
    sget-boolean v2, Lcom/taobao/monitor/impl/processor/launcher/b;->isBackgroundLaunch:Z

    iput-boolean v2, v0, Lcom/ali/ha/fulltrace/event/StartUpBeginEvent;->isBackgroundLaunch:Z

    .line 176
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    .line 177
    sput-boolean v1, Lcom/taobao/monitor/impl/processor/launcher/b;->isBackgroundLaunch:Z

    return-void
.end method

.method protected o()V
    .locals 9

    .line 435
    iget-boolean v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->i:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    .line 436
    iput-boolean v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->i:Z

    .line 438
    invoke-direct {p0}, Lcom/taobao/monitor/impl/processor/launcher/b;->q()V

    .line 440
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 441
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    .line 442
    iget-object v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    add-int/2addr v1, v0

    invoke-virtual {v2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 443
    iget-object v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v3, "currentPageName"

    invoke-interface {v2, v3, v1}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 444
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Ljava/lang/String;

    const-string v3, "fullPageName"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 446
    :cond_0
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "linkPageName"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 447
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 449
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    sget-boolean v2, Lcom/taobao/monitor/impl/data/GlobalStats;->hasSplash:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-string v3, "hasSplash"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addProperty(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 450
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->l:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "gcCount"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 451
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget-object v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Ljava/util/List;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "fps"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 452
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "jankCount"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 454
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->n:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "image"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 455
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->n:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "imageOnRequest"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 456
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->o:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "imageSuccessCount"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 457
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->p:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "imageFailedCount"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 458
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->q:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "imageCanceledCount"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 459
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->r:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "network"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 460
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->r:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "networkOnRequest"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 461
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->s:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "networkSuccessCount"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 462
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->t:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "networkFailedCount"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 463
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    iget v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->u:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "networkCanceledCount"

    invoke-interface {v1, v3, v2}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 465
    invoke-static {}, Lcom/taobao/monitor/impl/data/f/a;->a()[J

    move-result-object v1

    .line 466
    iget-object v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const/4 v3, 0x0

    aget-wide v4, v1, v3

    iget-object v6, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:[J

    aget-wide v7, v6, v3

    sub-long/2addr v4, v7

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    const-string v5, "totalRx"

    invoke-interface {v2, v5, v4}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 467
    iget-object v2, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    aget-wide v4, v1, v0

    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:[J

    aget-wide v0, v1, v0

    sub-long/2addr v4, v0

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-string v1, "totalTx"

    invoke-interface {v2, v1, v0}, Lcom/taobao/monitor/procedure/IProcedure;->addStatistic(Ljava/lang/String;Ljava/lang/Object;)Lcom/taobao/monitor/procedure/IProcedure;

    .line 469
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    const-string v4, "procedureEndTime"

    invoke-interface {v0, v4, v1, v2}, Lcom/taobao/monitor/procedure/IProcedure;->stage(Ljava/lang/String;J)Lcom/taobao/monitor/procedure/IProcedure;

    .line 470
    sput-boolean v3, Lcom/taobao/monitor/impl/data/GlobalStats;->hasSplash:Z

    .line 472
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->f:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 473
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->b:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 474
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->d:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 475
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->c:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 476
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 477
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->e:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 478
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->h:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 479
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->g:Lcom/taobao/monitor/impl/trace/IDispatcher;

    invoke-interface {v0, p0}, Lcom/taobao/monitor/impl/trace/IDispatcher;->removeListener(Ljava/lang/Object;)V

    .line 480
    sget-object v0, Lcom/taobao/monitor/impl/trace/j;->b:Lcom/taobao/monitor/impl/trace/j;

    invoke-virtual {v0, p0}, Lcom/taobao/monitor/impl/trace/j;->removeListener(Ljava/lang/Object;)V

    .line 481
    iget-object v0, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    invoke-interface {v0}, Lcom/taobao/monitor/procedure/IProcedure;->end()Lcom/taobao/monitor/procedure/IProcedure;

    .line 483
    new-instance v0, Lcom/ali/ha/fulltrace/event/StartUpEndEvent;

    invoke-direct {v0}, Lcom/ali/ha/fulltrace/event/StartUpEndEvent;-><init>()V

    .line 484
    invoke-static {}, Lcom/ali/ha/fulltrace/dump/DumpManager;->getInstance()Lcom/ali/ha/fulltrace/dump/DumpManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/ali/ha/fulltrace/dump/DumpManager;->append(Lcom/ali/ha/fulltrace/IReportEvent;)V

    .line 486
    invoke-super {p0}, Lcom/taobao/monitor/impl/processor/a;->o()V

    :cond_1
    return-void
.end method

.method public onLowMemory()V
    .locals 3

    .line 301
    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    .line 302
    invoke-static {}, Lcom/taobao/monitor/impl/util/TimeUtils;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const-string v2, "timestamp"

    invoke-virtual {v0, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    iget-object v1, p0, Lcom/taobao/monitor/impl/processor/launcher/b;->a:Lcom/taobao/monitor/procedure/IProcedure;

    const-string v2, "onLowMemory"

    invoke-interface {v1, v2, v0}, Lcom/taobao/monitor/procedure/IProcedure;->event(Ljava/lang/String;Ljava/util/Map;)Lcom/taobao/monitor/procedure/IProcedure;

    return-void
.end method

.class public Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics;
.super Ljava/lang/Object;
.source "OnlineStatistics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics$InstanceCreater;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics$1;)V
    .locals 0

    .line 15
    invoke-direct {p0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics;-><init>()V

    return-void
.end method

.method public static getInstance()Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics;
    .locals 1

    .line 28
    invoke-static {}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics$InstanceCreater;->access$100()Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineStatistics;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public OnActivityLoad(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 63
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;-><init>()V

    .line 64
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->dimensionValues:Ljava/util/Map;

    .line 65
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    .line 66
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->time:J

    .line 68
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public OnAnr(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 119
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineAnr;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineAnr;-><init>()V

    .line 120
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineAnr;->dimensionValues:Ljava/util/Map;

    .line 121
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineAnr;->measureValues:Ljava/util/Map;

    .line 122
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineAnr;->time:J

    .line 124
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public OnBitmapStatic(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 73
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBitmapStatic;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBitmapStatic;-><init>()V

    .line 74
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBitmapStatic;->dimensionValues:Ljava/util/Map;

    .line 75
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBitmapStatic;->measureValues:Ljava/util/Map;

    .line 76
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBitmapStatic;->time:J

    .line 78
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public OnBlockOrCloseGuard(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 53
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;-><init>()V

    .line 54
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;->dimensionValues:Ljava/util/Map;

    .line 55
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;->measureValues:Ljava/util/Map;

    .line 56
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBlockOrCloseGuard;->time:J

    .line 58
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public OnBootFinish(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 33
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBootFinish;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBootFinish;-><init>()V

    .line 34
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBootFinish;->dimensionValues:Ljava/util/Map;

    .line 35
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBootFinish;->measureValues:Ljava/util/Map;

    .line 36
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBootFinish;->time:J

    .line 38
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public OnBootPerfmance(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 149
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBootPerformance;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBootPerformance;-><init>()V

    .line 150
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBootPerformance;->dimensionValues:Ljava/util/Map;

    .line 151
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBootPerformance;->measureValues:Ljava/util/Map;

    .line 152
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineBootPerformance;->time:J

    .line 154
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public OnCleanerStatic(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 81
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineCleanerStatic;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineCleanerStatic;-><init>()V

    .line 82
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineCleanerStatic;->dimensionValues:Ljava/util/Map;

    .line 83
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineCleanerStatic;->measureValues:Ljava/util/Map;

    .line 84
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineCleanerStatic;->time:J

    .line 86
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public OnGotoSleep(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 91
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineGotoSleep;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineGotoSleep;-><init>()V

    .line 92
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineGotoSleep;->dimensionValues:Ljava/util/Map;

    .line 93
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineGotoSleep;->measureValues:Ljava/util/Map;

    .line 94
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineGotoSleep;->time:J

    .line 96
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public OnMemoryLeak(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 43
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryLeak;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryLeak;-><init>()V

    .line 44
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryLeak;->dimensionValues:Ljava/util/Map;

    .line 45
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryLeak;->measureValues:Ljava/util/Map;

    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryLeak;->time:J

    .line 48
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public OnMemoryProblem(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 109
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryProblem;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryProblem;-><init>()V

    .line 110
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryProblem;->dimensionValues:Ljava/util/Map;

    .line 111
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryProblem;->measureValues:Ljava/util/Map;

    .line 112
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineMemoryProblem;->time:J

    .line 114
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public OnThreadIoTimes(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 99
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;-><init>()V

    .line 100
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->dimensionValues:Ljava/util/Map;

    .line 101
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->measureValues:Ljava/util/Map;

    .line 102
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadIoTimes;->time:J

    .line 104
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public OnThreadPoolProblem(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 129
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadPoolProblem;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadPoolProblem;-><init>()V

    .line 130
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadPoolProblem;->dimensionValues:Ljava/util/Map;

    .line 131
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadPoolProblem;->measureValues:Ljava/util/Map;

    .line 132
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineThreadPoolProblem;->time:J

    .line 134
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

.method public WhiteScreen(Ljava/util/Map;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;)V"
        }
    .end annotation

    .line 139
    new-instance v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineWhiteScreen;

    invoke-direct {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineWhiteScreen;-><init>()V

    .line 140
    iput-object p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineWhiteScreen;->dimensionValues:Ljava/util/Map;

    .line 141
    iput-object p2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineWhiteScreen;->measureValues:Ljava/util/Map;

    .line 142
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineWhiteScreen;->time:J

    .line 144
    invoke-static {}, Lcom/ali/telescope/internal/report/ReportManager;->getInstance()Lcom/ali/telescope/internal/report/ReportManager;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/ali/telescope/internal/report/ReportManager;->append(Lcom/ali/telescope/base/report/IReportBean;)V

    return-void
.end method

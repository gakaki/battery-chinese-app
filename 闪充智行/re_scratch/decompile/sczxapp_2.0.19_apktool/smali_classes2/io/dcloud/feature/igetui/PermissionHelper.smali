.class public Lio/dcloud/feature/igetui/PermissionHelper;
.super Ljava/lang/Object;
.source "PermissionHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;,
        Lio/dcloud/feature/igetui/PermissionHelper$IPermissionCheckCallback;
    }
.end annotation


# static fields
.field private static instance:Lio/dcloud/feature/igetui/PermissionHelper;


# instance fields
.field lastPermissionCheckResult:Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    new-instance v0, Lio/dcloud/feature/igetui/PermissionHelper;

    invoke-direct {v0}, Lio/dcloud/feature/igetui/PermissionHelper;-><init>()V

    sput-object v0, Lio/dcloud/feature/igetui/PermissionHelper;->instance:Lio/dcloud/feature/igetui/PermissionHelper;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 35
    new-instance v0, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;

    invoke-direct {v0}, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/igetui/PermissionHelper;->lastPermissionCheckResult:Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;

    return-void
.end method

.method public static getInstance()Lio/dcloud/feature/igetui/PermissionHelper;
    .locals 1

    .line 25
    sget-object v0, Lio/dcloud/feature/igetui/PermissionHelper;->instance:Lio/dcloud/feature/igetui/PermissionHelper;

    return-object v0
.end method


# virtual methods
.method public doPermissionCheck(Lio/dcloud/feature/igetui/PermissionHelper$IPermissionCheckCallback;)V
    .locals 1

    if-eqz p1, :cond_0

    .line 100
    iget-object v0, p0, Lio/dcloud/feature/igetui/PermissionHelper;->lastPermissionCheckResult:Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;

    invoke-virtual {p1, v0}, Lio/dcloud/feature/igetui/PermissionHelper$IPermissionCheckCallback;->callDone(Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V

    :cond_0
    return-void
.end method

.method public declared-synchronized updatePermissionInfo(Ljava/lang/String;)V
    .locals 4

    monitor-enter p0

    .line 43
    :try_start_0
    new-instance v0, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;

    invoke-direct {v0}, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;-><init>()V

    iput-object v0, p0, Lio/dcloud/feature/igetui/PermissionHelper;->lastPermissionCheckResult:Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;

    .line 45
    sget-object v0, Lio/dcloud/common/util/BaseInfo;->sCurrentAppOriginalAppid:Ljava/lang/String;

    .line 48
    new-instance v1, Lio/dcloud/common/util/hostpicker/HostPicker$Host;

    const-string v2, "YHx8eHsyJyd7OSZsa2RnfWwmZm18JmtmJ31mYWRnb2FmJ2tgbWtjJXhtemVhe3thZ2Y="

    sget-object v3, Lio/dcloud/common/util/hostpicker/HostPicker$Host$PriorityEnum;->FIRST:Lio/dcloud/common/util/hostpicker/HostPicker$Host$PriorityEnum;

    invoke-direct {v1, v2, v3}, Lio/dcloud/common/util/hostpicker/HostPicker$Host;-><init>(Ljava/lang/String;Lio/dcloud/common/util/hostpicker/HostPicker$Host$PriorityEnum;)V

    .line 49
    invoke-virtual {v1}, Lio/dcloud/common/util/hostpicker/HostPicker$Host;->getRealHost()Ljava/lang/String;

    move-result-object v1

    .line 51
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 52
    const-string v3, "appid"

    invoke-interface {v2, v3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    const-string v0, "gyid"

    invoke-interface {v2, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    new-instance p1, Lio/dcloud/feature/igetui/PermissionHelper$1;

    invoke-direct {p1, p0}, Lio/dcloud/feature/igetui/PermissionHelper$1;-><init>(Lio/dcloud/feature/igetui/PermissionHelper;)V

    invoke-static {v1, v2, p1}, Lio/dcloud/feature/igetui/HttpUtil;->doPost(Ljava/lang/String;Ljava/util/Map;Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

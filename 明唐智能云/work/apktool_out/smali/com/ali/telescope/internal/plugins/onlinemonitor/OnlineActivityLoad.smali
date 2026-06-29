.class public Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;
.super Ljava/lang/Object;
.source "OnlineActivityLoad.java"

# interfaces
.implements Lcom/ali/telescope/base/report/IReportRawByteBean;


# instance fields
.field public dimensionValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public measureValues:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Double;",
            ">;"
        }
    .end annotation
.end field

.field public time:J


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBody()[B
    .locals 57

    move-object/from16 v0, p0

    .line 38
    iget-object v1, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->dimensionValues:Ljava/util/Map;

    if-eqz v1, :cond_1

    iget-object v2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    if-nez v2, :cond_0

    goto/16 :goto_0

    :cond_0
    const-string v2, "activityName"

    .line 41
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v1

    .line 42
    iget-object v2, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->dimensionValues:Ljava/util/Map;

    const-string v3, "CpuCore"

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v2

    .line 43
    iget-object v3, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->dimensionValues:Ljava/util/Map;

    const-string v4, "APILevel"

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v3

    .line 44
    iget-object v4, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->dimensionValues:Ljava/util/Map;

    const-string v5, "IsLowMemroy"

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v4

    .line 45
    iget-object v5, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->dimensionValues:Ljava/util/Map;

    const-string v6, "MemoryLevel"

    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v5

    .line 46
    iget-object v6, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->dimensionValues:Ljava/util/Map;

    const-string v7, "onCreate"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v6

    .line 47
    iget-object v7, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->dimensionValues:Ljava/util/Map;

    const-string v8, "firstCreate"

    invoke-interface {v7, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v7

    .line 48
    iget-object v8, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->dimensionValues:Ljava/util/Map;

    const-string v9, "isHotLauncher"

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v8

    .line 49
    iget-object v9, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->dimensionValues:Ljava/util/Map;

    const-string v10, "Info"

    invoke-interface {v9, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getDimension(Ljava/lang/String;)[B

    move-result-object v9

    .line 51
    iget-object v10, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    const-string v11, "StayTime"

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Double;

    invoke-static {v10}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v10

    .line 52
    iget-object v11, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    const-string v12, "JankTime"

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Double;

    invoke-static {v11}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v11

    .line 53
    iget-object v12, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    const-string v13, "IdleTime"

    invoke-interface {v12, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/Double;

    invoke-static {v12}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v12

    .line 54
    iget-object v13, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    const-string v14, "FrameTime"

    invoke-interface {v13, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/Double;

    invoke-static {v13}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v13

    .line 55
    iget-object v14, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    const-string v15, "JankCount"

    invoke-interface {v14, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 56
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v16, v14

    const-string v14, "FrameCount"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 57
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v17, v14

    const-string v14, "DeviceMem"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 58
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v18, v14

    const-string v14, "BadCountOne"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 59
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v19, v14

    const-string v14, "BadCountTwo"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 60
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v20, v14

    const-string v14, "BadCountThree"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 61
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v21, v14

    const-string v14, "BadCountFour"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 62
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v22, v14

    const-string v14, "BadCountFive"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 63
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v23, v14

    const-string v14, "BadCountSix"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 64
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v24, v14

    const-string v14, "BadCountSeven"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 65
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v25, v14

    const-string v14, "BadCountEight"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 66
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v26, v14

    const-string v14, "BadCountNine"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 67
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v27, v14

    const-string v14, "BadCountTen"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 68
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v28, v14

    const-string v14, "BadCountEleven"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 69
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v29, v14

    const-string v14, "BadCountTwelve"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 70
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v30, v14

    const-string v14, "loadTime"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 71
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v31, v14

    const-string v14, "EnterIdleTime"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 72
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v32, v14

    const-string v14, "CpuMaxFreq"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 73
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v33, v14

    const-string v14, "DeviceAvailMem"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 74
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v34, v14

    const-string v14, "TotalUsedMem"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 75
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v35, v14

    const-string v14, "RemainMem"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 76
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v36, v14

    const-string v14, "NativeHeapSize"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 77
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v37, v14

    const-string v14, "JavaHeapSize"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 78
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v38, v14

    const-string v14, "SysCpuPercent"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 79
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v39, v14

    const-string v14, "PidCpuPercent"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 80
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v40, v14

    const-string v14, "SysLoadAvg"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 81
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v41, v14

    const-string v14, "RuntimeThread"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 82
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v42, v14

    const-string v14, "RunningThread"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 83
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v43, v14

    const-string v14, "ActivityScore"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 84
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v44, v14

    const-string v14, "DeviceScore"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 85
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v45, v14

    const-string v14, "SysScore"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 86
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v46, v14

    const-string v14, "PidScore"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 87
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v47, v14

    const-string v14, "RunningProgress"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 88
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v48, v14

    const-string v14, "RunningService"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 89
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v49, v14

    const-string v14, "StartActivityTime"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 90
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v50, v14

    const-string v14, "LoadSmUsedTime"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 91
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v51, v14

    const-string v14, "LoadSmCount"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 92
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v52, v14

    const-string v14, "LoadBadSmCount"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 93
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v53, v14

    const-string v14, "LoadBadSmUsedTime"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 94
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v54, v14

    const-string v14, "OpenFileCount"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 95
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    move-object/from16 v55, v14

    const-string v14, "TotalTx"

    invoke-interface {v15, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/Double;

    invoke-static {v14}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v14

    .line 96
    iget-object v15, v0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->measureValues:Ljava/util/Map;

    const-string v0, "TotalRx"

    invoke-interface {v15, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Double;

    invoke-static {v0}, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineHelper;->getMeasure(Ljava/lang/Double;)[B

    move-result-object v0

    const/16 v15, 0x37

    new-array v15, v15, [[B

    const/16 v56, 0x0

    aput-object v1, v15, v56

    const/4 v1, 0x1

    aput-object v2, v15, v1

    const/4 v1, 0x2

    aput-object v3, v15, v1

    const/4 v1, 0x3

    aput-object v4, v15, v1

    const/4 v1, 0x4

    aput-object v5, v15, v1

    const/4 v1, 0x5

    aput-object v6, v15, v1

    const/4 v1, 0x6

    aput-object v7, v15, v1

    const/4 v1, 0x7

    aput-object v8, v15, v1

    const/16 v1, 0x8

    aput-object v9, v15, v1

    const/16 v1, 0x9

    aput-object v10, v15, v1

    const/16 v1, 0xa

    aput-object v11, v15, v1

    const/16 v1, 0xb

    aput-object v12, v15, v1

    const/16 v1, 0xc

    aput-object v13, v15, v1

    const/16 v1, 0xd

    aput-object v16, v15, v1

    const/16 v1, 0xe

    aput-object v17, v15, v1

    const/16 v1, 0xf

    aput-object v18, v15, v1

    const/16 v1, 0x10

    aput-object v19, v15, v1

    const/16 v1, 0x11

    aput-object v20, v15, v1

    const/16 v1, 0x12

    aput-object v21, v15, v1

    const/16 v1, 0x13

    aput-object v22, v15, v1

    const/16 v1, 0x14

    aput-object v23, v15, v1

    const/16 v1, 0x15

    aput-object v24, v15, v1

    const/16 v1, 0x16

    aput-object v25, v15, v1

    const/16 v1, 0x17

    aput-object v26, v15, v1

    const/16 v1, 0x18

    aput-object v27, v15, v1

    const/16 v1, 0x19

    aput-object v28, v15, v1

    const/16 v1, 0x1a

    aput-object v29, v15, v1

    const/16 v1, 0x1b

    aput-object v30, v15, v1

    const/16 v1, 0x1c

    aput-object v31, v15, v1

    const/16 v1, 0x1d

    aput-object v32, v15, v1

    const/16 v1, 0x1e

    aput-object v33, v15, v1

    const/16 v1, 0x1f

    aput-object v34, v15, v1

    const/16 v1, 0x20

    aput-object v35, v15, v1

    const/16 v1, 0x21

    aput-object v36, v15, v1

    const/16 v1, 0x22

    aput-object v37, v15, v1

    const/16 v1, 0x23

    aput-object v38, v15, v1

    const/16 v1, 0x24

    aput-object v39, v15, v1

    const/16 v1, 0x25

    aput-object v40, v15, v1

    const/16 v1, 0x26

    aput-object v41, v15, v1

    const/16 v1, 0x27

    aput-object v42, v15, v1

    const/16 v1, 0x28

    aput-object v43, v15, v1

    const/16 v1, 0x29

    aput-object v44, v15, v1

    const/16 v1, 0x2a

    aput-object v45, v15, v1

    const/16 v1, 0x2b

    aput-object v46, v15, v1

    const/16 v1, 0x2c

    aput-object v47, v15, v1

    const/16 v1, 0x2d

    aput-object v48, v15, v1

    const/16 v1, 0x2e

    aput-object v49, v15, v1

    const/16 v1, 0x2f

    aput-object v50, v15, v1

    const/16 v1, 0x30

    aput-object v51, v15, v1

    const/16 v1, 0x31

    aput-object v52, v15, v1

    const/16 v1, 0x32

    aput-object v53, v15, v1

    const/16 v1, 0x33

    aput-object v54, v15, v1

    const/16 v1, 0x34

    aput-object v55, v15, v1

    const/16 v1, 0x35

    aput-object v14, v15, v1

    const/16 v1, 0x36

    aput-object v0, v15, v1

    .line 98
    invoke-static {v15}, Lcom/ali/telescope/util/b;->a([[B)[B

    move-result-object v0

    return-object v0

    :cond_1
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getTime()J
    .locals 2

    .line 28
    iget-wide v0, p0, Lcom/ali/telescope/internal/plugins/onlinemonitor/OnlineActivityLoad;->time:J

    return-wide v0
.end method

.method public getType()S
    .locals 1

    .line 33
    sget-short v0, Lcom/ali/telescope/internal/report/ProtocolConstants;->EVENT_ONLINE_ACTIVITY_LOAD:S

    return v0
.end method

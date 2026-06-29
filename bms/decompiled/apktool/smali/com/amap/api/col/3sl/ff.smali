.class public final Lcom/amap/api/col/3sl/ff;
.super Ljava/lang/Object;
.source "AutoTSearchResultParser.java"


# direct methods
.method public static a(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/AutoTChargeStationResult;
    .locals 2

    .line 27
    new-instance v0, Lcom/amap/api/services/auto/AutoTChargeStationResult;

    invoke-direct {v0}, Lcom/amap/api/services/auto/AutoTChargeStationResult;-><init>()V

    :try_start_0
    const-string v1, "code"

    .line 29
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/amap/api/services/auto/AutoTChargeStationResult;->code:I

    const-string v1, "message"

    .line 30
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/AutoTChargeStationResult;->message:Ljava/lang/String;

    const-string v1, "data"

    .line 31
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v1, "classify"

    .line 33
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 34
    invoke-static {v1}, Lcom/amap/api/col/3sl/ff;->b(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Classify;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/AutoTChargeStationResult;->classify:Lcom/amap/api/services/auto/Classify;

    const-string v1, "list_data"

    .line 35
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 36
    invoke-static {v1}, Lcom/amap/api/col/3sl/ff;->h(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/ListData;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/AutoTChargeStationResult;->listData:Lcom/amap/api/services/auto/ListData;

    const-string v1, "lqii"

    .line 37
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 38
    invoke-static {v1}, Lcom/amap/api/col/3sl/ff;->l(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Lqii;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/AutoTChargeStationResult;->lqii:Lcom/amap/api/services/auto/Lqii;

    const-string v1, "meta"

    .line 39
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 40
    invoke-static {v1}, Lcom/amap/api/col/3sl/ff;->m(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Meta;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/AutoTChargeStationResult;->meta:Lcom/amap/api/services/auto/Meta;

    .line 41
    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/amap/api/services/auto/AutoTChargeStationResult;->originJson:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    .line 45
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-object v0
.end method

.method private static a(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/amap/api/services/auto/Classify$CheckedNode;",
            ">;"
        }
    .end annotation

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 87
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 88
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 92
    new-instance v4, Lcom/amap/api/services/auto/Classify$CheckedNode;

    invoke-direct {v4}, Lcom/amap/api/services/auto/Classify$CheckedNode;-><init>()V

    const-string v5, "id"

    .line 93
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/amap/api/services/auto/Classify$CheckedNode;->id:Ljava/lang/String;

    const-string v5, "value"

    .line 94
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/amap/api/services/auto/Classify$CheckedNode;->value:Ljava/lang/String;

    const-string v5, "name"

    .line 95
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/amap/api/services/auto/Classify$CheckedNode;->name:Ljava/lang/String;

    .line 96
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private static b(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Classify;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 56
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/Classify;

    invoke-direct {v0}, Lcom/amap/api/services/auto/Classify;-><init>()V

    const-string v1, "item_data"

    .line 57
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 58
    invoke-static {v1}, Lcom/amap/api/col/3sl/ff;->c(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Classify$ItermData;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify;->itermData:Lcom/amap/api/services/auto/Classify$ItermData;

    const-string v1, "retain_state"

    .line 59
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 60
    invoke-static {p0}, Lcom/amap/api/col/3sl/ff;->g(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Classify$RetainState;

    move-result-object p0

    iput-object p0, v0, Lcom/amap/api/services/auto/Classify;->retainState:Lcom/amap/api/services/auto/Classify$RetainState;

    return-object v0
.end method

.method private static b(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/amap/api/services/auto/Classify$Data;",
            ">;"
        }
    .end annotation

    .line 113
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 118
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 119
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 124
    new-instance v4, Lcom/amap/api/services/auto/Classify$Data;

    invoke-direct {v4}, Lcom/amap/api/services/auto/Classify$Data;-><init>()V

    const-string v5, "category"

    .line 125
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 126
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    if-eqz v5, :cond_2

    const/4 v7, 0x0

    .line 128
    :goto_1
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_2

    .line 129
    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_1

    .line 134
    invoke-static {v8}, Lcom/amap/api/col/3sl/ff;->e(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Classify$DataCategory;

    move-result-object v8

    if-eqz v8, :cond_1

    .line 138
    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 141
    :cond_2
    iput-object v6, v4, Lcom/amap/api/services/auto/Classify$Data;->categories:Ljava/util/List;

    const-string v5, "checked"

    .line 142
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/amap/api/services/auto/Classify$Data;->checked:I

    const-string v5, "classify_item_type"

    .line 143
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/amap/api/services/auto/Classify$Data;->classifyItemType:Ljava/lang/String;

    const-string v5, "is_cancel_default_select"

    .line 144
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/amap/api/services/auto/Classify$Data;->isCancelDefaultSelect:I

    const-string v5, "is_no_btn"

    .line 145
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/amap/api/services/auto/Classify$Data;->isNoBtn:I

    const-string v5, "name"

    .line 146
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/amap/api/services/auto/Classify$Data;->name:Ljava/lang/String;

    const-string v5, "params"

    .line 147
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/amap/api/services/auto/Classify$Data;->params:Ljava/lang/String;

    const-string v5, "separator"

    .line 148
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/amap/api/services/auto/Classify$Data;->separator:Ljava/lang/String;

    const-string v5, "type"

    .line 149
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/amap/api/services/auto/Classify$Data;->type:Ljava/lang/String;

    const-string v5, "use_commonly_used_config"

    .line 150
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/amap/api/services/auto/Classify$Data;->useCommonlyUsedConfig:I

    const-string v5, "use_local_config"

    .line 151
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/amap/api/services/auto/Classify$Data;->useLocalConfig:I

    const-string v5, "use_remote_config"

    .line 152
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v4, Lcom/amap/api/services/auto/Classify$Data;->useRemoteConfig:I

    const-string v5, "multi_select"

    .line 153
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    iput v3, v4, Lcom/amap/api/services/auto/Classify$Data;->multiSelect:I

    .line 154
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_4
    return-object v0
.end method

.method private static c(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Classify$ItermData;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 68
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/Classify$ItermData;

    invoke-direct {v0}, Lcom/amap/api/services/auto/Classify$ItermData;-><init>()V

    const-string v1, "checked_nodes"

    .line 69
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 70
    invoke-static {v1}, Lcom/amap/api/col/3sl/ff;->a(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$ItermData;->checkedNodes:Ljava/util/List;

    const-string v1, "checked_value"

    .line 71
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 72
    invoke-static {v1}, Lcom/amap/api/col/3sl/ff;->d(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Classify$CheckedValue;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$ItermData;->checkedValue:Lcom/amap/api/services/auto/Classify$CheckedValue;

    const-string v1, "data"

    .line 73
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 74
    invoke-static {v1}, Lcom/amap/api/col/3sl/ff;->b(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$ItermData;->datas:Ljava/util/List;

    const-string v1, "default_position_data"

    .line 75
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 76
    invoke-static {v1}, Lcom/amap/api/col/3sl/ff;->b(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$ItermData;->defaultPositionDatas:Ljava/util/List;

    const-string v1, "level2_data"

    .line 77
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 78
    invoke-static {p0}, Lcom/amap/api/col/3sl/ff;->b(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p0

    iput-object p0, v0, Lcom/amap/api/services/auto/Classify$ItermData;->level2Datas:Ljava/util/List;

    return-object v0
.end method

.method private static c(Lorg/json/JSONArray;)Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            ")",
            "Ljava/util/List<",
            "Lcom/amap/api/services/auto/ListData$ChargeInfo;",
            ">;"
        }
    .end annotation

    .line 371
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 376
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 377
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 381
    new-instance v4, Lcom/amap/api/services/auto/ListData$ChargeInfo;

    invoke-direct {v4}, Lcom/amap/api/services/auto/ListData$ChargeInfo;-><init>()V

    const-string v5, "plugs_info"

    .line 382
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-eqz v5, :cond_3

    .line 386
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    .line 387
    :goto_1
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_2

    .line 388
    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_1

    .line 392
    new-instance v9, Lcom/amap/api/services/auto/ListData$PlugsInfo;

    invoke-direct {v9}, Lcom/amap/api/services/auto/ListData$PlugsInfo;-><init>()V

    const-string v10, "brand_desc"

    .line 393
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/amap/api/services/auto/ListData$PlugsInfo;->brandDesc:Ljava/lang/String;

    const-string v10, "fastcur"

    .line 394
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/amap/api/services/auto/ListData$PlugsInfo;->fastcur:Ljava/lang/String;

    const-string v10, "fastpower"

    .line 395
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/amap/api/services/auto/ListData$PlugsInfo;->fastpower:Ljava/lang/String;

    const-string v10, "fastvol"

    .line 396
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Lcom/amap/api/services/auto/ListData$PlugsInfo;->fastvol:Ljava/lang/String;

    .line 397
    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 399
    :cond_2
    iput-object v6, v4, Lcom/amap/api/services/auto/ListData$ChargeInfo;->plugsInfos:Ljava/util/List;

    const-string v5, "plugstype"

    .line 400
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v4, Lcom/amap/api/services/auto/ListData$ChargeInfo;->plugsType:Ljava/lang/String;

    .line 401
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-object v0
.end method

.method private static d(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Classify$CheckedValue;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 105
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/Classify$CheckedValue;

    invoke-direct {v0}, Lcom/amap/api/services/auto/Classify$CheckedValue;-><init>()V

    const-string v1, "classify_v2_data"

    .line 106
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$CheckedValue;->classifyV2Data:Ljava/lang/String;

    const-string v1, "classify_v2_level2_data"

    .line 107
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$CheckedValue;->classifyV2Level2Data:Ljava/lang/String;

    const-string v1, "classify_v2_level3_data"

    .line 108
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/amap/api/services/auto/Classify$CheckedValue;->classifyV2Level3Data:Ljava/lang/String;

    return-object v0
.end method

.method private static d(Lorg/json/JSONArray;)Lcom/amap/api/services/auto/ListData$PriceChargingPark;
    .locals 11

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 412
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/ListData$PriceChargingPark;

    invoke-direct {v0}, Lcom/amap/api/services/auto/ListData$PriceChargingPark;-><init>()V

    .line 413
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 414
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_5

    .line 415
    invoke-virtual {p0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 419
    new-instance v5, Lcom/amap/api/services/auto/ListData$Park;

    invoke-direct {v5}, Lcom/amap/api/services/auto/ListData$Park;-><init>()V

    const-string v6, "src_type"

    .line 420
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lcom/amap/api/services/auto/ListData$Park;->srcType:Ljava/lang/String;

    const-string v6, "price_charging"

    .line 421
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-eqz v4, :cond_3

    .line 423
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x0

    .line 424
    :goto_1
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_2

    .line 425
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_1

    .line 429
    new-instance v9, Lcom/amap/api/services/auto/ListData$PriceCharging;

    invoke-direct {v9}, Lcom/amap/api/services/auto/ListData$PriceCharging;-><init>()V

    const-string v10, "ele_price"

    .line 430
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/amap/api/services/auto/ListData$PriceCharging;->elePrice:Ljava/lang/String;

    const-string v10, "ser_price"

    .line 431
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/amap/api/services/auto/ListData$PriceCharging;->serPrice:Ljava/lang/String;

    const-string v10, "time"

    .line 432
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lcom/amap/api/services/auto/ListData$PriceCharging;->time:Ljava/lang/String;

    const-string v10, "updatetime"

    .line 433
    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    iput v8, v9, Lcom/amap/api/services/auto/ListData$PriceCharging;->updatetime:I

    .line 434
    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 436
    :cond_2
    iput-object v6, v5, Lcom/amap/api/services/auto/ListData$Park;->priceChargings:Ljava/util/List;

    .line 438
    :cond_3
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 440
    :cond_5
    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$PriceChargingPark;->parks:Ljava/util/List;

    return-object v0
.end method

.method private static e(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Classify$DataCategory;
    .locals 5

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 165
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/Classify$DataCategory;

    invoke-direct {v0}, Lcom/amap/api/services/auto/Classify$DataCategory;-><init>()V

    const-string v1, "category"

    .line 166
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 167
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-eqz v1, :cond_2

    const/4 v3, 0x0

    .line 169
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_2

    .line 170
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 174
    invoke-static {v4}, Lcom/amap/api/col/3sl/ff;->f(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Classify$Category;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 178
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 181
    :cond_2
    iput-object v2, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->categories:Ljava/util/List;

    const-string v1, "checked"

    .line 182
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->checked:I

    const-string v1, "default"

    .line 183
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->defaultValue:I

    const-string v1, "component_type"

    .line 184
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->componentType:Ljava/lang/String;

    const-string v1, "name"

    .line 185
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->name:Ljava/lang/String;

    const-string v1, "params"

    .line 186
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->params:Ljava/lang/String;

    const-string v1, "area_subway_mark"

    .line 187
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->areaSubwayMark:I

    const-string v1, "hide_title"

    .line 188
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->hideTitle:I

    const-string v1, "max_show_num"

    .line 189
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->maxShowNum:I

    const-string v1, "max_show_num_row"

    .line 190
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->maxShowNumRow:I

    const-string v1, "multi_select"

    .line 191
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->multiSelect:I

    const-string v1, "img"

    .line 192
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->img:Ljava/lang/String;

    const-string v1, "show_type"

    .line 193
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->showType:Ljava/lang/String;

    const-string v1, "value"

    .line 194
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->value:Ljava/lang/String;

    const-string v1, "classify_item_type"

    .line 195
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/amap/api/services/auto/Classify$DataCategory;->classifyItemType:Ljava/lang/String;

    return-object v0
.end method

.method private static f(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Classify$Category;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 203
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/Classify$Category;

    invoke-direct {v0}, Lcom/amap/api/services/auto/Classify$Category;-><init>()V

    const-string v1, "checked"

    .line 204
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/amap/api/services/auto/Classify$Category;->checked:I

    const-string v1, "component_type"

    .line 205
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$Category;->componentType:Ljava/lang/String;

    const-string v1, "default"

    .line 206
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v0, Lcom/amap/api/services/auto/Classify$Category;->defaultValue:I

    const-string v1, "name"

    .line 207
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$Category;->name:Ljava/lang/String;

    const-string v1, "value"

    .line 208
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$Category;->value:Ljava/lang/String;

    const-string v1, "classify_item_type"

    .line 209
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$Category;->classifyItemType:Ljava/lang/String;

    const-string v1, "img"

    .line 210
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$Category;->img:Ljava/lang/String;

    const-string v1, "show_type"

    .line 211
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$Category;->showType:Ljava/lang/String;

    const-string v1, "params"

    .line 212
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/amap/api/services/auto/Classify$Category;->params:Ljava/lang/String;

    return-object v0
.end method

.method private static g(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Classify$RetainState;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 221
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/Classify$RetainState;

    invoke-direct {v0}, Lcom/amap/api/services/auto/Classify$RetainState;-><init>()V

    const-string v1, "classify_business_type"

    .line 222
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$RetainState;->classifyBusinessType:Ljava/lang/String;

    const-string v1, "classify_conf"

    .line 223
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$RetainState;->classifyConf:Ljava/lang/String;

    const-string v1, "classify_retain_level2"

    .line 224
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$RetainState;->classifyRetainLevel2:Ljava/lang/String;

    const-string v1, "level2_all"

    .line 225
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$RetainState;->level2All:Ljava/lang/String;

    const-string v1, "new_classify_cityadcode"

    .line 226
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Classify$RetainState;->newClassifyCityadcode:Ljava/lang/String;

    const-string v1, "new_classify_flag"

    .line 227
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/amap/api/services/auto/Classify$RetainState;->newClassifyFlag:Ljava/lang/String;

    return-object v0
.end method

.method private static h(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/ListData;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 235
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/ListData;

    invoke-direct {v0}, Lcom/amap/api/services/auto/ListData;-><init>()V

    const-string v1, "content"

    .line 236
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 237
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 238
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 239
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 243
    invoke-static {v3}, Lcom/amap/api/col/3sl/ff;->i(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/ListData$Content;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 247
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 250
    :cond_2
    iput-object v1, v0, Lcom/amap/api/services/auto/ListData;->content:Ljava/util/List;

    return-object v0
.end method

.method private static i(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/ListData$Content;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 259
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/ListData$Content;

    invoke-direct {v0}, Lcom/amap/api/services/auto/ListData$Content;-><init>()V

    const-string v1, "data"

    .line 260
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 262
    new-instance v2, Lcom/amap/api/services/auto/ListData$Data;

    invoke-direct {v2}, Lcom/amap/api/services/auto/ListData$Data;-><init>()V

    const-string v3, "basic_info"

    .line 263
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 264
    invoke-static {v3}, Lcom/amap/api/col/3sl/ff;->j(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/ListData$BasicInfo;

    move-result-object v3

    iput-object v3, v2, Lcom/amap/api/services/auto/ListData$Data;->basicInfo:Lcom/amap/api/services/auto/ListData$BasicInfo;

    const-string v3, "charging_info"

    .line 265
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 266
    invoke-static {v1}, Lcom/amap/api/col/3sl/ff;->k(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/ListData$ChargingInfo;

    move-result-object v1

    iput-object v1, v2, Lcom/amap/api/services/auto/ListData$Data;->chargingInfo:Lcom/amap/api/services/auto/ListData$ChargingInfo;

    .line 267
    iput-object v2, v0, Lcom/amap/api/services/auto/ListData$Content;->data:Lcom/amap/api/services/auto/ListData$Data;

    :cond_1
    const-string v1, "item_type"

    .line 269
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/amap/api/services/auto/ListData$Content;->itemType:Ljava/lang/String;

    return-object v0
.end method

.method private static j(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/ListData$BasicInfo;
    .locals 4

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 278
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/ListData$BasicInfo;

    invoke-direct {v0}, Lcom/amap/api/services/auto/ListData$BasicInfo;-><init>()V

    const-string v1, "adcode"

    .line 279
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->adcode:Ljava/lang/String;

    const-string v1, "address"

    .line 280
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->address:Ljava/lang/String;

    const-string v1, "averagecost"

    .line 281
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->averagecost:Ljava/lang/String;

    const-string v1, "building_status"

    .line 282
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->buildingStatus:Ljava/lang/String;

    const-string v1, "business_area"

    .line 283
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->businessArea:Ljava/lang/String;

    const-string v1, "child_shortname"

    .line 284
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->childShortname:Ljava/lang/String;

    const-string v1, "child_shortname_en"

    .line 285
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->childShortnameEn:Ljava/lang/String;

    const-string v1, "childtype"

    .line 286
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->childtype:Ljava/lang/String;

    const-string v1, "citycode"

    .line 287
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->citycode:Ljava/lang/String;

    const-string v1, "cname"

    .line 288
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->cname:Ljava/lang/String;

    const-string v1, "disp_name"

    .line 289
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->dispName:Ljava/lang/String;

    const-string v1, "distance"

    .line 290
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->distance:Ljava/lang/String;

    const-string v1, "dname"

    .line 291
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->dname:Ljava/lang/String;

    const-string v1, "eaddress"

    .line 292
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->eaddress:Ljava/lang/String;

    const-string v1, "end_poi_extension"

    .line 293
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->endPoiExtension:Ljava/lang/String;

    const-string v1, "f_nona"

    .line 294
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->fNona:Ljava/lang/String;

    const-string v1, "his_mark"

    .line 295
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->hisMark:Ljava/lang/String;

    const-string v1, "hot_text"

    .line 296
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->hotText:Ljava/lang/String;

    const-string v1, "id"

    .line 297
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->id:Ljava/lang/String;

    const-string v1, "industry"

    .line 298
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->industry:Ljava/lang/String;

    const-string v1, "latitude"

    .line 299
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->latitude:Ljava/lang/String;

    const-string v1, "longitude"

    .line 300
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->longitude:Ljava/lang/String;

    const-string v1, "name"

    .line 301
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->name:Ljava/lang/String;

    const-string v1, "category"

    .line 302
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->category:Ljava/lang/String;

    .line 303
    new-instance v1, Lcom/amap/api/services/auto/ListData$NaviVisited;

    invoke-direct {v1}, Lcom/amap/api/services/auto/ListData$NaviVisited;-><init>()V

    const-string v2, "navi_visited"

    .line 304
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v3, "rand_union_month_uv"

    .line 306
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lcom/amap/api/services/auto/ListData$NaviVisited;->randUnionMonthUv:Ljava/lang/String;

    .line 308
    :cond_1
    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->naviVisited:Lcom/amap/api/services/auto/ListData$NaviVisited;

    const-string v1, "num_space_w"

    .line 309
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->numSpaceW:Ljava/lang/String;

    const-string v1, "num_space_w_f"

    .line 310
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->numSpaceWF:Ljava/lang/String;

    const-string v1, "opentime2"

    .line 311
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->opentime2:Ljava/lang/String;

    const-string v1, "opentime_text"

    .line 312
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->opentimeText:Ljava/lang/String;

    const-string v1, "parent"

    .line 313
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->parent:Ljava/lang/String;

    const-string v1, "parent_name"

    .line 314
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->parentName:Ljava/lang/String;

    const-string v1, "pic_info"

    .line 315
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->picInfo:Ljava/lang/String;

    const-string v1, "rating"

    .line 316
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->rating:Ljava/lang/String;

    const-string v1, "recommend_flag"

    .line 317
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->recommendFlag:Ljava/lang/String;

    const-string v1, "review_total"

    .line 318
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->reviewTotal:Ljava/lang/String;

    const-string v1, "sell"

    .line 319
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->sell:Ljava/lang/String;

    .line 320
    new-instance v1, Lcom/amap/api/services/auto/ListData$ShortReview;

    invoke-direct {v1}, Lcom/amap/api/services/auto/ListData$ShortReview;-><init>()V

    const-string v2, "short_review"

    .line 321
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 323
    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->shortReview:Lcom/amap/api/services/auto/ListData$ShortReview;

    :cond_2
    const-string v1, "tel"

    .line 325
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->tel:Ljava/lang/String;

    const-string v1, "towards_angle"

    .line 326
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->towardsAngle:Ljava/lang/String;

    const-string v1, "typecode"

    .line 327
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->typeCode:Ljava/lang/String;

    const-string v1, "update_flag"

    .line 328
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->updateFlag:Ljava/lang/String;

    const-string v1, "x_entr"

    .line 329
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->xEntr:Ljava/lang/String;

    const-string v1, "y_entr"

    .line 330
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/amap/api/services/auto/ListData$BasicInfo;->yEntr:Ljava/lang/String;

    return-object v0
.end method

.method private static k(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/ListData$ChargingInfo;
    .locals 5

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 339
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;

    invoke-direct {v0}, Lcom/amap/api/services/auto/ListData$ChargingInfo;-><init>()V

    const-string v1, "brand_desc"

    .line 340
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->brandDesc:Ljava/lang/String;

    const-string v1, "charge_info"

    .line 341
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 342
    invoke-static {v1}, Lcom/amap/api/col/3sl/ff;->c(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->chargeInfo:Ljava/util/List;

    const-string v1, "charging_rating_flag_term"

    .line 343
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->chargingRatingFlagTerm:Ljava/lang/String;

    const-string v1, "credit_zhima"

    .line 344
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->creditZhima:Ljava/lang/String;

    const-string v1, "cscf"

    .line 345
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->cscf:Ljava/lang/String;

    const-string v1, "current_ele_price"

    .line 346
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->currentElePrice:Ljava/lang/String;

    const-string v1, "current_ser_price"

    .line 347
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->currentSerPrice:Ljava/lang/String;

    const-string v1, "deep_rights_tag"

    .line 348
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->deepRightsTag:Ljava/lang/String;

    const-string v1, "latest_charge"

    .line 349
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->latestCharge:Ljava/lang/String;

    const-string v1, "num_fast"

    .line 350
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->numFast:Ljava/lang/String;

    const-string v1, "num_slow"

    .line 351
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->numSlow:Ljava/lang/String;

    const-string v1, "park_category"

    .line 352
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->parkCategory:Ljava/lang/String;

    const-string v1, "price_charging_pack"

    .line 353
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 354
    invoke-static {v1}, Lcom/amap/api/col/3sl/ff;->d(Lorg/json/JSONArray;)Lcom/amap/api/services/auto/ListData$PriceChargingPark;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->priceChargingPark:Lcom/amap/api/services/auto/ListData$PriceChargingPark;

    const-string v1, "price_parking_std"

    .line 355
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->priceParkingStd:Ljava/lang/String;

    const-string v1, "iddictionary"

    .line 356
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 358
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 359
    invoke-virtual {p0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v2

    .line 360
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 361
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 362
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 363
    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 365
    :cond_1
    iput-object v1, v0, Lcom/amap/api/services/auto/ListData$ChargingInfo;->idDictionary:Ljava/util/HashMap;

    :cond_2
    return-object v0
.end method

.method private static l(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Lqii;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 449
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/Lqii;

    invoke-direct {v0}, Lcom/amap/api/services/auto/Lqii;-><init>()V

    const-string v1, "category_brand_recognition_result"

    .line 450
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Lqii;->categoryBrandRecognitionResult:Ljava/lang/String;

    const-string v1, "change_query_tip"

    .line 451
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/amap/api/services/auto/Lqii;->changeQueryTip:Ljava/lang/String;

    .line 452
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Lqii;->expandRangeTip:Ljava/lang/String;

    const-string v1, "is_current_city"

    .line 453
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Lqii;->isCurrentCity:Ljava/lang/String;

    const-string v1, "is_user_city"

    .line 454
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Lqii;->isUserCity:Ljava/lang/String;

    const-string v1, "query_cate_result"

    .line 455
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Lqii;->queryCateResult:Ljava/lang/String;

    const-string v1, "suggestcontent"

    .line 456
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Lqii;->suggestContent:Ljava/lang/String;

    const-string v1, "target_view_city"

    .line 457
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Lqii;->targetViewCity:Ljava/lang/String;

    const-string v1, "totalhits"

    .line 458
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/amap/api/services/auto/Lqii;->totalhits:Ljava/lang/String;

    const-string v1, "view_region"

    .line 459
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/amap/api/services/auto/Lqii;->viewRegion:Ljava/lang/String;

    return-object v0
.end method

.method private static m(Lorg/json/JSONObject;)Lcom/amap/api/services/auto/Meta;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 469
    :cond_0
    new-instance v0, Lcom/amap/api/services/auto/Meta;

    invoke-direct {v0}, Lcom/amap/api/services/auto/Meta;-><init>()V

    const-string v1, "list_biz_type"

    .line 470
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/amap/api/services/auto/Meta;->listBizType:Ljava/lang/String;

    return-object v0
.end method

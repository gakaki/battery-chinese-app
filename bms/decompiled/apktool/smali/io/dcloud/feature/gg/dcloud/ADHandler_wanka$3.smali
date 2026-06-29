.class Lio/dcloud/feature/gg/dcloud/ADHandler_wanka$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/gg/dcloud/ADHandler_wanka;->click_wanka_url(Landroid/content/Context;Lio/dcloud/feature/gg/dcloud/ADHandler$AdData;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$adData:Lio/dcloud/feature/gg/dcloud/ADHandler$AdData;

.field final synthetic val$clktrackers:Lorg/json/JSONArray;

.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Lorg/json/JSONArray;Lio/dcloud/feature/gg/dcloud/ADHandler$AdData;Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lio/dcloud/feature/gg/dcloud/ADHandler_wanka$3;->val$clktrackers:Lorg/json/JSONArray;

    iput-object p2, p0, Lio/dcloud/feature/gg/dcloud/ADHandler_wanka$3;->val$adData:Lio/dcloud/feature/gg/dcloud/ADHandler$AdData;

    iput-object p3, p0, Lio/dcloud/feature/gg/dcloud/ADHandler_wanka$3;->val$context:Landroid/content/Context;

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 12

    const-string v0, "ua"

    iget-object v1, p0, Lio/dcloud/feature/gg/dcloud/ADHandler_wanka$3;->val$clktrackers:Lorg/json/JSONArray;

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lio/dcloud/feature/gg/dcloud/ADHandler_wanka$3;->val$clktrackers:Lorg/json/JSONArray;

    .line 2
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    :try_start_0
    iget-object v3, p0, Lio/dcloud/feature/gg/dcloud/ADHandler_wanka$3;->val$clktrackers:Lorg/json/JSONArray;

    .line 4
    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "template_type"

    .line 5
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    iget-object v5, p0, Lio/dcloud/feature/gg/dcloud/ADHandler_wanka$3;->val$adData:Lio/dcloud/feature/gg/dcloud/ADHandler$AdData;

    .line 6
    invoke-virtual {v5}, Lio/dcloud/feature/gg/dcloud/ADHandler$AdData;->full()Lorg/json/JSONObject;

    move-result-object v5

    .line 8
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_0

    .line 9
    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "webview"

    invoke-virtual {v6, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v6, :cond_0

    const/4 v11, 0x1

    goto :goto_1

    :cond_0
    const/4 v11, 0x0

    :goto_1
    const-string v6, "u-a"

    :try_start_1
    const-string v8, "ua-webview"

    .line 13
    invoke-static {v8}, Lio/dcloud/feature/gg/dcloud/ADHandler;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "url"

    .line 14
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v5}, Lio/dcloud/feature/gg/dcloud/ADHandler;->formatUrl(Ljava/lang/String;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "http_method"

    .line 15
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    const-string v8, "content"

    .line 16
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-ne v4, v7, :cond_2

    iget-object v3, p0, Lio/dcloud/feature/gg/dcloud/ADHandler_wanka$3;->val$adData:Lio/dcloud/feature/gg/dcloud/ADHandler$AdData;

    .line 18
    invoke-virtual {v3}, Lio/dcloud/feature/gg/dcloud/ADHandler$AdData;->isEClick()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p0, Lio/dcloud/feature/gg/dcloud/ADHandler_wanka$3;->val$context:Landroid/content/Context;

    .line 19
    invoke-static {v3, v5}, Lio/dcloud/feature/gg/dcloud/ADSim;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    :cond_1
    iget-object v3, p0, Lio/dcloud/feature/gg/dcloud/ADHandler_wanka$3;->val$context:Landroid/content/Context;

    .line 21
    invoke-static {v3, v5}, Lio/dcloud/common/util/ADUtils;->openUrl(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-string v10, "clktrackers"

    move-object v4, v5

    move-object v5, v3

    .line 24
    invoke-static/range {v4 .. v11}, Lio/dcloud/feature/gg/dcloud/ADHandler_wanka;->access$100(Ljava/lang/String;Ljava/lang/String;IIZLio/dcloud/common/DHInterface/ICallBack;Ljava/lang/String;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_2

    :catch_0
    move-exception v3

    .line 27
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

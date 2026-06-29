.class Lio/dcloud/share/mm/WeiXinApiManager$2;
.super Ljava/lang/Thread;
.source "WeiXinApiManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/share/mm/WeiXinApiManager;->send(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/share/mm/WeiXinApiManager;

.field final synthetic val$pCallbackId:Ljava/lang/String;

.field final synthetic val$pShareMsg:Ljava/lang/String;

.field final synthetic val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;


# direct methods
.method constructor <init>(Lio/dcloud/share/mm/WeiXinApiManager;Ljava/lang/String;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V
    .locals 0

    .line 181
    iput-object p1, p0, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iput-object p2, p0, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pShareMsg:Ljava/lang/String;

    iput-object p3, p0, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iput-object p4, p0, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pCallbackId:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 26

    move-object/from16 v1, p0

    .line 184
    const-string v0, "miniProgram"

    const-string v2, "scene"

    :try_start_0
    new-instance v3, Lorg/json/JSONObject;

    iget-object v4, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pShareMsg:Ljava/lang/String;

    invoke-direct {v3, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 185
    const-string v4, "type"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 186
    const-string v5, "content"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 187
    const-string v5, "title"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 188
    const-string v5, "href"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 189
    const-string v5, "media"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 190
    const-string v5, "thumbs"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v16

    .line 191
    const-string v5, "pictures"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    .line 192
    const-string v5, "extra"

    invoke-static {v3, v5}, Lio/dcloud/common/util/JSONUtil;->getJSONObject(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 193
    new-instance v8, Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;

    invoke-direct {v8}, Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;-><init>()V

    const/4 v6, 0x0

    .line 194
    iput v6, v8, Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;->scene:I

    const/4 v7, 0x1

    const/4 v13, 0x2

    if-eqz v5, :cond_3

    .line 196
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_3

    .line 197
    invoke-static {v5, v2}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 198
    const-string v5, "WXSceneSession"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 199
    iput v6, v8, Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;->scene:I

    goto :goto_0

    .line 200
    :cond_0
    const-string v5, "WXSceneFavorite"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 201
    iput v13, v8, Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;->scene:I

    goto :goto_0

    .line 202
    :cond_1
    const-string v5, "WXSceneTimeline"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    const-string v5, "WXSenceTimeline"

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 203
    :cond_2
    iput v7, v8, Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;->scene:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_f

    :cond_3
    :goto_0
    const/4 v2, 0x0

    .line 213
    :try_start_1
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_e

    if-nez v5, :cond_15

    .line 214
    :try_start_2
    const-string v5, "text"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_5

    if-eqz v5, :cond_4

    .line 215
    :try_start_3
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    invoke-static {v0, v8, v11, v12}, Lio/dcloud/share/mm/WeiXinApiManager;->access$000(Lio/dcloud/share/mm/WeiXinApiManager;Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    move v15, v0

    move-object v0, v2

    move-object v4, v0

    move-object v6, v4

    move-object v14, v8

    const/4 v5, 0x2

    :goto_1
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v19, 0x1

    goto/16 :goto_12

    :catch_0
    move-exception v0

    move-object v3, v2

    move-object v4, v3

    move-object v6, v4

    move-object v14, v8

    const/4 v5, 0x2

    :goto_2
    const/4 v8, 0x0

    const/4 v15, 0x0

    const/16 v19, 0x1

    goto/16 :goto_15

    .line 216
    :cond_4
    :try_start_4
    const-string v5, "image"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_5

    const/16 v14, -0x65

    if-eqz v5, :cond_7

    if-eqz v15, :cond_6

    .line 217
    :try_start_5
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_5

    goto :goto_3

    :cond_5
    move-object/from16 v17, v12

    .line 221
    iget-object v12, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    const/4 v3, 0x2

    iget-object v13, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pCallbackId:Ljava/lang/String;
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    move-object/from16 v18, v0

    move-object v14, v8

    const/4 v5, 0x2

    :try_start_6
    invoke-static/range {v12 .. v18}, Lio/dcloud/share/mm/WeiXinApiManager;->access$200(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;Lorg/json/JSONArray;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1

    move-object v8, v14

    move v15, v0

    move-object v0, v2

    move-object v4, v0

    move-object v6, v4

    move-object v14, v8

    goto :goto_1

    :catch_1
    move-exception v0

    move-object v8, v14

    move-object v3, v2

    move-object v4, v3

    move-object v6, v4

    goto :goto_2

    :catch_2
    move-exception v0

    const/4 v5, 0x2

    goto :goto_4

    :cond_6
    :goto_3
    const/4 v5, 0x2

    .line 218
    :try_start_7
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v3, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v4, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pCallbackId:Ljava/lang/String;

    invoke-static {v0, v3, v4, v14}, Lio/dcloud/share/mm/WeiXinApiManager;->access$100(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    return-void

    :catch_3
    move-exception v0

    :goto_4
    move-object v3, v2

    move-object v4, v3

    move-object v6, v4

    move-object v14, v8

    goto :goto_2

    :cond_7
    move-object/from16 v17, v12

    move-object/from16 v12, v16

    const/4 v5, 0x2

    .line 222
    :try_start_8
    const-string v13, "music"

    invoke-virtual {v4, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_a

    .line 223
    invoke-static {v10}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4

    if-eqz v0, :cond_8

    .line 224
    :try_start_9
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v3, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v4, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pCallbackId:Ljava/lang/String;

    invoke-static {v0, v3, v4, v14}, Lio/dcloud/share/mm/WeiXinApiManager;->access$100(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3

    return-void

    .line 227
    :cond_8
    :try_start_a
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    const/4 v3, 0x1

    iget-object v7, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4

    if-eqz v12, :cond_9

    :try_start_b
    invoke-virtual {v12, v6, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3

    move-object v12, v11

    move-object v11, v4

    goto :goto_5

    :cond_9
    move-object v12, v11

    move-object v11, v2

    :goto_5
    move-object v6, v0

    move-object/from16 v13, v17

    const/4 v15, 0x0

    const/16 v19, 0x1

    :try_start_c
    invoke-static/range {v6 .. v13}, Lio/dcloud/share/mm/WeiXinApiManager;->access$300(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_c

    :cond_a
    const/4 v15, 0x0

    const/16 v19, 0x1

    .line 228
    const-string/jumbo v6, "video"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_d

    .line 229
    invoke-static {v10}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 230
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v3, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v4, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pCallbackId:Ljava/lang/String;

    invoke-static {v0, v3, v4, v14}, Lio/dcloud/share/mm/WeiXinApiManager;->access$100(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    return-void

    .line 233
    :cond_b
    iget-object v6, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v7, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    if-eqz v12, :cond_c

    invoke-virtual {v12, v15, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v9, v10

    move-object v10, v0

    goto :goto_6

    :cond_c
    move-object v9, v10

    move-object v10, v2

    :goto_6
    move-object/from16 v12, v17

    invoke-static/range {v6 .. v12}, Lio/dcloud/share/mm/WeiXinApiManager;->access$400(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_c

    .line 234
    :cond_d
    const-string/jumbo v6, "web"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_10

    .line 235
    invoke-static {v9}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 236
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v3, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v4, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pCallbackId:Ljava/lang/String;

    invoke-static {v0, v3, v4, v14}, Lio/dcloud/share/mm/WeiXinApiManager;->access$100(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    return-void

    .line 239
    :cond_e
    iget-object v6, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v7, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    if-eqz v12, :cond_f

    invoke-virtual {v12, v15, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    goto :goto_7

    :cond_f
    move-object v10, v2

    :goto_7
    move-object/from16 v12, v17

    invoke-static/range {v6 .. v12}, Lio/dcloud/share/mm/WeiXinApiManager;->access$500(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto/16 :goto_c

    .line 240
    :cond_10
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    .line 241
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_11

    .line 243
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v3, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v4, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pCallbackId:Ljava/lang/String;

    invoke-static {v0, v3, v4, v14}, Lio/dcloud/share/mm/WeiXinApiManager;->access$100(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    return-void

    .line 246
    :cond_11
    iget-object v6, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v7, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    if-eqz v12, :cond_12

    invoke-virtual {v12, v15, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v9, v3

    goto :goto_8

    :cond_12
    move-object v9, v2

    :goto_8
    move-object v12, v0

    move-object v10, v11

    move-object/from16 v11, v17

    invoke-static/range {v6 .. v12}, Lio/dcloud/share/mm/WeiXinApiManager;->access$600(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result v0

    goto :goto_c

    .line 247
    :cond_13
    const-string v0, "musicVideo"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_d

    .line 250
    :cond_14
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v3, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v4, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pCallbackId:Ljava/lang/String;

    const/16 v6, -0x64

    invoke-static {v0, v3, v4, v6}, Lio/dcloud/share/mm/WeiXinApiManager;->access$100(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_6

    return-void

    :catch_4
    move-exception v0

    goto :goto_9

    :catch_5
    move-exception v0

    const/4 v5, 0x2

    :goto_9
    const/4 v15, 0x0

    const/16 v19, 0x1

    :goto_a
    move-object v3, v2

    move-object v4, v3

    move-object v6, v4

    move-object v14, v8

    const/4 v8, 0x0

    goto/16 :goto_15

    :cond_15
    move-object/from16 v17, v12

    move-object v0, v15

    move-object/from16 v12, v16

    const/4 v5, 0x2

    const/4 v15, 0x0

    const/16 v19, 0x1

    .line 253
    :try_start_d
    invoke-static {v9}, Lio/dcloud/common/util/PdrUtil;->isEmpty(Ljava/lang/Object;)Z

    move-result v3
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_d

    if-nez v3, :cond_17

    .line 254
    :try_start_e
    iget-object v6, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v7, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    if-eqz v12, :cond_16

    invoke-virtual {v12, v15, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v10, v0

    goto :goto_b

    :cond_16
    move-object v10, v2

    :goto_b
    move-object/from16 v12, v17

    invoke-static/range {v6 .. v12}, Lio/dcloud/share/mm/WeiXinApiManager;->access$500(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_6

    :goto_c
    move v15, v0

    :goto_d
    move-object v0, v2

    move-object v4, v0

    move-object v6, v4

    move-object v14, v8

    const/4 v7, 0x0

    const/4 v8, 0x0

    goto/16 :goto_12

    :catch_6
    move-exception v0

    goto :goto_a

    :cond_17
    if-eqz v0, :cond_1a

    .line 255
    :try_start_f
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_1a

    .line 256
    invoke-virtual {v0, v15}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v3
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_d

    if-eqz v12, :cond_19

    .line 257
    :try_start_10
    invoke-virtual {v12, v15}, Lorg/json/JSONArray;->isNull(I)Z

    move-result v4

    if-eqz v4, :cond_18

    goto :goto_f

    :cond_18
    invoke-virtual {v12, v15}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v4
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_7

    goto :goto_10

    :catch_7
    move-exception v0

    move-object v4, v2

    move-object v6, v4

    move-object v14, v8

    const/4 v8, 0x0

    :goto_e
    move-object v2, v3

    move-object v3, v6

    goto/16 :goto_15

    :cond_19
    :goto_f
    move-object v4, v3

    .line 258
    :goto_10
    :try_start_11
    iget-object v6, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v6}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v6

    invoke-interface {v6}, Lio/dcloud/common/DHInterface/IFrameView;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v6

    iget-object v7, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v7}, Lio/dcloud/common/DHInterface/IWebview;->obtainFullUrl()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7, v3}, Lio/dcloud/common/DHInterface/IApp;->convert2AbsFullPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_b

    .line 259
    :try_start_12
    iget-object v7, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v7}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v7

    invoke-interface {v7}, Lio/dcloud/common/DHInterface/IFrameView;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v7

    iget-object v9, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v9}, Lio/dcloud/common/DHInterface/IWebview;->obtainFullUrl()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v7, v9, v4}, Lio/dcloud/common/DHInterface/IApp;->convert2AbsFullPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 260
    iget-object v7, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v7}, Lio/dcloud/common/DHInterface/IWebview;->obtainFrameView()Lio/dcloud/common/DHInterface/IFrameView;

    move-result-object v7

    invoke-interface {v7}, Lio/dcloud/common/DHInterface/IFrameView;->obtainApp()Lio/dcloud/common/DHInterface/IApp;

    move-result-object v7

    invoke-interface {v7}, Lio/dcloud/common/DHInterface/IApp;->obtainRunningAppMode()B

    move-result v7
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_a

    move-object/from16 v16, v12

    .line 261
    :try_start_13
    iget-object v12, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v13, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v9, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pCallbackId:Ljava/lang/String;
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_9

    move-object v15, v0

    move-object v14, v8

    move-object/from16 v18, v9

    const/4 v8, 0x0

    :try_start_14
    invoke-static/range {v12 .. v18}, Lio/dcloud/share/mm/WeiXinApiManager;->access$200(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;Lorg/json/JSONArray;Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_8

    move v15, v0

    move-object v0, v2

    move-object v2, v3

    goto :goto_12

    :catch_8
    move-exception v0

    goto :goto_11

    :catch_9
    move-exception v0

    move-object v14, v8

    const/4 v8, 0x0

    :goto_11
    move-object v15, v3

    move-object v3, v2

    move-object v2, v15

    move v15, v7

    goto :goto_15

    :catch_a
    move-exception v0

    move-object v14, v8

    const/4 v8, 0x0

    move-object v15, v3

    move-object v3, v2

    move-object v2, v15

    goto :goto_14

    :catch_b
    move-exception v0

    move-object v14, v8

    const/4 v8, 0x0

    move-object v6, v2

    const/4 v15, 0x0

    goto :goto_e

    :cond_1a
    move-object v14, v8

    move-object/from16 v12, v17

    const/4 v8, 0x0

    .line 263
    :try_start_15
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    invoke-static {v0, v14, v11, v12}, Lio/dcloud/share/mm/WeiXinApiManager;->access$000(Lio/dcloud/share/mm/WeiXinApiManager;Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_c

    move v15, v0

    move-object v0, v2

    move-object v4, v0

    move-object v6, v4

    const/4 v7, 0x0

    :goto_12
    move-object/from16 v24, v0

    move-object/from16 v23, v6

    move/from16 v25, v7

    move v6, v15

    goto :goto_16

    :catch_c
    move-exception v0

    goto :goto_13

    :catch_d
    move-exception v0

    move-object v14, v8

    const/4 v8, 0x0

    goto :goto_13

    :catch_e
    move-exception v0

    move-object v14, v8

    const/4 v5, 0x2

    const/4 v8, 0x0

    const/16 v19, 0x1

    :goto_13
    move-object v3, v2

    move-object v4, v3

    move-object v6, v4

    :goto_14
    const/4 v15, 0x0

    .line 266
    :goto_15
    :try_start_16
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    move-object/from16 v24, v3

    move-object/from16 v23, v6

    move/from16 v25, v15

    const/4 v6, 0x0

    :goto_16
    move-object/from16 v21, v2

    move-object/from16 v22, v4

    const-wide/16 v2, 0x1f4

    if-nez v6, :cond_1b

    .line 269
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainWindowView()Landroid/view/ViewGroup;

    move-result-object v0

    new-instance v4, Lio/dcloud/share/mm/WeiXinApiManager$2$1;

    invoke-direct {v4, v1}, Lio/dcloud/share/mm/WeiXinApiManager$2$1;-><init>(Lio/dcloud/share/mm/WeiXinApiManager$2;)V

    invoke-virtual {v0, v4, v2, v3}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_17

    .line 277
    :cond_1b
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v0

    instance-of v0, v0, Lio/dcloud/common/DHInterface/IActivityHandler;

    if-eqz v0, :cond_1c

    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->getActivity()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lio/dcloud/common/DHInterface/IActivityHandler;

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IActivityHandler;->isMultiProcessMode()Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 278
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v2, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v3, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pCallbackId:Ljava/lang/String;

    move-object/from16 v17, v0

    move-object/from16 v18, v2

    move-object/from16 v19, v3

    move-object/from16 v20, v14

    invoke-static/range {v17 .. v25}, Lio/dcloud/share/mm/WeiXinApiManager;->access$700(Lio/dcloud/share/mm/WeiXinApiManager;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Req;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    goto :goto_17

    .line 281
    :cond_1c
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    invoke-static {v0}, Lio/dcloud/share/mm/WeiXinApiManager;->access$800(Lio/dcloud/share/mm/WeiXinApiManager;)Lcom/tencent/mm/opensdk/openapi/IWXAPI;

    move-result-object v0

    invoke-interface {v0, v14}, Lcom/tencent/mm/opensdk/openapi/IWXAPI;->sendReq(Lcom/tencent/mm/opensdk/modelbase/BaseReq;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 282
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v4, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v4}, Lio/dcloud/common/DHInterface/IWebview;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v0, v4}, Lio/dcloud/share/mm/WeiXinApiManager;->access$900(Lio/dcloud/share/mm/WeiXinApiManager;Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 283
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v0, v0, Lio/dcloud/share/mm/WeiXinApiManager;->sSendCallbackMessageListener:Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;

    invoke-static {v0}, Lio/dcloud/common/DHInterface/FeatureMessageDispatcher;->registerListener(Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;)V

    .line 284
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->this$0:Lio/dcloud/share/mm/WeiXinApiManager;

    iget-object v2, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v3, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pCallbackId:Ljava/lang/String;

    new-array v4, v5, [Ljava/lang/Object;

    aput-object v2, v4, v8

    aput-object v3, v4, v19

    invoke-static {v0, v4}, Lio/dcloud/share/mm/WeiXinApiManager;->access$1000(Lio/dcloud/share/mm/WeiXinApiManager;[Ljava/lang/Object;)V

    goto :goto_17

    .line 286
    :cond_1d
    iget-object v0, v1, Lio/dcloud/share/mm/WeiXinApiManager$2;->val$pWebViewImpl:Lio/dcloud/common/DHInterface/IWebview;

    invoke-interface {v0}, Lio/dcloud/common/DHInterface/IWebview;->obtainWindowView()Landroid/view/ViewGroup;

    move-result-object v0

    new-instance v4, Lio/dcloud/share/mm/WeiXinApiManager$2$2;

    invoke-direct {v4, v1}, Lio/dcloud/share/mm/WeiXinApiManager$2$2;-><init>(Lio/dcloud/share/mm/WeiXinApiManager$2;)V

    invoke-virtual {v0, v4, v2, v3}, Landroid/view/ViewGroup;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_f

    goto :goto_17

    :catch_f
    move-exception v0

    .line 295
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_17
    return-void
.end method

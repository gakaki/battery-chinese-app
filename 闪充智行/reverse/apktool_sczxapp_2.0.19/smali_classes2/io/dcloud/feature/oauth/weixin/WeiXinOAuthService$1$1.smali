.class Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;
.super Ljava/lang/Object;
.source "WeiXinOAuthService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->onReceiver(Ljava/lang/Object;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

.field final synthetic val$msg:Ljava/lang/Object;


# direct methods
.method constructor <init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 110
    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iput-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->val$msg:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 113
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->val$msg:Ljava/lang/Object;

    instance-of v1, v0, Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Resp;

    if-eqz v1, :cond_0

    .line 114
    check-cast v0, Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Resp;

    iget v0, v0, Lcom/tencent/mm/opensdk/modelmsg/SendMessageToWX$Resp;->errCode:I

    .line 115
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v1, v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object v2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v2, v2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$000(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v2

    iget-object v3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v3, v3, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$100(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3, v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$200(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    .line 117
    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->val$msg:Ljava/lang/Object;

    instance-of v0, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Resp;

    if-eqz v0, :cond_8

    .line 118
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$302(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Z)Z

    .line 119
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->val$msg:Ljava/lang/Object;

    check-cast v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Resp;

    .line 120
    iget-object v2, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Resp;->code:Ljava/lang/String;

    .line 121
    iget-object v3, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Resp;->state:Ljava/lang/String;

    .line 124
    iget-object v4, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v4, v4, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v4}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$400(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Z

    move-result v4

    const-string v5, "state"

    const/4 v6, 0x0

    if-eqz v4, :cond_3

    .line 125
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v1, v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v1, v6}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$402(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Z)Z

    .line 126
    iget v1, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Resp;->errCode:I

    if-nez v1, :cond_2

    .line 127
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 129
    :try_start_0
    iget-object v4, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v4, v4, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v4}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$500(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "snsapi_userinfo"

    const-string v7, "scope"

    if-nez v4, :cond_1

    goto :goto_0

    :cond_1
    :try_start_1
    iget-object v4, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v4, v4, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v4}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$600(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_0
    invoke-virtual {v1, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 130
    invoke-virtual {v1, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 131
    const-string v3, "code"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 132
    const-string v2, "lang"

    iget-object v3, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Resp;->lang:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 133
    const-string v2, "country"

    iget-object v0, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Resp;->country:Ljava/lang/String;

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 134
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$700(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v2

    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$800(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    sget v5, Lio/dcloud/common/util/JSUtil;->OK:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    .line 140
    :cond_2
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v1, v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object v2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v2, v2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$900(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v2

    iget-object v3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v3, v3, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$1000(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;

    move-result-object v3

    iget v0, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Resp;->errCode:I

    invoke-static {v1, v2, v3, v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$200(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    .line 142
    :catch_0
    :goto_1
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->sLoginMessageListener:Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;

    invoke-static {v0}, Lio/dcloud/common/DHInterface/FeatureMessageDispatcher;->unregisterListener(Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;)V

    return-void

    :cond_3
    const/4 v4, 0x0

    if-eqz v2, :cond_4

    const/4 v7, 0x3

    .line 146
    new-array v7, v7, [Ljava/lang/Object;

    sget-object v8, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appId:Ljava/lang/String;

    aput-object v8, v7, v6

    sget-object v8, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->appSecret:Ljava/lang/String;

    aput-object v8, v7, v1

    const/4 v1, 0x2

    aput-object v2, v7, v1

    const-string v1, "https://api.weixin.qq.com/sns/oauth2/access_token?appid=%s&secret=%s&code=%s&grant_type=authorization_code"

    invoke-static {v1, v7}, Lio/dcloud/common/util/StringUtil;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 147
    iget-object v2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v2, v2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v2, v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$1100(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 149
    invoke-static {v1}, Lio/dcloud/common/util/JSONUtil;->createJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    goto :goto_2

    :cond_4
    move-object v1, v4

    :cond_5
    :goto_2
    if-nez v4, :cond_6

    .line 154
    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v1, v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object v2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v2, v2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$1200(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v2

    iget-object v3, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v3, v3, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$1300(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;

    move-result-object v3

    iget v0, v0, Lcom/tencent/mm/opensdk/modelmsg/SendAuth$Resp;->errCode:I

    invoke-static {v1, v2, v3, v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$200(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    goto :goto_3

    .line 155
    :cond_6
    const-string v0, "errcode"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 157
    invoke-static {v4, v0}, Lio/dcloud/common/util/JSONUtil;->getInt(Lorg/json/JSONObject;Ljava/lang/String;)I

    move-result v0

    .line 158
    const-string v1, "errmsg"

    invoke-static {v4, v1}, Lio/dcloud/common/util/JSONUtil;->getString(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, -0x64

    .line 159
    invoke-static {v2, v1, v0}, Lio/dcloud/common/constant/DOMException;->toJSON(ILjava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    .line 160
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$1400(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v3

    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$1500(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;

    move-result-object v4

    sget v6, Lio/dcloud/common/util/JSUtil;->ERROR:I

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-static/range {v3 .. v8}, Lio/dcloud/common/util/JSUtil;->execCallback(Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;Ljava/lang/String;IZZ)V

    goto :goto_3

    .line 174
    :cond_7
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    const-string v2, "authResult"

    invoke-static {v0, v2, v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$1600(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Ljava/lang/String;Ljava/lang/String;)V

    .line 175
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v0, v5, v3}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$1700(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-virtual {v0}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->initUserInfo()Z

    .line 178
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v1, v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$1800(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Lio/dcloud/common/DHInterface/IWebview;

    move-result-object v1

    iget-object v2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v2, v2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$1900(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v1, v2, v6}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$200(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;Lio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;I)V

    .line 180
    :goto_3
    iget-object v0, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object v0, v0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->sLoginMessageListener:Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;

    invoke-static {v0}, Lio/dcloud/common/DHInterface/FeatureMessageDispatcher;->unregisterListener(Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;)V

    :cond_8
    return-void
.end method

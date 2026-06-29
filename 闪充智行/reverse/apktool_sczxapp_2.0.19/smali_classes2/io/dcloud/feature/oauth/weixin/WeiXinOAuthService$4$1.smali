.class Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;
.super Ljava/lang/Object;
.source "WeiXinOAuthService.java"

# interfaces
.implements Lio/dcloud/common/DHInterface/ISysEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

.field final synthetic val$app:Lio/dcloud/common/DHInterface/IApp;


# direct methods
.method constructor <init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;Lio/dcloud/common/DHInterface/IApp;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 356
    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    iput-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;->val$app:Lio/dcloud/common/DHInterface/IApp;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onExecute(Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;Ljava/lang/Object;)Z
    .locals 3

    .line 362
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "isLoginReceiver1 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    iget-object p2, p2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {p2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$300(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Z

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WeiXinOAuthService"

    invoke-static {p2, p1}, Lio/dcloud/common/adapter/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    iget-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    iget-object p1, p1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {p1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$300(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Z

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 364
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "isLoginReceiver2 "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    iget-object v1, v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-static {v1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->access$300(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)Z

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1}, Lio/dcloud/common/adapter/util/Logger;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    iget-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    iget-object p1, p1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    iget-object p2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    iget-object p2, p2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    const/4 v1, -0x2

    sget-object v2, Lio/dcloud/common/constant/DOMException;->MSG_USER_CANCEL:Ljava/lang/String;

    invoke-virtual {p2, v1, v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->getErrorJsonbject(ILjava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    iget-object v1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    iget-object v1, v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$pwebview:Lio/dcloud/common/DHInterface/IWebview;

    iget-object v2, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;->this$1:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;

    iget-object v2, v2, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4;->val$callbackId:Ljava/lang/String;

    invoke-virtual {p1, p2, v0, v1, v2}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;->onLoginFinished(Lorg/json/JSONObject;ZLio/dcloud/common/DHInterface/IWebview;Ljava/lang/String;)V

    .line 368
    :cond_0
    iget-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$4$1;->val$app:Lio/dcloud/common/DHInterface/IApp;

    if-eqz p1, :cond_1

    .line 369
    sget-object p2, Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;->onResume:Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;

    invoke-interface {p1, p0, p2}, Lio/dcloud/common/DHInterface/IApp;->unregisterSysEventListener(Lio/dcloud/common/DHInterface/ISysEventListener;Lio/dcloud/common/DHInterface/ISysEventListener$SysEventType;)V

    :cond_1
    return v0
.end method

.class Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;
.super Ljava/lang/Object;
.source "WeiXinOAuthService.java"

# interfaces
.implements Lio/dcloud/common/DHInterface/FeatureMessageDispatcher$MessageListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;


# direct methods
.method constructor <init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;->this$0:Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceiver(Ljava/lang/Object;)V
    .locals 2

    .line 110
    invoke-static {}, Lio/dcloud/common/util/ThreadPool;->self()Lio/dcloud/common/util/ThreadPool;

    move-result-object v0

    new-instance v1, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;

    invoke-direct {v1, p0, p1}, Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1$1;-><init>(Lio/dcloud/feature/oauth/weixin/WeiXinOAuthService$1;Ljava/lang/Object;)V

    const/4 p1, 0x1

    invoke-virtual {v0, v1, p1}, Lio/dcloud/common/util/ThreadPool;->addThreadTask(Ljava/lang/Runnable;Z)V

    return-void
.end method

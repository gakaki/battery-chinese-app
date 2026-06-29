.class Lio/dcloud/feature/igetui/GeTuiOAuthService$3;
.super Lio/dcloud/feature/igetui/PermissionHelper$IPermissionCheckCallback;
.source "GeTuiOAuthService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/igetui/GeTuiOAuthService;->preLogin(Lio/dcloud/common/DHInterface/IWebview;Lorg/json/JSONArray;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/igetui/GeTuiOAuthService;


# direct methods
.method constructor <init>(Lio/dcloud/feature/igetui/GeTuiOAuthService;)V
    .locals 0

    .line 243
    iput-object p1, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$3;->this$0:Lio/dcloud/feature/igetui/GeTuiOAuthService;

    invoke-direct {p0}, Lio/dcloud/feature/igetui/PermissionHelper$IPermissionCheckCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onDone(Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V
    .locals 1

    .line 246
    iget-object v0, p0, Lio/dcloud/feature/igetui/GeTuiOAuthService$3;->this$0:Lio/dcloud/feature/igetui/GeTuiOAuthService;

    invoke-static {v0, p1}, Lio/dcloud/feature/igetui/GeTuiOAuthService;->access$200(Lio/dcloud/feature/igetui/GeTuiOAuthService;Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V

    return-void
.end method

.class Lio/dcloud/feature/igetui/PermissionHelper$1;
.super Ljava/lang/Object;
.source "PermissionHelper.java"

# interfaces
.implements Lio/dcloud/feature/igetui/HttpUtil$IHttpCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lio/dcloud/feature/igetui/PermissionHelper;->updatePermissionInfo(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lio/dcloud/feature/igetui/PermissionHelper;


# direct methods
.method constructor <init>(Lio/dcloud/feature/igetui/PermissionHelper;)V
    .locals 0

    .line 55
    iput-object p1, p0, Lio/dcloud/feature/igetui/PermissionHelper$1;->this$0:Lio/dcloud/feature/igetui/PermissionHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFail(Ljava/lang/Exception;)V
    .locals 0

    .line 86
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method

.method public onSuccess(Ljava/lang/String;)V
    .locals 4

    .line 61
    const-string v0, ""

    .line 63
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 64
    const-string p1, "ret"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 65
    const-string v2, "desc"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 67
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V

    const/4 p1, -0x1

    :goto_0
    if-eqz p1, :cond_0

    .line 74
    iget-object v1, p0, Lio/dcloud/feature/igetui/PermissionHelper$1;->this$0:Lio/dcloud/feature/igetui/PermissionHelper;

    iget-object v1, v1, Lio/dcloud/feature/igetui/PermissionHelper;->lastPermissionCheckResult:Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;

    monitor-enter v1

    .line 75
    :try_start_1
    iget-object v2, p0, Lio/dcloud/feature/igetui/PermissionHelper$1;->this$0:Lio/dcloud/feature/igetui/PermissionHelper;

    iget-object v2, v2, Lio/dcloud/feature/igetui/PermissionHelper;->lastPermissionCheckResult:Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;->threadCheckResult:Z

    .line 76
    iget-object v2, p0, Lio/dcloud/feature/igetui/PermissionHelper$1;->this$0:Lio/dcloud/feature/igetui/PermissionHelper;

    iget-object v2, v2, Lio/dcloud/feature/igetui/PermissionHelper;->lastPermissionCheckResult:Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;

    iput-object v0, v2, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;->threadPermissionDesc:Ljava/lang/String;

    .line 77
    iget-object v0, p0, Lio/dcloud/feature/igetui/PermissionHelper$1;->this$0:Lio/dcloud/feature/igetui/PermissionHelper;

    iget-object v0, v0, Lio/dcloud/feature/igetui/PermissionHelper;->lastPermissionCheckResult:Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;

    iput p1, v0, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;->threadPermissionCode:I

    .line 78
    monitor-exit v1

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1

    :cond_0
    :goto_1
    return-void
.end method

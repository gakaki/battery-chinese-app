.class public Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;
.super Ljava/lang/Object;
.source "PermissionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/igetui/PermissionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "PermissionCheckResult"
.end annotation


# instance fields
.field public threadCheckResult:Z

.field public threadPermissionCode:I

.field public threadPermissionDesc:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 117
    iput-boolean v0, p0, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;->threadCheckResult:Z

    .line 122
    const-string v0, ""

    iput-object v0, p0, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;->threadPermissionDesc:Ljava/lang/String;

    const/4 v0, 0x0

    .line 126
    iput v0, p0, Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;->threadPermissionCode:I

    return-void
.end method

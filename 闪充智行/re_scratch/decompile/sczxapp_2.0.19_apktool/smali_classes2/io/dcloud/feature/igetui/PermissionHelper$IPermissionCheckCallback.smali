.class public abstract Lio/dcloud/feature/igetui/PermissionHelper$IPermissionCheckCallback;
.super Ljava/lang/Object;
.source "PermissionHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/igetui/PermissionHelper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "IPermissionCheckCallback"
.end annotation


# instance fields
.field private hashCallDone:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 138
    iput-boolean v0, p0, Lio/dcloud/feature/igetui/PermissionHelper$IPermissionCheckCallback;->hashCallDone:Z

    return-void
.end method


# virtual methods
.method public declared-synchronized callDone(Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V
    .locals 1

    monitor-enter p0

    .line 146
    :try_start_0
    iget-boolean v0, p0, Lio/dcloud/feature/igetui/PermissionHelper$IPermissionCheckCallback;->hashCallDone:Z

    if-nez v0, :cond_0

    .line 147
    invoke-virtual {p0, p1}, Lio/dcloud/feature/igetui/PermissionHelper$IPermissionCheckCallback;->onDone(Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V

    const/4 p1, 0x1

    .line 148
    iput-boolean p1, p0, Lio/dcloud/feature/igetui/PermissionHelper$IPermissionCheckCallback;->hashCallDone:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 150
    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public onDone(Lio/dcloud/feature/igetui/PermissionHelper$PermissionCheckResult;)V
    .locals 0

    return-void
.end method

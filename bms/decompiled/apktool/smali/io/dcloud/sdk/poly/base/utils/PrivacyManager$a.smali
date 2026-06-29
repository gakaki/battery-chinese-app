.class public Lio/dcloud/sdk/poly/base/utils/PrivacyManager$a;
.super Lio/dcloud/sdk/core/DCloudAOLManager$PrivacyConfig;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/sdk/poly/base/utils/PrivacyManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field private isAllowPrivacy:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lio/dcloud/sdk/core/DCloudAOLManager$PrivacyConfig;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lio/dcloud/sdk/poly/base/utils/PrivacyManager$a;->isAllowPrivacy:Z

    return-void
.end method


# virtual methods
.method public getAndroidId()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getImeis()[Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getImsi()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getMacAddress()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public isAllowPrivacy()Z
    .locals 1

    iget-boolean v0, p0, Lio/dcloud/sdk/poly/base/utils/PrivacyManager$a;->isAllowPrivacy:Z

    return v0
.end method

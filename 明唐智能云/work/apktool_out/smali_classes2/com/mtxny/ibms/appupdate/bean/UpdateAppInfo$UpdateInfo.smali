.class public Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;
.super Ljava/lang/Object;
.source "UpdateAppInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "UpdateInfo"
.end annotation


# instance fields
.field public appname:Ljava/lang/String;

.field public lastForce:Ljava/lang/String;

.field public serverFlag:Ljava/lang/String;

.field public serverVersion:Ljava/lang/String;

.field public updateurl:Ljava/lang/String;

.field public upgradeinfo:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAppname()Ljava/lang/String;
    .locals 1

    .line 22
    iget-object v0, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;->appname:Ljava/lang/String;

    return-object v0
.end method

.method public getLastForce()Ljava/lang/String;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;->lastForce:Ljava/lang/String;

    return-object v0
.end method

.method public getServerFlag()Ljava/lang/String;
    .locals 1

    .line 38
    iget-object v0, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;->serverFlag:Ljava/lang/String;

    return-object v0
.end method

.method public getServerVersion()Ljava/lang/String;
    .locals 1

    .line 30
    iget-object v0, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;->serverVersion:Ljava/lang/String;

    return-object v0
.end method

.method public getUpdateurl()Ljava/lang/String;
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;->updateurl:Ljava/lang/String;

    return-object v0
.end method

.method public getUpgradeinfo()Ljava/lang/String;
    .locals 1

    .line 62
    iget-object v0, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;->upgradeinfo:Ljava/lang/String;

    return-object v0
.end method

.method public setAppname(Ljava/lang/String;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;->appname:Ljava/lang/String;

    return-void
.end method

.method public setLastForce(Ljava/lang/String;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;->lastForce:Ljava/lang/String;

    return-void
.end method

.method public setServerFlag(Ljava/lang/String;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;->serverFlag:Ljava/lang/String;

    return-void
.end method

.method public setServerVersion(Ljava/lang/String;)V
    .locals 0

    .line 34
    iput-object p1, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;->serverVersion:Ljava/lang/String;

    return-void
.end method

.method public setUpdateurl(Ljava/lang/String;)V
    .locals 0

    .line 58
    iput-object p1, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;->updateurl:Ljava/lang/String;

    return-void
.end method

.method public setUpgradeinfo(Ljava/lang/String;)V
    .locals 0

    .line 66
    iput-object p1, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;->upgradeinfo:Ljava/lang/String;

    return-void
.end method

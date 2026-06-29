.class public Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo;
.super Ljava/lang/Object;
.source "UpdateAppInfo.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;
    }
.end annotation


# instance fields
.field public data:Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;

.field public error_code:Ljava/lang/Integer;

.field public error_msg:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getData()Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;
    .locals 1

    .line 71
    iget-object v0, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo;->data:Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;

    return-object v0
.end method

.method public getError_code()Ljava/lang/Integer;
    .locals 1

    .line 79
    iget-object v0, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo;->error_code:Ljava/lang/Integer;

    return-object v0
.end method

.method public getError_msg()Ljava/lang/String;
    .locals 1

    .line 87
    iget-object v0, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo;->error_msg:Ljava/lang/String;

    return-object v0
.end method

.method public setData(Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;)V
    .locals 0

    .line 75
    iput-object p1, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo;->data:Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo$UpdateInfo;

    return-void
.end method

.method public setError_code(Ljava/lang/Integer;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo;->error_code:Ljava/lang/Integer;

    return-void
.end method

.method public setError_msg(Ljava/lang/String;)V
    .locals 0

    .line 91
    iput-object p1, p0, Lcom/mtxny/ibms/appupdate/bean/UpdateAppInfo;->error_msg:Ljava/lang/String;

    return-void
.end method

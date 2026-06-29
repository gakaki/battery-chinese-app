.class public Lcom/mtxny/ibms/bean/DeviceInfoBean;
.super Ljava/lang/Object;
.source "DeviceInfoBean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;
    }
.end annotation


# instance fields
.field private code:Ljava/lang/String;

.field private data:Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

.field private message:Ljava/lang/String;

.field private result:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 24
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getData()Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;
    .locals 1

    .line 40
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean;->data:Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 16
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 32
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean;->result:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 28
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean;->code:Ljava/lang/String;

    return-void
.end method

.method public setData(Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;)V
    .locals 0

    .line 44
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean;->data:Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 20
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean;->message:Ljava/lang/String;

    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean;->result:Ljava/lang/String;

    return-void
.end method

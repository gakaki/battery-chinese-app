.class public Lcom/mtxny/ibms/bean/MileageBean;
.super Ljava/lang/Object;
.source "MileageBean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/MileageBean$MileageDataData;,
        Lcom/mtxny/ibms/bean/MileageBean$MileageData;
    }
.end annotation


# instance fields
.field private code:Ljava/lang/String;

.field private data:Lcom/mtxny/ibms/bean/MileageBean$MileageData;

.field private message:Ljava/lang/String;

.field private result:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCode()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/mtxny/ibms/bean/MileageBean;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getData()Lcom/mtxny/ibms/bean/MileageBean$MileageData;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/mtxny/ibms/bean/MileageBean;->data:Lcom/mtxny/ibms/bean/MileageBean$MileageData;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/mtxny/ibms/bean/MileageBean;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 25
    iget-object v0, p0, Lcom/mtxny/ibms/bean/MileageBean;->result:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 21
    iput-object p1, p0, Lcom/mtxny/ibms/bean/MileageBean;->code:Ljava/lang/String;

    return-void
.end method

.method public setData(Lcom/mtxny/ibms/bean/MileageBean$MileageData;)V
    .locals 0

    .line 37
    iput-object p1, p0, Lcom/mtxny/ibms/bean/MileageBean;->data:Lcom/mtxny/ibms/bean/MileageBean$MileageData;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 45
    iput-object p1, p0, Lcom/mtxny/ibms/bean/MileageBean;->message:Ljava/lang/String;

    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 29
    iput-object p1, p0, Lcom/mtxny/ibms/bean/MileageBean;->result:Ljava/lang/String;

    return-void
.end method

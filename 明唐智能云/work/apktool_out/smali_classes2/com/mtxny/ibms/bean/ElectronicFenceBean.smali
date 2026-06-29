.class public Lcom/mtxny/ibms/bean/ElectronicFenceBean;
.super Ljava/lang/Object;
.source "ElectronicFenceBean.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;
    }
.end annotation


# instance fields
.field private code:Ljava/lang/String;

.field private data:Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;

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

    .line 123
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->code:Ljava/lang/String;

    return-object v0
.end method

.method public getData()Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->data:Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;

    return-object v0
.end method

.method public getMessage()Ljava/lang/String;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->message:Ljava/lang/String;

    return-object v0
.end method

.method public getResult()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->result:Ljava/lang/String;

    return-object v0
.end method

.method public setCode(Ljava/lang/String;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->code:Ljava/lang/String;

    return-void
.end method

.method public setData(Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;)V
    .locals 0

    .line 143
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->data:Lcom/mtxny/ibms/bean/ElectronicFenceBean$DataBean;

    return-void
.end method

.method public setMessage(Ljava/lang/String;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->message:Ljava/lang/String;

    return-void
.end method

.method public setResult(Ljava/lang/String;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/mtxny/ibms/bean/ElectronicFenceBean;->result:Ljava/lang/String;

    return-void
.end method

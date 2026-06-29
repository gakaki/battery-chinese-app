.class public Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;
.super Ljava/lang/Object;
.source "AlarmInfoBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ItemBean"
.end annotation


# instance fields
.field private content:Ljava/lang/String;

.field private createtime:Ljava/lang/String;

.field private device_id:Ljava/lang/String;

.field private device_number:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private imei:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private number:Ljava/lang/String;

.field private status:I

.field private title:Ljava/lang/String;

.field private type:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getContent()Ljava/lang/String;
    .locals 1

    .line 128
    iget-object v0, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->content:Ljava/lang/String;

    return-object v0
.end method

.method public getCreatetime()Ljava/lang/String;
    .locals 1

    .line 120
    iget-object v0, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->createtime:Ljava/lang/String;

    return-object v0
.end method

.method public getDevice_id()Ljava/lang/String;
    .locals 1

    .line 96
    iget-object v0, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->device_id:Ljava/lang/String;

    return-object v0
.end method

.method public getDevice_number()Ljava/lang/String;
    .locals 1

    .line 136
    iget-object v0, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->device_number:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 80
    iget-object v0, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getImei()Ljava/lang/String;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->imei:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNumber()Ljava/lang/String;
    .locals 1

    .line 104
    iget-object v0, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->number:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    .line 112
    iget v0, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->status:I

    return v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .line 160
    iget-object v0, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    .line 88
    iget-object v0, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->type:Ljava/lang/String;

    return-object v0
.end method

.method public setContent(Ljava/lang/String;)V
    .locals 0

    .line 132
    iput-object p1, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->content:Ljava/lang/String;

    return-void
.end method

.method public setCreatetime(Ljava/lang/String;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->createtime:Ljava/lang/String;

    return-void
.end method

.method public setDevice_id(Ljava/lang/String;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->device_id:Ljava/lang/String;

    return-void
.end method

.method public setDevice_number(Ljava/lang/String;)V
    .locals 0

    .line 140
    iput-object p1, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->device_number:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 84
    iput-object p1, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->id:Ljava/lang/String;

    return-void
.end method

.method public setImei(Ljava/lang/String;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->imei:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 148
    iput-object p1, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->name:Ljava/lang/String;

    return-void
.end method

.method public setNumber(Ljava/lang/String;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->number:Ljava/lang/String;

    return-void
.end method

.method public setStatus(I)V
    .locals 0

    .line 116
    iput p1, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->status:I

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    .line 164
    iput-object p1, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->title:Ljava/lang/String;

    return-void
.end method

.method public setType(Ljava/lang/String;)V
    .locals 0

    .line 92
    iput-object p1, p0, Lcom/mtxny/ibms/bean/AlarmInfoBean$DataBean$ItemBean;->type:Ljava/lang/String;

    return-void
.end method

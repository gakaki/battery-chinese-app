.class public Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;
.super Ljava/lang/Object;
.source "DeviceInfoBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/DeviceInfoBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DeviceInfoData"
.end annotation


# instance fields
.field private accState:Ljava/lang/String;

.field private active_time:Ljava/lang/String;

.field private app_show_soc:Ljava/lang/String;

.field private area:Ljava/lang/String;

.field private chCur:Ljava/lang/String;

.field private dChCur:Ljava/lang/String;

.field private deviceType:Ljava/lang/String;

.field private exit_time:Ljava/lang/String;

.field private expire:Ljava/lang/String;

.field private gnss:Ljava/lang/String;

.field private iccid:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private imei:Ljava/lang/String;

.field private is_soft:Ljava/lang/String;

.field private lat:Ljava/lang/String;

.field private live:Ljava/lang/String;

.field private lng:Ljava/lang/String;

.field private locateType:Ljava/lang/String;

.field private locatetime:Ljava/lang/String;

.field private model:Ljava/lang/String;

.field private name:Ljava/lang/String;

.field private number:Ljava/lang/String;

.field private rssi:Ljava/lang/String;

.field private soc:Ljava/lang/String;

.field private status_title:Ljava/lang/String;

.field private theftState:Ljava/lang/String;

.field final synthetic this$0:Lcom/mtxny/ibms/bean/DeviceInfoBean;

.field private volt:Ljava/lang/String;

.field private workState:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/bean/DeviceInfoBean;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->this$0:Lcom/mtxny/ibms/bean/DeviceInfoBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getAccState()Ljava/lang/String;
    .locals 1

    .line 105
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->accState:Ljava/lang/String;

    return-object v0
.end method

.method public getActive_time()Ljava/lang/String;
    .locals 1

    .line 181
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->active_time:Ljava/lang/String;

    return-object v0
.end method

.method public getApp_show_soc()Ljava/lang/String;
    .locals 1

    .line 295
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->app_show_soc:Ljava/lang/String;

    return-object v0
.end method

.method public getArea()Ljava/lang/String;
    .locals 1

    .line 245
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->area:Ljava/lang/String;

    return-object v0
.end method

.method public getChCur()Ljava/lang/String;
    .locals 1

    .line 283
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->chCur:Ljava/lang/String;

    return-object v0
.end method

.method public getDeviceType()Ljava/lang/String;
    .locals 1

    .line 221
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->deviceType:Ljava/lang/String;

    return-object v0
.end method

.method public getExit_time()Ljava/lang/String;
    .locals 1

    .line 189
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->exit_time:Ljava/lang/String;

    return-object v0
.end method

.method public getExpire()Ljava/lang/String;
    .locals 1

    .line 173
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->expire:Ljava/lang/String;

    return-object v0
.end method

.method public getGnss()Ljava/lang/String;
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->gnss:Ljava/lang/String;

    return-object v0
.end method

.method public getIccid()Ljava/lang/String;
    .locals 1

    .line 253
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->iccid:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 117
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getImei()Ljava/lang/String;
    .locals 1

    .line 165
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->imei:Ljava/lang/String;

    return-object v0
.end method

.method public getIs_soft()Ljava/lang/String;
    .locals 1

    .line 281
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->is_soft:Ljava/lang/String;

    return-object v0
.end method

.method public getLat()Ljava/lang/String;
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->lat:Ljava/lang/String;

    return-object v0
.end method

.method public getLive()Ljava/lang/String;
    .locals 1

    .line 197
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->live:Ljava/lang/String;

    return-object v0
.end method

.method public getLng()Ljava/lang/String;
    .locals 1

    .line 213
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->lng:Ljava/lang/String;

    return-object v0
.end method

.method public getLocateType()Ljava/lang/String;
    .locals 1

    .line 269
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->locateType:Ljava/lang/String;

    return-object v0
.end method

.method public getLocatetime()Ljava/lang/String;
    .locals 1

    .line 149
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->locatetime:Ljava/lang/String;

    return-object v0
.end method

.method public getModel()Ljava/lang/String;
    .locals 1

    .line 237
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->model:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNumber()Ljava/lang/String;
    .locals 1

    .line 133
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->number:Ljava/lang/String;

    return-object v0
.end method

.method public getRssi()Ljava/lang/String;
    .locals 1

    .line 141
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->rssi:Ljava/lang/String;

    return-object v0
.end method

.method public getSoc()Ljava/lang/String;
    .locals 1

    .line 291
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->soc:Ljava/lang/String;

    return-object v0
.end method

.method public getStatus_title()Ljava/lang/String;
    .locals 1

    .line 277
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->status_title:Ljava/lang/String;

    return-object v0
.end method

.method public getTheftState()Ljava/lang/String;
    .locals 1

    .line 229
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->theftState:Ljava/lang/String;

    return-object v0
.end method

.method public getVolt()Ljava/lang/String;
    .locals 1

    .line 261
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->volt:Ljava/lang/String;

    return-object v0
.end method

.method public getWorkState()Ljava/lang/String;
    .locals 1

    .line 287
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->workState:Ljava/lang/String;

    return-object v0
.end method

.method public getdChCur()Ljava/lang/String;
    .locals 1

    .line 284
    iget-object v0, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->dChCur:Ljava/lang/String;

    return-object v0
.end method

.method public setAcc(Ljava/lang/String;)V
    .locals 0

    .line 109
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->accState:Ljava/lang/String;

    return-void
.end method

.method public setActive_time(Ljava/lang/String;)V
    .locals 0

    .line 177
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->active_time:Ljava/lang/String;

    return-void
.end method

.method public setArea(Ljava/lang/String;)V
    .locals 0

    .line 241
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->area:Ljava/lang/String;

    return-void
.end method

.method public setDeviceType(Ljava/lang/String;)V
    .locals 0

    .line 217
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->deviceType:Ljava/lang/String;

    return-void
.end method

.method public setExit_time(Ljava/lang/String;)V
    .locals 0

    .line 185
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->exit_time:Ljava/lang/String;

    return-void
.end method

.method public setExpire(Ljava/lang/String;)V
    .locals 0

    .line 169
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->expire:Ljava/lang/String;

    return-void
.end method

.method public setGnss(Ljava/lang/String;)V
    .locals 0

    .line 153
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->gnss:Ljava/lang/String;

    return-void
.end method

.method public setIccid(Ljava/lang/String;)V
    .locals 0

    .line 249
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->iccid:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 113
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->id:Ljava/lang/String;

    return-void
.end method

.method public setImei(Ljava/lang/String;)V
    .locals 0

    .line 161
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->imei:Ljava/lang/String;

    return-void
.end method

.method public setLat(Ljava/lang/String;)V
    .locals 0

    .line 201
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->lat:Ljava/lang/String;

    return-void
.end method

.method public setLive(Ljava/lang/String;)V
    .locals 0

    .line 193
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->live:Ljava/lang/String;

    return-void
.end method

.method public setLng(Ljava/lang/String;)V
    .locals 0

    .line 209
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->lng:Ljava/lang/String;

    return-void
.end method

.method public setLocateType(Ljava/lang/String;)V
    .locals 0

    .line 265
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->locateType:Ljava/lang/String;

    return-void
.end method

.method public setLocatetime(Ljava/lang/String;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->locatetime:Ljava/lang/String;

    return-void
.end method

.method public setModel(Ljava/lang/String;)V
    .locals 0

    .line 233
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->model:Ljava/lang/String;

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 121
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->name:Ljava/lang/String;

    return-void
.end method

.method public setNumber(Ljava/lang/String;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->number:Ljava/lang/String;

    return-void
.end method

.method public setRssi(Ljava/lang/String;)V
    .locals 0

    .line 137
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->rssi:Ljava/lang/String;

    return-void
.end method

.method public setStatus_title(Ljava/lang/String;)V
    .locals 0

    .line 273
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->status_title:Ljava/lang/String;

    return-void
.end method

.method public setTheftState(Ljava/lang/String;)V
    .locals 0

    .line 225
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->theftState:Ljava/lang/String;

    return-void
.end method

.method public setVolt(Ljava/lang/String;)V
    .locals 0

    .line 257
    iput-object p1, p0, Lcom/mtxny/ibms/bean/DeviceInfoBean$DeviceInfoData;->volt:Ljava/lang/String;

    return-void
.end method

.class public Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;
.super Ljava/lang/Object;
.source "TrajectoryBean.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mtxny/ibms/bean/TrajectoryBean;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "TrajectoryDataData"
.end annotation


# instance fields
.field private createtime:Ljava/lang/String;

.field private distance:Ljava/lang/String;

.field private endtime:Ljava/lang/String;

.field private id:Ljava/lang/String;

.field private imei:Ljava/lang/String;

.field private lat:D

.field private lng:D

.field private name:Ljava/lang/String;

.field private number:Ljava/lang/String;

.field private speed:Ljava/lang/String;

.field final synthetic this$0:Lcom/mtxny/ibms/bean/TrajectoryBean;

.field private trade:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/mtxny/ibms/bean/TrajectoryBean;)V
    .locals 0

    .line 81
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->this$0:Lcom/mtxny/ibms/bean/TrajectoryBean;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCreatetime()Ljava/lang/String;
    .locals 1

    .line 163
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->createtime:Ljava/lang/String;

    return-object v0
.end method

.method public getDistance()Ljava/lang/String;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->distance:Ljava/lang/String;

    return-object v0
.end method

.method public getEndtime()Ljava/lang/String;
    .locals 1

    .line 171
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->endtime:Ljava/lang/String;

    return-object v0
.end method

.method public getId()Ljava/lang/String;
    .locals 1

    .line 115
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->id:Ljava/lang/String;

    return-object v0
.end method

.method public getImei()Ljava/lang/String;
    .locals 1

    .line 139
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->imei:Ljava/lang/String;

    return-object v0
.end method

.method public getLat()D
    .locals 2

    .line 143
    iget-wide v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->lat:D

    return-wide v0
.end method

.method public getLng()D
    .locals 2

    .line 151
    iget-wide v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->lng:D

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getNumber()Ljava/lang/String;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->number:Ljava/lang/String;

    return-object v0
.end method

.method public getSpeed()Ljava/lang/String;
    .locals 1

    .line 103
    iget-object v0, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->speed:Ljava/lang/String;

    return-object v0
.end method

.method public setCreatetime(Ljava/lang/String;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->createtime:Ljava/lang/String;

    return-void
.end method

.method public setEndtime(Ljava/lang/String;)V
    .locals 0

    .line 167
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->endtime:Ljava/lang/String;

    return-void
.end method

.method public setId(Ljava/lang/String;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->id:Ljava/lang/String;

    return-void
.end method

.method public setImei(Ljava/lang/String;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->imei:Ljava/lang/String;

    return-void
.end method

.method public setLat(D)V
    .locals 0

    .line 147
    iput-wide p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->lat:D

    return-void
.end method

.method public setLng(D)V
    .locals 0

    .line 155
    iput-wide p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->lng:D

    return-void
.end method

.method public setName(Ljava/lang/String;)V
    .locals 0

    .line 127
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->name:Ljava/lang/String;

    return-void
.end method

.method public setNumber(Ljava/lang/String;)V
    .locals 0

    .line 119
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->number:Ljava/lang/String;

    return-void
.end method

.method public setSpeed(Ljava/lang/String;)V
    .locals 0

    .line 107
    iput-object p1, p0, Lcom/mtxny/ibms/bean/TrajectoryBean$TrajectoryDataData;->speed:Ljava/lang/String;

    return-void
.end method

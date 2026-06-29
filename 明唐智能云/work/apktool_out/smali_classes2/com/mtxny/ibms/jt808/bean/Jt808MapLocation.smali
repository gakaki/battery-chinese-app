.class public Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;
.super Ljava/lang/Object;
.source "Jt808MapLocation.java"


# instance fields
.field private accuracy:F

.field private altitud:D

.field private bearing:F

.field private latitude:D

.field private longitude:D

.field private speed:F

.field private time:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(DDDFFFLjava/lang/String;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-wide p1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->latitude:D

    .line 11
    iput-wide p3, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->longitude:D

    .line 12
    iput-wide p5, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->altitud:D

    .line 13
    iput p7, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->speed:F

    .line 14
    iput p8, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->bearing:F

    .line 15
    iput p9, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->accuracy:F

    .line 16
    iput-object p10, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->time:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAccuracy()F
    .locals 1

    .line 68
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->accuracy:F

    return v0
.end method

.method public getAltitud()D
    .locals 2

    .line 44
    iget-wide v0, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->altitud:D

    return-wide v0
.end method

.method public getBearing()F
    .locals 1

    .line 60
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->bearing:F

    return v0
.end method

.method public getLat()D
    .locals 2

    .line 28
    iget-wide v0, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->latitude:D

    return-wide v0
.end method

.method public getLng()D
    .locals 2

    .line 36
    iget-wide v0, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->longitude:D

    return-wide v0
.end method

.method public getSpeed()F
    .locals 1

    .line 52
    iget v0, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->speed:F

    return v0
.end method

.method public getTime()Ljava/lang/String;
    .locals 1

    .line 76
    iget-object v0, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->time:Ljava/lang/String;

    return-object v0
.end method

.method public setAccuracy(F)V
    .locals 0

    .line 72
    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->accuracy:F

    return-void
.end method

.method public setAltitud(D)V
    .locals 0

    .line 48
    iput-wide p1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->altitud:D

    return-void
.end method

.method public setBearing(F)V
    .locals 0

    .line 64
    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->bearing:F

    return-void
.end method

.method public setLat(D)V
    .locals 0

    .line 32
    iput-wide p1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->latitude:D

    return-void
.end method

.method public setLng(D)V
    .locals 0

    .line 40
    iput-wide p1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->longitude:D

    return-void
.end method

.method public setSpeed(F)V
    .locals 0

    .line 56
    iput p1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->speed:F

    return-void
.end method

.method public setTime(Ljava/lang/String;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->time:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 85
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Jt808MapLocation{latitude="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->latitude:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", longitude="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->longitude:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", altitud="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->altitud:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", speed="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->speed:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", bearing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->bearing:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", accuracy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->accuracy:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", time=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mtxny/ibms/jt808/bean/Jt808MapLocation;->time:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x27

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.class public Lcom/autonavi/base/amap/mapcore/LinkInfo;
.super Ljava/lang/Object;
.source "LinkInfo.java"


# instance fields
.field private length:I

.field private state:I

.field private time:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/autonavi/base/amap/mapcore/LinkInfo;->state:I

    iput v0, p0, Lcom/autonavi/base/amap/mapcore/LinkInfo;->time:I

    iput v0, p0, Lcom/autonavi/base/amap/mapcore/LinkInfo;->length:I

    return-void
.end method


# virtual methods
.method public getLength()I
    .locals 1

    iget v0, p0, Lcom/autonavi/base/amap/mapcore/LinkInfo;->length:I

    return v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/autonavi/base/amap/mapcore/LinkInfo;->state:I

    return v0
.end method

.method public getTime()I
    .locals 1

    iget v0, p0, Lcom/autonavi/base/amap/mapcore/LinkInfo;->time:I

    return v0
.end method

.method public setLength(I)V
    .locals 0

    iput p1, p0, Lcom/autonavi/base/amap/mapcore/LinkInfo;->length:I

    return-void
.end method

.method public setState(I)V
    .locals 0

    iput p1, p0, Lcom/autonavi/base/amap/mapcore/LinkInfo;->state:I

    return-void
.end method

.method public setTime(I)V
    .locals 0

    iput p1, p0, Lcom/autonavi/base/amap/mapcore/LinkInfo;->time:I

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u72b6\u6001\uff1a"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/autonavi/base/amap/mapcore/LinkInfo;->state:I

    .line 52
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "|\u65f6\u95f4\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/autonavi/base/amap/mapcore/LinkInfo;->time:I

    .line 53
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "|\u957f\u5ea6\uff1a"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/autonavi/base/amap/mapcore/LinkInfo;->length:I

    .line 54
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 55
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

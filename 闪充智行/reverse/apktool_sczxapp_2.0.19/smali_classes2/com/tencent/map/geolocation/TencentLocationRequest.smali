.class public final Lcom/tencent/map/geolocation/TencentLocationRequest;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static final GNSS_SOURCE_BEIDOU_FIRST:I = 0x15

.field public static final GNSS_SOURCE_BEIDOU_ONLY:I = 0x16

.field public static final GNSS_SOURCE_GPS_FIRST:I = 0x14

.field public static final GNSS_SOURCE_RTK_FIRST:I = 0x1f

.field public static final HIGH_ACCURACY_MODE:I = 0xa

.field public static final ONLY_GPS_MODE:I = 0xc

.field public static final ONLY_GPS_TIME_OUT:I = 0x1f40

.field public static final ONLY_NETWORK_MODE:I = 0xb

.field public static final REQUEST_LEVEL_ADMIN_AREA:I = 0x3

.field public static final REQUEST_LEVEL_GEO:I = 0x0

.field public static final REQUEST_LEVEL_NAME:I = 0x1

.field public static final REQUEST_LEVEL_POI:I = 0x4


# instance fields
.field public a:J

.field public b:I

.field public c:Z

.field public d:Z

.field public e:Z

.field public f:Z

.field public g:Z

.field public h:J

.field public i:I

.field public j:I

.field public k:Ljava/lang/String;

.field public l:Ljava/lang/String;

.field public m:Landroid/os/Bundle;

.field public n:I

.field public o:Z

.field public p:I

.field public q:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/tencent/map/geolocation/TencentLocationRequest;)V
    .locals 2

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iget-wide v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->a:J

    iput-wide v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->a:J

    .line 4
    iget v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->b:I

    iput v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->b:I

    .line 5
    iget-boolean v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->e:Z

    iput-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->e:Z

    .line 6
    iget-boolean v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->f:Z

    iput-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->f:Z

    .line 7
    iget-wide v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->h:J

    iput-wide v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->h:J

    .line 8
    iget v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->i:I

    iput v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->i:I

    .line 9
    iget-boolean v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    iput-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    .line 10
    iget-boolean v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->d:Z

    iput-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->d:Z

    .line 11
    iget v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->j:I

    iput v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->j:I

    .line 12
    iget-boolean v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->g:Z

    iput-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->g:Z

    .line 13
    iget-object v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->l:Ljava/lang/String;

    iput-object v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->l:Ljava/lang/String;

    .line 14
    iget-object v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->k:Ljava/lang/String;

    iput-object v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->k:Ljava/lang/String;

    .line 15
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->m:Landroid/os/Bundle;

    .line 16
    iget-object v1, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->m:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 17
    iget v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->n:I

    invoke-virtual {p0, v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->setLocMode(I)Lcom/tencent/map/geolocation/TencentLocationRequest;

    .line 18
    iget-boolean v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->o:Z

    iput-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->o:Z

    .line 19
    iget v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->p:I

    iput v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->p:I

    .line 20
    iget-boolean p1, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->q:Z

    iput-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->q:Z

    return-void
.end method

.method public static copy(Lcom/tencent/map/geolocation/TencentLocationRequest;Lcom/tencent/map/geolocation/TencentLocationRequest;)V
    .locals 2

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    iget-wide v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->a:J

    iput-wide v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->a:J

    .line 2
    iget v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->b:I

    iput v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->b:I

    .line 3
    iget-boolean v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->e:Z

    iput-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->e:Z

    .line 4
    iget-boolean v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->f:Z

    iput-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->f:Z

    .line 5
    iget-wide v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->h:J

    iput-wide v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->h:J

    .line 6
    iget v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->j:I

    iput v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->j:I

    .line 7
    iget v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->i:I

    iput v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->i:I

    .line 8
    iget-boolean v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->g:Z

    iput-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->g:Z

    .line 9
    iget-boolean v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    iput-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    .line 10
    iget-boolean v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->d:Z

    iput-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->d:Z

    .line 11
    iget-object v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->l:Ljava/lang/String;

    iput-object v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->l:Ljava/lang/String;

    .line 12
    iget-object v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->k:Ljava/lang/String;

    iput-object v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->k:Ljava/lang/String;

    .line 13
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->m:Landroid/os/Bundle;

    invoke-virtual {v0}, Landroid/os/Bundle;->clear()V

    .line 14
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->m:Landroid/os/Bundle;

    iget-object v1, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->m:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 15
    iget v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->n:I

    iput v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->n:I

    .line 16
    iget-boolean v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->o:Z

    iput-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->o:Z

    .line 17
    iget v0, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->p:I

    iput v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->p:I

    .line 18
    iget-boolean p1, p1, Lcom/tencent/map/geolocation/TencentLocationRequest;->q:Z

    iput-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->q:Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static create()Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 4

    .line 1
    new-instance v0, Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-direct {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;-><init>()V

    const-wide/16 v1, 0x1388

    .line 2
    iput-wide v1, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->a:J

    const/4 v1, 0x3

    .line 3
    iput v1, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->b:I

    const/4 v1, 0x0

    .line 4
    iput-boolean v1, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->e:Z

    .line 5
    iput-boolean v1, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->f:Z

    const/16 v2, 0x14

    .line 6
    iput v2, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->j:I

    .line 7
    iput-boolean v1, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->g:Z

    const-wide v2, 0x7fffffffffffffffL

    .line 8
    iput-wide v2, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->h:J

    const v2, 0x7fffffff

    .line 9
    iput v2, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->i:I

    const/4 v2, 0x1

    .line 10
    iput-boolean v2, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    .line 11
    iput-boolean v2, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->d:Z

    .line 12
    const-string v2, ""

    iput-object v2, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->l:Ljava/lang/String;

    .line 13
    iput-object v2, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->k:Ljava/lang/String;

    .line 14
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    iput-object v2, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->m:Landroid/os/Bundle;

    const/16 v2, 0xa

    .line 15
    iput v2, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->n:I

    .line 16
    iput-boolean v1, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->o:Z

    const/16 v2, 0x1388

    .line 17
    iput v2, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->p:I

    .line 18
    iput-boolean v1, v0, Lcom/tencent/map/geolocation/TencentLocationRequest;->q:Z

    return-object v0
.end method


# virtual methods
.method public getExtras()Landroid/os/Bundle;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->m:Landroid/os/Bundle;

    return-object v0
.end method

.method public getGnssSource()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->j:I

    return v0
.end method

.method public getGpsFirstTimeOut()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->p:I

    return v0
.end method

.method public getInterval()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->a:J

    return-wide v0
.end method

.method public getLocMode()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->n:I

    return v0
.end method

.method public getPhoneNumber()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->m:Landroid/os/Bundle;

    const-string v1, "phoneNumber"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    :cond_0
    return-object v0
.end method

.method public getQQ()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->l:Ljava/lang/String;

    return-object v0
.end method

.method public getRequestLevel()I
    .locals 1

    .line 1
    iget v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->b:I

    return v0
.end method

.method public getSmallAppKey()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->k:Ljava/lang/String;

    return-object v0
.end method

.method public isAllowBLE()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->d:Z

    return v0
.end method

.method public isAllowCache()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->e:Z

    return v0
.end method

.method public isAllowDirection()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->f:Z

    return v0
.end method

.method public isAllowGPS()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    return v0
.end method

.method public isEnableAntiMock()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->q:Z

    return v0
.end method

.method public isGpsFirst()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->o:Z

    return v0
.end method

.method public isIndoorLocationMode()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->g:Z

    return v0
.end method

.method public setAllowBLE(Z)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->d:Z

    return-object p0
.end method

.method public setAllowCache(Z)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->e:Z

    return-object p0
.end method

.method public setAllowDirection(Z)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->f:Z

    return-object p0
.end method

.method public setAllowGPS(Z)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 2

    .line 1
    iget v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->n:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_0

    .line 2
    iput-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    :cond_0
    return-object p0
.end method

.method public setEnableAntiMock(Z)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->q:Z

    return-object p0
.end method

.method public setGnssSource(I)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 3

    const/16 v0, 0x15

    if-eq p1, v0, :cond_1

    const/16 v0, 0x14

    if-eq p1, v0, :cond_1

    const/16 v0, 0x1f

    if-eq p1, v0, :cond_1

    const/16 v0, 0x16

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 1
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "gnss_source: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not supported!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2
    :cond_1
    :goto_0
    iput p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->j:I

    return-object p0
.end method

.method public setGpsFirst(Z)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->o:Z

    if-nez p1, :cond_1

    .line 2
    iget-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    iput-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    return-object p0
.end method

.method public setGpsFirstTimeOut(I)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 1

    const v0, 0xea60

    if-lt p1, v0, :cond_0

    .line 1
    iput v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->p:I

    return-object p0

    :cond_0
    if-ltz p1, :cond_1

    .line 5
    iput p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->p:I

    return-object p0

    .line 6
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "GpsFirstTimeOut illegalArgument, time should 0"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setIndoorLocationMode(Z)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->g:Z

    return-object p0
.end method

.method public setInterval(J)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_0

    .line 1
    iput-wide p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->a:J

    return-object p0

    .line 2
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "interval should >= 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public setLocMode(I)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 3

    .line 1
    invoke-static {p1}, Lc/t/m/g/m7;->b(I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2
    iput p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->n:I

    const/16 v0, 0xb

    if-ne p1, v0, :cond_0

    const/4 p1, 0x0

    .line 4
    iput-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    return-object p0

    :cond_0
    const/16 v0, 0xc

    if-ne p1, v0, :cond_1

    const/4 p1, 0x1

    .line 6
    iput-boolean p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    :cond_1
    return-object p0

    .line 9
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "locMode: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not supported!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setPhoneNumber(Ljava/lang/String;)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 2

    if-nez p1, :cond_0

    const-string p1, ""

    .line 1
    :cond_0
    iget-object v0, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->m:Landroid/os/Bundle;

    const-string v1, "phoneNumber"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object p0
.end method

.method public setQQ(Ljava/lang/String;)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->l:Ljava/lang/String;

    return-object p0
.end method

.method public setRequestLevel(I)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 3

    .line 1
    invoke-static {p1}, Lc/t/m/g/m7;->a(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2
    iput p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->b:I

    return-object p0

    .line 4
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "request_level: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " not supported!"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setSmallAppKey(Ljava/lang/String;)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 1

    .line 1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 2
    iput-object p1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->k:Ljava/lang/String;

    :cond_0
    return-object p0
.end method

.method public toBriefString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TencentLocationRequest{mInterval="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mRequestLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mAllowGps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mLocMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->n:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mIsGpsFirst="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->o:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mGpsFirstTimeOut="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->p:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TencentLocationRequest{mInterval="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->a:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mRequestLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mAllowGps="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->c:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mAllowBLE="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->d:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mAllowCache="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->e:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mAllowDirection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->f:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mIndoorLocationMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->g:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mExpirationTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->h:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", mNumUpdates="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->i:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mGnssSource="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->j:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mSmallAppKey=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->k:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mQQ=\'"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->l:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\', mExtras="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->m:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", mLocMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->n:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", mIsGpsFirst="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->o:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", mGpsFirstTimeOut="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/tencent/map/geolocation/TencentLocationRequest;->p:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

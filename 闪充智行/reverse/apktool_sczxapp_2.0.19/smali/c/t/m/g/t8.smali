.class public Lc/t/m/g/t8;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lcom/tencent/map/geolocation/TencentLocation;


# static fields
.field public static final k:Ljava/lang/String; = "t8"

.field public static final l:Lc/t/m/g/t8;


# instance fields
.field public a:I

.field public b:Lcom/tencent/map/geolocation/TencentLocation;

.field public c:D

.field public d:D

.field public e:F

.field public f:F

.field public g:F

.field public h:F

.field public i:Ljava/lang/String;

.field public j:J


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lc/t/m/g/t8;

    invoke-direct {v0}, Lc/t/m/g/t8;-><init>()V

    sput-object v0, Lc/t/m/g/t8;->l:Lc/t/m/g/t8;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    sget-object v0, Lc/t/m/g/u8;->b:Lc/t/m/g/u8;

    iput-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    const-wide v0, -0x3fa9400000000000L    # -91.0

    .line 4
    iput-wide v0, p0, Lc/t/m/g/t8;->c:D

    const-wide v0, -0x3f99600000000000L    # -181.0

    .line 5
    iput-wide v0, p0, Lc/t/m/g/t8;->d:D

    const v0, -0x39e3c400    # -9999.0f

    .line 6
    iput v0, p0, Lc/t/m/g/t8;->e:F

    const/high16 v0, -0x40800000    # -1.0f

    .line 7
    iput v0, p0, Lc/t/m/g/t8;->f:F

    .line 8
    iput v0, p0, Lc/t/m/g/t8;->g:F

    .line 9
    iput v0, p0, Lc/t/m/g/t8;->h:F

    const-wide/16 v0, -0x1

    .line 11
    iput-wide v0, p0, Lc/t/m/g/t8;->j:J

    const/16 v0, 0x194

    .line 15
    iput v0, p0, Lc/t/m/g/t8;->a:I

    return-void
.end method

.method public constructor <init>(Lc/t/m/g/q8;)V
    .locals 2

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    sget-object v0, Lc/t/m/g/u8;->b:Lc/t/m/g/u8;

    iput-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    const-wide v0, -0x3fa9400000000000L    # -91.0

    .line 40
    iput-wide v0, p0, Lc/t/m/g/t8;->c:D

    const-wide v0, -0x3f99600000000000L    # -181.0

    .line 41
    iput-wide v0, p0, Lc/t/m/g/t8;->d:D

    const v0, -0x39e3c400    # -9999.0f

    .line 42
    iput v0, p0, Lc/t/m/g/t8;->e:F

    const/high16 v0, -0x40800000    # -1.0f

    .line 43
    iput v0, p0, Lc/t/m/g/t8;->f:F

    .line 44
    iput v0, p0, Lc/t/m/g/t8;->g:F

    .line 45
    iput v0, p0, Lc/t/m/g/t8;->h:F

    const-wide/16 v0, -0x1

    .line 47
    iput-wide v0, p0, Lc/t/m/g/t8;->j:J

    .line 62
    invoke-virtual {p0, p1}, Lc/t/m/g/t8;->a(Lc/t/m/g/q8;)V

    return-void
.end method

.method public constructor <init>(Lcom/tencent/map/geolocation/TencentLocation;)V
    .locals 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    sget-object v0, Lc/t/m/g/u8;->b:Lc/t/m/g/u8;

    iput-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    const-wide v0, -0x3fa9400000000000L    # -91.0

    .line 19
    iput-wide v0, p0, Lc/t/m/g/t8;->c:D

    const-wide v0, -0x3f99600000000000L    # -181.0

    .line 20
    iput-wide v0, p0, Lc/t/m/g/t8;->d:D

    const v0, -0x39e3c400    # -9999.0f

    .line 21
    iput v0, p0, Lc/t/m/g/t8;->e:F

    const/high16 v0, -0x40800000    # -1.0f

    .line 22
    iput v0, p0, Lc/t/m/g/t8;->f:F

    .line 23
    iput v0, p0, Lc/t/m/g/t8;->g:F

    .line 24
    iput v0, p0, Lc/t/m/g/t8;->h:F

    const-wide/16 v0, -0x1

    .line 26
    iput-wide v0, p0, Lc/t/m/g/t8;->j:J

    .line 34
    :try_start_0
    new-instance v0, Lc/t/m/g/u8;

    invoke-direct {v0, p1}, Lc/t/m/g/u8;-><init>(Lcom/tencent/map/geolocation/TencentLocation;)V

    iput-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    nop

    .line 36
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    sget-object p1, Lc/t/m/g/t8;->k:Ljava/lang/String;

    const-string v0, "build obj from txloc err"

    invoke-static {p1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    .line 14
    iget v0, p0, Lc/t/m/g/t8;->a:I

    return v0
.end method

.method public a(I)V
    .locals 0

    .line 12
    iput p1, p0, Lc/t/m/g/t8;->a:I

    return-void
.end method

.method public a(Lc/t/m/g/q8;)V
    .locals 5

    .line 1
    :try_start_0
    invoke-virtual {p1}, Lc/t/m/g/q8;->f()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpg-double v4, v0, v2

    if-gtz v4, :cond_0

    const/4 v0, 0x5

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iput v0, p0, Lc/t/m/g/t8;->a:I

    .line 2
    invoke-virtual {p1}, Lc/t/m/g/q8;->d()D

    move-result-wide v0

    iput-wide v0, p0, Lc/t/m/g/t8;->c:D

    .line 3
    invoke-virtual {p1}, Lc/t/m/g/q8;->e()D

    move-result-wide v0

    iput-wide v0, p0, Lc/t/m/g/t8;->d:D

    .line 4
    invoke-virtual {p1}, Lc/t/m/g/q8;->b()D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lc/t/m/g/t8;->e:F

    .line 5
    invoke-virtual {p1}, Lc/t/m/g/q8;->a()D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lc/t/m/g/t8;->f:F

    .line 6
    invoke-virtual {p1}, Lc/t/m/g/q8;->c()D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lc/t/m/g/t8;->g:F

    .line 7
    invoke-virtual {p1}, Lc/t/m/g/q8;->h()D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, Lc/t/m/g/t8;->h:F

    .line 8
    invoke-virtual {p1}, Lc/t/m/g/q8;->g()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/t8;->i:Ljava/lang/String;

    .line 9
    invoke-virtual {p1}, Lc/t/m/g/q8;->i()J

    move-result-wide v0

    iput-wide v0, p0, Lc/t/m/g/t8;->j:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    nop

    .line 11
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lc/t/m/g/t8;->k:Ljava/lang/String;

    const-string v0, "build obj from dr err"

    invoke-static {p1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public a(Lcom/tencent/map/geolocation/TencentLocation;)V
    .locals 0

    .line 13
    iput-object p1, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    return-void
.end method

.method public getAccuracy()F
    .locals 5

    .line 1
    iget-wide v0, p0, Lc/t/m/g/t8;->j:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget v0, p0, Lc/t/m/g/t8;->f:F

    return v0

    :cond_0
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getAccuracy()F

    move-result v0

    return v0
.end method

.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getAddress()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getAltitude()D
    .locals 5

    .line 1
    iget-wide v0, p0, Lc/t/m/g/t8;->j:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget v0, p0, Lc/t/m/g/t8;->e:F

    float-to-double v0, v0

    return-wide v0

    :cond_0
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getAltitude()D

    move-result-wide v0

    return-wide v0
.end method

.method public getAreaStat()Ljava/lang/Integer;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getAreaStat()Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getBearing()F
    .locals 5

    .line 1
    iget-wide v0, p0, Lc/t/m/g/t8;->j:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget v0, p0, Lc/t/m/g/t8;->g:F

    return v0

    :cond_0
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getBearing()F

    move-result v0

    return v0
.end method

.method public getCity()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getCity()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCityCode()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getCityCode()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCityPhoneCode()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getCityPhoneCode()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getCoordinateType()I
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getCoordinateType()I

    move-result v0

    return v0
.end method

.method public getDirection()D
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getDirection()D

    move-result-wide v0

    return-wide v0
.end method

.method public getDistrict()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getDistrict()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getElapsedRealtime()J
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getElapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getExtra()Landroid/os/Bundle;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getExtra()Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method

.method public getFakeProbability()F
    .locals 1

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/t8;->getFakeReason()I

    move-result v0

    invoke-static {v0}, Lc/t/m/g/e6;->a(I)F

    move-result v0

    return v0
.end method

.method public getFakeReason()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getGPSRssi()I
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getGPSRssi()I

    move-result v0

    return v0
.end method

.method public getIndoorBuildingFloor()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getIndoorBuildingFloor()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIndoorBuildingId()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getIndoorBuildingId()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIndoorLocationType()I
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getIndoorLocationType()I

    move-result v0

    return v0
.end method

.method public getLatitude()D
    .locals 5

    .line 1
    iget-wide v0, p0, Lc/t/m/g/t8;->j:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget-wide v0, p0, Lc/t/m/g/t8;->c:D

    return-wide v0

    :cond_0
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getLatitude()D

    move-result-wide v0

    return-wide v0
.end method

.method public getLongitude()D
    .locals 5

    .line 1
    iget-wide v0, p0, Lc/t/m/g/t8;->j:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget-wide v0, p0, Lc/t/m/g/t8;->d:D

    return-wide v0

    :cond_0
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getLongitude()D

    move-result-wide v0

    return-wide v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getName()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNation()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getNation()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNationCode()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getPoiList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/tencent/map/geolocation/TencentPoi;",
            ">;"
        }
    .end annotation

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getPoiList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getProvider()Ljava/lang/String;
    .locals 5

    .line 1
    iget-wide v0, p0, Lc/t/m/g/t8;->j:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget-object v0, p0, Lc/t/m/g/t8;->i:Ljava/lang/String;

    return-object v0

    :cond_0
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getProvider()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getProvince()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getProvince()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSourceProvider()Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    sget-object v1, Lc/t/m/g/u8;->b:Lc/t/m/g/u8;

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getSourceProvider()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getSpeed()F
    .locals 5

    .line 1
    iget-wide v0, p0, Lc/t/m/g/t8;->j:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    iget v0, p0, Lc/t/m/g/t8;->h:F

    return v0

    :cond_0
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getSpeed()F

    move-result v0

    return v0
.end method

.method public getStreet()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getStreet()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getStreetNo()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getStreetNo()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getTime()J
    .locals 5

    .line 1
    iget-wide v0, p0, Lc/t/m/g/t8;->j:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    return-wide v0

    :cond_0
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getTime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getTown()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getTown()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getVillage()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getVillage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getadCode()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->getadCode()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public isMockGps()I
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/t8;->b:Lcom/tencent/map/geolocation/TencentLocation;

    invoke-interface {v0}, Lcom/tencent/map/geolocation/TencentLocation;->isMockGps()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "TencentLocation{name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0}, Lc/t/m/g/t8;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",address="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3
    invoke-virtual {p0}, Lc/t/m/g/t8;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",provider="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5
    invoke-virtual {p0}, Lc/t/m/g/t8;->getProvider()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",latitude="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6
    invoke-virtual {p0}, Lc/t/m/g/t8;->getLatitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ",longitude="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    invoke-virtual {p0}, Lc/t/m/g/t8;->getLongitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ",altitude="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8
    invoke-virtual {p0}, Lc/t/m/g/t8;->getAltitude()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ",accuracy="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    invoke-virtual {p0}, Lc/t/m/g/t8;->getAccuracy()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ",cityCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    invoke-virtual {p0}, Lc/t/m/g/t8;->getCityCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",areaStat="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    invoke-virtual {p0}, Lc/t/m/g/t8;->getAreaStat()Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",nation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    invoke-virtual {p0}, Lc/t/m/g/t8;->getNation()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",province="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    invoke-virtual {p0}, Lc/t/m/g/t8;->getProvince()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",city="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    invoke-virtual {p0}, Lc/t/m/g/t8;->getCity()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",district="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    invoke-virtual {p0}, Lc/t/m/g/t8;->getDistrict()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",street="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    invoke-virtual {p0}, Lc/t/m/g/t8;->getStreet()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",streetNo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    invoke-virtual {p0}, Lc/t/m/g/t8;->getStreetNo()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",town="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 19
    invoke-virtual {p0}, Lc/t/m/g/t8;->getTown()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",village="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    invoke-virtual {p0}, Lc/t/m/g/t8;->getVillage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",bearing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    invoke-virtual {p0}, Lc/t/m/g/t8;->getBearing()F

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ",time="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    invoke-virtual {p0}, Lc/t/m/g/t8;->getTime()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ",}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

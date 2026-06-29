.class public Lc/t/m/g/s8$a;
.super Ljava/lang/Object;
.source "TML"

# interfaces
.implements Lcom/tencent/map/geolocation/TencentLocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/s8;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Lc/t/m/g/s8;


# direct methods
.method public constructor <init>(Lc/t/m/g/s8;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/s8$a;->a:Lc/t/m/g/s8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLocationChanged(Lcom/tencent/map/geolocation/TencentLocation;ILjava/lang/String;)V
    .locals 10

    .line 1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p3

    if-eqz p3, :cond_0

    sget-object p3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 2
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getProvider()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getLatitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getLongitude()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    .line 3
    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getAltitude()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getAccuracy()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getBearing()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    .line 4
    invoke-interface {p1}, Lcom/tencent/map/geolocation/TencentLocation;->getSpeed()F

    move-result v7

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    const/16 v8, 0x8

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v0, v8, v9

    const/4 v0, 0x1

    aput-object v1, v8, v0

    const/4 v0, 0x2

    aput-object v2, v8, v0

    const/4 v0, 0x3

    aput-object v3, v8, v0

    const/4 v0, 0x4

    aput-object v4, v8, v0

    const/4 v0, 0x5

    aput-object v5, v8, v0

    const/4 v0, 0x6

    aput-object v6, v8, v0

    const/4 v0, 0x7

    aput-object v7, v8, v0

    const-string v0, "callback,%d,%s,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f"

    .line 5
    invoke-static {p3, v0, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p3

    const-string v0, "SDK"

    invoke-static {v0, p3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_0
    iget-object p3, p0, Lc/t/m/g/s8$a;->a:Lc/t/m/g/s8;

    invoke-static {p3}, Lc/t/m/g/s8;->a(Lc/t/m/g/s8;)Lc/t/m/g/t8;

    move-result-object p3

    sget-object v0, Lc/t/m/g/t8;->l:Lc/t/m/g/t8;

    if-ne p3, v0, :cond_1

    .line 10
    iget-object p3, p0, Lc/t/m/g/s8$a;->a:Lc/t/m/g/s8;

    new-instance v0, Lc/t/m/g/t8;

    invoke-direct {v0, p1}, Lc/t/m/g/t8;-><init>(Lcom/tencent/map/geolocation/TencentLocation;)V

    invoke-static {p3, v0}, Lc/t/m/g/s8;->a(Lc/t/m/g/s8;Lc/t/m/g/t8;)Lc/t/m/g/t8;

    goto :goto_0

    .line 12
    :cond_1
    iget-object p3, p0, Lc/t/m/g/s8$a;->a:Lc/t/m/g/s8;

    invoke-static {p3}, Lc/t/m/g/s8;->a(Lc/t/m/g/s8;)Lc/t/m/g/t8;

    move-result-object p3

    invoke-virtual {p3, p1}, Lc/t/m/g/t8;->a(Lcom/tencent/map/geolocation/TencentLocation;)V

    .line 13
    :goto_0
    iget-object p1, p0, Lc/t/m/g/s8$a;->a:Lc/t/m/g/s8;

    invoke-static {p1}, Lc/t/m/g/s8;->a(Lc/t/m/g/s8;)Lc/t/m/g/t8;

    move-result-object p1

    invoke-virtual {p1, p2}, Lc/t/m/g/t8;->a(I)V

    return-void
.end method

.method public onStatusUpdate(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    return-void
.end method

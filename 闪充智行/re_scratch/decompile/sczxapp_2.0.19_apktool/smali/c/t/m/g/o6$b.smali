.class public Lc/t/m/g/o6$b;
.super Lc/t/m/g/v0$g;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/o6;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic b:Lc/t/m/g/o6;


# direct methods
.method public constructor <init>(Lc/t/m/g/o6;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lc/t/m/g/o6$b;->b:Lc/t/m/g/o6;

    .line 2
    invoke-direct {p0}, Lc/t/m/g/v0$g;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .locals 3

    .line 3
    invoke-super {p0}, Lc/t/m/g/v0$g;->a()V

    .line 4
    iget-object v0, p0, Lc/t/m/g/o6$b;->b:Lc/t/m/g/o6;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lc/t/m/g/o6;->a(ILjava/lang/Object;)V

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxGpsProvider"

    const-string v1, "onGnssStatusStarted"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public a(I)V
    .locals 2

    .line 26
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onGnssMeasurementsStatusChanged: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TxGpsProvider"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    :cond_0
    invoke-super {p0, p1}, Lc/t/m/g/v0$g;->a(I)V

    return-void
.end method

.method public a(JLjava/lang/String;)V
    .locals 1

    .line 1
    invoke-super {p0, p1, p2, p3}, Lc/t/m/g/v0$g;->a(JLjava/lang/String;)V

    .line 2
    iget-object v0, p0, Lc/t/m/g/o6$b;->b:Lc/t/m/g/o6;

    invoke-static {v0, p1, p2, p3}, Lc/t/m/g/o6;->a(Lc/t/m/g/o6;JLjava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/Object;)V
    .locals 4

    .line 6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    const-string v1, "TxGpsProvider"

    if-eqz v0, :cond_0

    const-string v0, "onGnssMeasurementsReceived"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_0
    iget-object v0, p0, Lc/t/m/g/o6$b;->b:Lc/t/m/g/o6;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {v0, v2, v3}, Lc/t/m/g/o6;->d(Lc/t/m/g/o6;J)J

    .line 8
    invoke-super {p0, p1}, Lc/t/m/g/v0$g;->a(Ljava/lang/Object;)V

    .line 9
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v0, v2, :cond_3

    .line 10
    invoke-static {p1}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Ljava/lang/Object;)Landroid/location/GnssMeasurementsEvent;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 11
    invoke-static {v0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurementsEvent;)Landroid/location/GnssClock;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-static {v0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurementsEvent;)Ljava/util/Collection;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 15
    :cond_1
    invoke-static {}, Lc/t/m/g/n5;->j()Lc/t/m/g/n5;

    move-result-object v1

    invoke-virtual {v1, v0}, Lc/t/m/g/n5;->a(Landroid/location/GnssMeasurementsEvent;)V

    goto :goto_1

    .line 16
    :cond_2
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "eventArgs is null"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 22
    :cond_3
    :goto_1
    iget-object v0, p0, Lc/t/m/g/o6$b;->b:Lc/t/m/g/o6;

    invoke-virtual {v0}, Lc/t/m/g/o6;->h()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/t/m/g/o6$b;->b:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->z(Lc/t/m/g/o6;)Lc/t/m/g/v6;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 23
    iget-object v0, p0, Lc/t/m/g/o6$b;->b:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/o6;->z(Lc/t/m/g/o6;)Lc/t/m/g/v6;

    move-result-object v0

    if-eqz v0, :cond_4

    const/16 v1, 0x1771

    const/4 v2, 0x0

    .line 25
    invoke-virtual {v0, v1, v2, v2, p1}, Lc/t/m/g/v6;->a(IIILjava/lang/Object;)V

    :cond_4
    return-void
.end method

.method public b()V
    .locals 3

    .line 1
    invoke-super {p0}, Lc/t/m/g/v0$g;->b()V

    .line 2
    iget-object v0, p0, Lc/t/m/g/o6$b;->b:Lc/t/m/g/o6;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lc/t/m/g/o6;->a(ILjava/lang/Object;)V

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxGpsProvider"

    const-string v1, "onGnssStatusStopped"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public b(I)V
    .locals 0

    .line 5
    invoke-super {p0, p1}, Lc/t/m/g/v0$g;->b(I)V

    return-void
.end method

.method public b(Ljava/lang/Object;)V
    .locals 0

    .line 4
    invoke-super {p0, p1}, Lc/t/m/g/v0$g;->b(Ljava/lang/Object;)V

    return-void
.end method

.method public c(I)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Lc/t/m/g/v0$g;->c(I)V

    .line 2
    iget-object p1, p0, Lc/t/m/g/o6$b;->b:Lc/t/m/g/o6;

    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Lc/t/m/g/o6;->a(ILjava/lang/Object;)V

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "TxGpsProvider"

    const-string v0, "onGnssStatusFirstFix"

    invoke-static {p1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public c(Ljava/lang/Object;)V
    .locals 2

    .line 4
    invoke-super {p0, p1}, Lc/t/m/g/v0$g;->c(Ljava/lang/Object;)V

    .line 5
    iget-object v0, p0, Lc/t/m/g/o6$b;->b:Lc/t/m/g/o6;

    const/4 v1, 0x4

    invoke-virtual {v0, v1, p1}, Lc/t/m/g/o6;->a(ILjava/lang/Object;)V

    .line 6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "TxGpsProvider"

    const-string v0, "onGnssSatelliteStatusChanged"

    invoke-static {p1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public d(I)V
    .locals 3

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const-string v2, "TxGpsProvider"

    if-lt v0, v1, :cond_0

    .line 2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "SDK Version >= 24, gpsStatus disabled, use gnssStatus instead"

    invoke-static {v2, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 5
    :cond_0
    iget-object v0, p0, Lc/t/m/g/o6$b;->b:Lc/t/m/g/o6;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lc/t/m/g/o6;->a(ILjava/lang/Object;)V

    .line 6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onGpsStatusChanged: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

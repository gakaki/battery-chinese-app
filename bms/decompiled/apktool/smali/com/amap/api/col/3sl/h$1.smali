.class final Lcom/amap/api/col/3sl/h$1;
.super Landroid/location/GnssStatus$Callback;
.source "GpsLocation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3sl/h;->i()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3sl/h;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/h;)V
    .locals 0

    iput-object p1, p0, Lcom/amap/api/col/3sl/h$1;->a:Lcom/amap/api/col/3sl/h;

    .line 404
    invoke-direct {p0}, Landroid/location/GnssStatus$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onFirstFix(I)V
    .locals 0

    .line 415
    invoke-static {}, Lcom/amap/api/col/3sl/h;->h()V

    return-void
.end method

.method public final onSatelliteStatusChanged(Landroid/location/GnssStatus;)V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/h$1;->a:Lcom/amap/api/col/3sl/h;

    .line 419
    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/h;->a(Lcom/amap/api/col/3sl/h;Landroid/location/GnssStatus;)V

    return-void
.end method

.method public final onStarted()V
    .locals 0

    .line 407
    invoke-static {}, Lcom/amap/api/col/3sl/h;->g()V

    return-void
.end method

.method public final onStopped()V
    .locals 1

    iget-object v0, p0, Lcom/amap/api/col/3sl/h$1;->a:Lcom/amap/api/col/3sl/h;

    .line 411
    invoke-static {v0}, Lcom/amap/api/col/3sl/h;->a(Lcom/amap/api/col/3sl/h;)V

    return-void
.end method

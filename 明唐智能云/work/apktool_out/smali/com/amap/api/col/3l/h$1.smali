.class final Lcom/amap/api/col/3l/h$1;
.super Landroid/location/GnssStatus$Callback;
.source "GpsLocation.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/amap/api/col/3l/h;->i()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/amap/api/col/3l/h;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/h;)V
    .locals 0

    .line 404
    iput-object p1, p0, Lcom/amap/api/col/3l/h$1;->a:Lcom/amap/api/col/3l/h;

    invoke-direct {p0}, Landroid/location/GnssStatus$Callback;-><init>()V

    return-void
.end method


# virtual methods
.method public final onFirstFix(I)V
    .locals 0

    .line 415
    invoke-static {}, Lcom/amap/api/col/3l/h;->h()V

    return-void
.end method

.method public final onSatelliteStatusChanged(Landroid/location/GnssStatus;)V
    .locals 1

    .line 419
    iget-object v0, p0, Lcom/amap/api/col/3l/h$1;->a:Lcom/amap/api/col/3l/h;

    invoke-static {v0, p1}, Lcom/amap/api/col/3l/h;->a(Lcom/amap/api/col/3l/h;Landroid/location/GnssStatus;)V

    return-void
.end method

.method public final onStarted()V
    .locals 0

    .line 407
    invoke-static {}, Lcom/amap/api/col/3l/h;->g()V

    return-void
.end method

.method public final onStopped()V
    .locals 1

    .line 411
    iget-object v0, p0, Lcom/amap/api/col/3l/h$1;->a:Lcom/amap/api/col/3l/h;

    invoke-static {v0}, Lcom/amap/api/col/3l/h;->a(Lcom/amap/api/col/3l/h;)V

    return-void
.end method

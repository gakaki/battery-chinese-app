.class final Lcom/amap/api/col/3l/h$a;
.super Ljava/lang/Object;
.source "GpsLocation.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3l/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/amap/api/col/3l/h;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3l/h;)V
    .locals 0

    .line 723
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 724
    iput-object p1, p0, Lcom/amap/api/col/3l/h$a;->a:Lcom/amap/api/col/3l/h;

    return-void
.end method


# virtual methods
.method final a()V
    .locals 1

    const/4 v0, 0x0

    .line 728
    iput-object v0, p0, Lcom/amap/api/col/3l/h$a;->a:Lcom/amap/api/col/3l/h;

    return-void
.end method

.method public final onLocationChanged(Landroid/location/Location;)V
    .locals 1

    .line 738
    :try_start_0
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    .line 739
    iget-object v0, p0, Lcom/amap/api/col/3l/h$a;->a:Lcom/amap/api/col/3l/h;

    if-eqz v0, :cond_0

    .line 740
    iget-object v0, p0, Lcom/amap/api/col/3l/h$a;->a:Lcom/amap/api/col/3l/h;

    invoke-static {v0, p1}, Lcom/amap/api/col/3l/h;->a(Lcom/amap/api/col/3l/h;Landroid/location/Location;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public final onProviderDisabled(Ljava/lang/String;)V
    .locals 1

    .line 754
    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3l/h$a;->a:Lcom/amap/api/col/3l/h;

    if-eqz v0, :cond_0

    .line 755
    iget-object v0, p0, Lcom/amap/api/col/3l/h$a;->a:Lcom/amap/api/col/3l/h;

    invoke-static {v0, p1}, Lcom/amap/api/col/3l/h;->a(Lcom/amap/api/col/3l/h;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public final onProviderEnabled(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public final onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .locals 0

    .line 777
    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3l/h$a;->a:Lcom/amap/api/col/3l/h;

    if-eqz p1, :cond_0

    .line 778
    iget-object p1, p0, Lcom/amap/api/col/3l/h$a;->a:Lcom/amap/api/col/3l/h;

    invoke-static {p1, p2}, Lcom/amap/api/col/3l/h;->a(Lcom/amap/api/col/3l/h;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

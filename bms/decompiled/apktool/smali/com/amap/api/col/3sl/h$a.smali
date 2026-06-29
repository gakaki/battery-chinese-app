.class final Lcom/amap/api/col/3sl/h$a;
.super Ljava/lang/Object;
.source "GpsLocation.java"

# interfaces
.implements Landroid/location/LocationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/amap/api/col/3sl/h;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "a"
.end annotation


# instance fields
.field private a:Lcom/amap/api/col/3sl/h;


# direct methods
.method constructor <init>(Lcom/amap/api/col/3sl/h;)V
    .locals 0

    .line 723
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/amap/api/col/3sl/h$a;->a:Lcom/amap/api/col/3sl/h;

    return-void
.end method


# virtual methods
.method final a()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/amap/api/col/3sl/h$a;->a:Lcom/amap/api/col/3sl/h;

    return-void
.end method

.method public final onLocationChanged(Landroid/location/Location;)V
    .locals 3

    .line 738
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getId()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    iget-object v0, p0, Lcom/amap/api/col/3sl/h$a;->a:Lcom/amap/api/col/3sl/h;

    if-eqz v0, :cond_0

    .line 740
    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/h;->a(Lcom/amap/api/col/3sl/h;Landroid/location/Location;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

.method public final onProviderDisabled(Ljava/lang/String;)V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/h$a;->a:Lcom/amap/api/col/3sl/h;

    if-eqz v0, :cond_0

    .line 755
    invoke-static {v0, p1}, Lcom/amap/api/col/3sl/h;->a(Lcom/amap/api/col/3sl/h;Ljava/lang/String;)V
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

    :try_start_0
    iget-object p1, p0, Lcom/amap/api/col/3sl/h$a;->a:Lcom/amap/api/col/3sl/h;

    if-eqz p1, :cond_0

    .line 778
    invoke-static {p1, p2}, Lcom/amap/api/col/3sl/h;->a(Lcom/amap/api/col/3sl/h;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_0
    return-void
.end method

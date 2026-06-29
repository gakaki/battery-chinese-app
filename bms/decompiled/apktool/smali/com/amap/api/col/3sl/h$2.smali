.class final Lcom/amap/api/col/3sl/h$2;
.super Ljava/lang/Object;
.source "GpsLocation.java"

# interfaces
.implements Landroid/location/GpsStatus$Listener;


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

    iput-object p1, p0, Lcom/amap/api/col/3sl/h$2;->a:Lcom/amap/api/col/3sl/h;

    .line 425
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onGpsStatusChanged(I)V
    .locals 3

    :try_start_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/h$2;->a:Lcom/amap/api/col/3sl/h;

    .line 432
    iget-object v0, v0, Lcom/amap/api/col/3sl/h;->b:Landroid/location/LocationManager;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/amap/api/col/3sl/h$2;->a:Lcom/amap/api/col/3sl/h;

    .line 435
    iget-object v1, v0, Lcom/amap/api/col/3sl/h;->b:Landroid/location/LocationManager;

    iget-object v2, p0, Lcom/amap/api/col/3sl/h$2;->a:Lcom/amap/api/col/3sl/h;

    invoke-static {v2}, Lcom/amap/api/col/3sl/h;->b(Lcom/amap/api/col/3sl/h;)Landroid/location/GpsStatus;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->getGpsStatus(Landroid/location/GpsStatus;)Landroid/location/GpsStatus;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/amap/api/col/3sl/h;->a(Lcom/amap/api/col/3sl/h;Landroid/location/GpsStatus;)Landroid/location/GpsStatus;

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/amap/api/col/3sl/h$2;->a:Lcom/amap/api/col/3sl/h;

    .line 448
    invoke-static {p1}, Lcom/amap/api/col/3sl/h;->c(Lcom/amap/api/col/3sl/h;)V

    :goto_0
    return-void

    .line 444
    :cond_2
    invoke-static {}, Lcom/amap/api/col/3sl/h;->h()V

    return-void

    :cond_3
    iget-object p1, p0, Lcom/amap/api/col/3sl/h$2;->a:Lcom/amap/api/col/3sl/h;

    .line 441
    invoke-static {p1}, Lcom/amap/api/col/3sl/h;->a(Lcom/amap/api/col/3sl/h;)V

    return-void

    .line 438
    :cond_4
    invoke-static {}, Lcom/amap/api/col/3sl/h;->g()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 454
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "GpsLocation | onGpsStatusChanged error: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/d;->a()V

    const-string v0, "GpsLocation"

    const-string v1, "onGpsStatusChanged"

    .line 455
    invoke-static {p1, v0, v1}, Lcom/autonavi/aps/amapapi/utils/b;->a(Ljava/lang/Throwable;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

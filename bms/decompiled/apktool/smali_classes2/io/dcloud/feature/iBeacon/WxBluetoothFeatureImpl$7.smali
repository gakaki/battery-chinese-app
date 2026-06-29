.class Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;
.super Ljava/lang/Object;
.source "WxBluetoothFeatureImpl.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private lastRotateUpdateMillis:J

.field final synthetic this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;


# direct methods
.method constructor <init>(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            "this$0"
        }
    .end annotation

    iput-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 516
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->lastRotateUpdateMillis:J

    return-void
.end method


# virtual methods
.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0,
            0x0
        }
        names = {
            "sensor",
            "accuracy"
        }
    .end annotation

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 6
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "event"
        }
    .end annotation

    .line 523
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 531
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-static {v0, p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$802(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;[F)[F

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 526
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    invoke-static {v0, p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$702(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;[F)[F

    :goto_0
    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 540
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$700(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)[F

    move-result-object p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$800(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)[F

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 544
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$900(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)[F

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    invoke-static {v0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$700(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)[F

    move-result-object v0

    iget-object v1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    invoke-static {v1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$800(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)[F

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p1, v2, v0, v1}, Landroid/hardware/SensorManager;->getRotationMatrix([F[F[F[F)Z

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 545
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$900(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)[F

    move-result-object p1

    iget-object v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    invoke-static {v0}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$1000(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)[F

    move-result-object v0

    invoke-static {p1, v0}, Landroid/hardware/SensorManager;->getOrientation([F[F)[F

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 547
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$1000(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)[F

    move-result-object p1

    const/4 v0, 0x0

    aget p1, p1, v0

    float-to-double v0, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v0

    const-wide v2, 0x4076800000000000L    # 360.0

    add-double/2addr v0, v2

    rem-double/2addr v0, v2

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 549
    invoke-static {p1, v0, v1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$1102(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;D)D

    .line 551
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->lastRotateUpdateMillis:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long p1, v2, v4

    if-ltz p1, :cond_3

    iget-object p1, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->this$0:Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;

    .line 553
    invoke-static {p1}, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;->access$000(Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl;)V

    iput-wide v0, p0, Lio/dcloud/feature/iBeacon/WxBluetoothFeatureImpl$7;->lastRotateUpdateMillis:J

    :cond_3
    :goto_1
    return-void
.end method

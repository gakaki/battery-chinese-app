.class public Lc/t/m/g/g0;
.super Lc/t/m/g/j3;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/g0$a;
    }
.end annotation


# instance fields
.field public c:Landroid/hardware/SensorManager;

.field public d:Lc/t/m/g/g0$a;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lc/t/m/g/j3;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lc/t/m/g/g0;->d:Lc/t/m/g/g0$a;

    .line 5
    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v0

    const-string v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lc/t/m/g/g0;->c:Landroid/hardware/SensorManager;

    return-void
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .locals 1

    const-string v0, "ArSensorPro"

    return-object v0
.end method

.method public b(Landroid/os/Looper;)I
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/g0;->c:Landroid/hardware/SensorManager;

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 4
    :cond_0
    new-instance v0, Lc/t/m/g/g0$a;

    invoke-direct {v0, p1}, Lc/t/m/g/g0$a;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lc/t/m/g/g0;->d:Lc/t/m/g/g0$a;

    const/4 p1, 0x1

    const v1, 0x9c40

    .line 8
    invoke-static {p1, v1, v0}, Lc/t/m/g/u0;->a(IILc/t/m/g/u0$a;)Z

    .line 9
    iget-object p1, p0, Lc/t/m/g/g0;->d:Lc/t/m/g/g0$a;

    const/4 v0, 0x4

    invoke-static {v0, v1, p1}, Lc/t/m/g/u0;->a(IILc/t/m/g/u0$a;)Z

    .line 11
    iget-object p1, p0, Lc/t/m/g/g0;->d:Lc/t/m/g/g0$a;

    const/16 v0, 0x7d1

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 12
    const-string p1, "status:[start] false, false]"

    const-string v0, "ArSensorPro"

    invoke-static {v0, p1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method

.method public d()V
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/g0;->d:Lc/t/m/g/g0$a;

    invoke-static {v0}, Lc/t/m/g/u0;->a(Lc/t/m/g/u0$a;)V

    .line 3
    iget-object v0, p0, Lc/t/m/g/g0;->d:Lc/t/m/g/g0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 4
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 6
    :cond_0
    iput-object v1, p0, Lc/t/m/g/g0;->d:Lc/t/m/g/g0$a;

    const-string v0, "ArSensorPro"

    const-string v1, "status:[shutdown]"

    .line 7
    invoke-static {v0, v1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

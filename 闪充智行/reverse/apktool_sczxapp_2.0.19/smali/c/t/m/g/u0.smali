.class public Lc/t/m/g/u0;
.super Lc/t/m/g/i3;
.source "TML"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/u0$a;,
        Lc/t/m/g/u0$b;,
        Lc/t/m/g/u0$c;
    }
.end annotation


# static fields
.field public static final e:[Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[",
            "Ljava/util/List<",
            "Lc/t/m/g/u0$c;",
            ">;"
        }
    .end annotation
.end field

.field public static final f:[Lc/t/m/g/u0$b;

.field public static final g:[Landroid/hardware/SensorEvent;

.field public static final h:Lc/t/m/g/u0;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    const/16 v0, 0x80

    .line 1
    new-array v1, v0, [Ljava/util/List;

    sput-object v1, Lc/t/m/g/u0;->e:[Ljava/util/List;

    .line 2
    new-array v1, v0, [Lc/t/m/g/u0$b;

    sput-object v1, Lc/t/m/g/u0;->f:[Lc/t/m/g/u0$b;

    .line 9
    new-array v0, v0, [Landroid/hardware/SensorEvent;

    sput-object v0, Lc/t/m/g/u0;->g:[Landroid/hardware/SensorEvent;

    .line 11
    new-instance v0, Lc/t/m/g/u0;

    invoke-direct {v0}, Lc/t/m/g/u0;-><init>()V

    sput-object v0, Lc/t/m/g/u0;->h:Lc/t/m/g/u0;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Lc/t/m/g/i3;-><init>()V

    return-void
.end method

.method public static declared-synchronized a(ILc/t/m/g/u0$a;)V
    .locals 6

    const-class v0, Lc/t/m/g/u0;

    monitor-enter v0

    if-nez p1, :cond_0

    monitor-exit v0

    return-void

    .line 38
    :cond_0
    :try_start_0
    sget-object v1, Lc/t/m/g/u0;->e:[Ljava/util/List;

    aget-object v1, v1, p0

    .line 39
    invoke-static {v1}, Lc/t/m/g/b5;->a(Ljava/util/Collection;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    monitor-exit v0

    return-void

    .line 41
    :cond_1
    :try_start_1
    invoke-static {v1}, Lc/t/m/g/b5;->a(Ljava/util/Collection;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    const/4 v2, 0x0

    goto :goto_0

    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    :goto_0
    const/4 v4, -0x1

    :goto_1
    if-ge v3, v2, :cond_4

    .line 43
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lc/t/m/g/u0$c;

    iget-object v5, v5, Lc/t/m/g/u0$c;->a:Lc/t/m/g/u0$a;

    if-ne v5, p1, :cond_3

    move v4, v3

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    if-ltz v4, :cond_5

    .line 48
    invoke-interface {v1, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 50
    :cond_5
    invoke-static {p0}, Lc/t/m/g/u0;->a(I)Z

    .line 52
    invoke-static {}, Lc/t/m/g/u0;->g()Z

    move-result p0

    if-eqz p0, :cond_6

    .line 53
    sget-object p0, Lc/t/m/g/u0;->h:Lc/t/m/g/u0;

    invoke-virtual {p0}, Lc/t/m/g/i3;->e()V

    const-string p0, "th_loc_sensor"

    .line 54
    invoke-static {p0}, Lc/t/m/g/l4;->b(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    :try_start_2
    const-string p1, "AndSensorPro"

    const-string v1, "unregisterSensorListener error."

    .line 57
    invoke-static {p1, v1, p0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_6
    :goto_2
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method

.method public static declared-synchronized a(Lc/t/m/g/u0$a;)V
    .locals 3

    const-class v0, Lc/t/m/g/u0;

    monitor-enter v0

    .line 58
    :try_start_0
    invoke-static {}, Lc/t/m/g/u0;->g()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    monitor-exit v0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 60
    :goto_0
    :try_start_1
    sget-object v2, Lc/t/m/g/u0;->e:[Ljava/util/List;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 61
    invoke-static {v1, p0}, Lc/t/m/g/u0;->a(ILc/t/m/g/u0$a;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static a(I)Z
    .locals 7

    .line 62
    sget-object v0, Lc/t/m/g/u0;->e:[Ljava/util/List;

    aget-object v1, v0, p0

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return v2

    :cond_0
    const-string v3, "sensor"

    .line 66
    invoke-static {v3}, Lc/t/m/g/g5;->b(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/hardware/SensorManager;

    .line 68
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 69
    invoke-virtual {v3, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    .line 70
    sget-object v4, Lc/t/m/g/u0;->h:Lc/t/m/g/u0;

    invoke-virtual {v3, v4, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 72
    sget-object v1, Lc/t/m/g/u0;->f:[Lc/t/m/g/u0$b;

    const/4 v3, 0x0

    aput-object v3, v1, p0

    .line 73
    aput-object v3, v0, p0

    .line 74
    sget-object v0, Lc/t/m/g/u0;->g:[Landroid/hardware/SensorEvent;

    aput-object v3, v0, p0

    return v2

    :cond_1
    const v0, 0x7fffffff

    .line 80
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v2, v4, :cond_3

    .line 81
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc/t/m/g/u0$c;

    .line 82
    iget v4, v4, Lc/t/m/g/u0$c;->b:I

    if-le v0, v4, :cond_2

    move v0, v4

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 86
    :cond_3
    sget-object v1, Lc/t/m/g/u0;->f:[Lc/t/m/g/u0$b;

    aget-object v2, v1, p0

    if-eqz v2, :cond_5

    .line 89
    iget v4, v2, Lc/t/m/g/u0$b;->a:I

    if-eq v0, v4, :cond_4

    goto :goto_1

    :cond_4
    const/4 p0, 0x1

    return p0

    .line 91
    :cond_5
    :goto_1
    invoke-virtual {v3, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v4

    .line 92
    sget-object v5, Lc/t/m/g/u0;->h:Lc/t/m/g/u0;

    invoke-virtual {v3, v5, v4}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;)V

    .line 94
    invoke-virtual {v5}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v6

    invoke-virtual {v3, v5, v4, v0, v6}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;ILandroid/os/Handler;)Z

    move-result v3

    if-nez v2, :cond_6

    .line 97
    new-instance v2, Lc/t/m/g/u0$b;

    invoke-direct {v2, p0, v0}, Lc/t/m/g/u0$b;-><init>(II)V

    goto :goto_2

    .line 99
    :cond_6
    iput v0, v2, Lc/t/m/g/u0$b;->a:I

    .line 101
    :goto_2
    aput-object v2, v1, p0

    return v3
.end method

.method public static a(IILc/t/m/g/u0$a;)Z
    .locals 5

    const/16 v0, 0xa

    if-lt p1, v0, :cond_9

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    if-eq p0, v1, :cond_2

    const/4 v1, 0x4

    if-ne p0, v1, :cond_1

    goto :goto_0

    :cond_1
    const v1, 0x9c40

    .line 1
    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :cond_2
    :goto_0
    :try_start_0
    const-string v1, "sensor"

    .line 5
    invoke-static {v1}, Lc/t/m/g/g5;->b(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/SensorManager;

    .line 6
    invoke-virtual {v1, p0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v1

    if-nez v1, :cond_3

    return v0

    .line 11
    :cond_3
    sget-object v1, Lc/t/m/g/u0;->h:Lc/t/m/g/u0;

    invoke-virtual {v1}, Lc/t/m/g/l3;->b()Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "th_loc_sensor"

    .line 12
    invoke-static {v2}, Lc/t/m/g/l4;->c(Ljava/lang/String;)Landroid/os/HandlerThread;

    move-result-object v2

    .line 13
    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-virtual {v1, v2}, Lc/t/m/g/i3;->b(Landroid/os/Looper;)I

    .line 16
    :cond_4
    sget-object v1, Lc/t/m/g/u0;->e:[Ljava/util/List;

    aget-object v2, v1, p0

    if-nez v2, :cond_5

    .line 18
    new-instance v2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    .line 19
    aput-object v2, v1, p0

    :cond_5
    const/4 v1, -0x1

    const/4 v3, 0x0

    .line 22
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_7

    .line 23
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc/t/m/g/u0$c;

    .line 24
    iget-object v4, v4, Lc/t/m/g/u0$c;->a:Lc/t/m/g/u0$a;

    if-ne p2, v4, :cond_6

    move v1, v3

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_7
    if-gez v1, :cond_8

    .line 29
    new-instance v1, Lc/t/m/g/u0$c;

    invoke-direct {v1, p0, p2, p1}, Lc/t/m/g/u0$c;-><init>(ILc/t/m/g/u0$a;I)V

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 31
    :cond_8
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lc/t/m/g/u0$c;

    .line 32
    iget v1, p2, Lc/t/m/g/u0$c;->b:I

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p2, Lc/t/m/g/u0$c;->b:I

    .line 34
    :goto_2
    invoke-static {p0}, Lc/t/m/g/u0;->a(I)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    const-string p1, "AndSensorPro"

    const-string p2, "registerSensorListener error."

    .line 36
    invoke-static {p1, p2, p0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0

    .line 37
    :cond_9
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "samplingPeriodUs is too fast, cannot use SENSOR_DELAY_*."

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static g()Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1
    :goto_0
    sget-object v2, Lc/t/m/g/u0;->e:[Ljava/util/List;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 2
    aget-object v2, v2, v1

    if-eqz v2, :cond_0

    return v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public a(Landroid/os/Looper;)I
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public a()Ljava/lang/String;
    .locals 1

    const-string v0, "AndSensorPro"

    return-object v0
.end method

.method public a(Landroid/os/Message;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    return-void
.end method

.method public c()V
    .locals 0

    return-void
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 2

    .line 1
    sget-object v0, Lc/t/m/g/u0;->g:[Landroid/hardware/SensorEvent;

    iget-object v1, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v1}, Landroid/hardware/Sensor;->getType()I

    move-result v1

    aput-object p1, v0, v1

    .line 2
    sget-object v0, Lc/t/m/g/u0;->e:[Ljava/util/List;

    iget-object v1, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v1}, Landroid/hardware/Sensor;->getType()I

    move-result v1

    aget-object v0, v0, v1

    if-eqz v0, :cond_0

    .line 4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/t/m/g/u0$c;

    .line 5
    iget-object v1, v1, Lc/t/m/g/u0$c;->a:Lc/t/m/g/u0$a;

    invoke-interface {v1, p1}, Lc/t/m/g/u0$a;->a(Landroid/hardware/SensorEvent;)V

    goto :goto_0

    :cond_0
    return-void
.end method

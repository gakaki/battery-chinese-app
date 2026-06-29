.class public Lc/t/m/g/g0$a;
.super Landroid/os/Handler;
.source "TML"

# interfaces
.implements Lc/t/m/g/u0$a;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lc/t/m/g/g0;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# static fields
.field public static final i:[F


# instance fields
.field public volatile a:Landroid/hardware/SensorEvent;

.field public volatile b:Landroid/hardware/SensorEvent;

.field public volatile c:J

.field public d:J

.field public e:J

.field public f:J

.field public g:I

.field public volatile h:D


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x3

    .line 1
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    sput-object v0, Lc/t/m/g/g0$a;->i:[F

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
    .end array-data
.end method

.method public constructor <init>(Landroid/os/Looper;)V
    .locals 2

    .line 1
    invoke-direct {p0, p1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const-wide/16 v0, 0x0

    .line 2
    iput-wide v0, p0, Lc/t/m/g/g0$a;->c:J

    .line 4
    iput-wide v0, p0, Lc/t/m/g/g0$a;->d:J

    .line 5
    iput-wide v0, p0, Lc/t/m/g/g0$a;->e:J

    .line 22
    iput-wide v0, p0, Lc/t/m/g/g0$a;->f:J

    const/4 p1, 0x0

    .line 93
    iput p1, p0, Lc/t/m/g/g0$a;->g:I

    const-wide/high16 v0, 0x4049000000000000L    # 50.0

    .line 94
    iput-wide v0, p0, Lc/t/m/g/g0$a;->h:D

    const-wide/16 v0, 0x28

    .line 95
    iput-wide v0, p0, Lc/t/m/g/g0$a;->d:J

    return-void
.end method


# virtual methods
.method public a(Landroid/hardware/SensorEvent;)V
    .locals 9

    .line 62
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 80
    :cond_0
    iput-object p1, p0, Lc/t/m/g/g0$a;->b:Landroid/hardware/SensorEvent;

    return-void

    .line 81
    :cond_1
    iput-object p1, p0, Lc/t/m/g/g0$a;->a:Landroid/hardware/SensorEvent;

    .line 82
    iget p1, p0, Lc/t/m/g/g0$a;->g:I

    add-int/2addr p1, v1

    iput p1, p0, Lc/t/m/g/g0$a;->g:I

    const/16 v0, 0x19

    const-wide/16 v1, 0x0

    if-eq p1, v0, :cond_3

    .line 83
    iget-wide v3, p0, Lc/t/m/g/g0$a;->c:J

    cmp-long p1, v3, v1

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    :goto_0
    return-void

    .line 84
    :cond_3
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 85
    iget-wide v5, p0, Lc/t/m/g/g0$a;->c:J

    const-wide/high16 v7, 0x4049000000000000L    # 50.0

    cmp-long p1, v5, v1

    if-eqz p1, :cond_5

    .line 86
    iget-wide v0, p0, Lc/t/m/g/g0$a;->c:J

    cmp-long p1, v3, v0

    if-nez p1, :cond_4

    goto :goto_2

    .line 87
    :cond_4
    iget-wide v0, p0, Lc/t/m/g/g0$a;->c:J

    sub-long v0, v3, v0

    long-to-double v0, v0

    const-wide/high16 v5, 0x4039000000000000L    # 25.0

    div-double/2addr v0, v5

    const-wide v5, 0x408f400000000000L    # 1000.0

    div-double v7, v5, v0

    :goto_2
    iput-wide v7, p0, Lc/t/m/g/g0$a;->h:D

    goto :goto_3

    .line 89
    :cond_5
    iput-wide v7, p0, Lc/t/m/g/g0$a;->h:D

    .line 92
    :goto_3
    iput-wide v3, p0, Lc/t/m/g/g0$a;->c:J

    const/4 p1, 0x0

    .line 93
    iput p1, p0, Lc/t/m/g/g0$a;->g:I

    return-void
.end method

.method public final a(Landroid/os/Message;)V
    .locals 14

    .line 1
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x7d1

    if-eq p1, v0, :cond_0

    goto/16 :goto_7

    .line 4
    :cond_0
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    const-wide/16 v1, 0x14

    .line 5
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 7
    iget-object p1, p0, Lc/t/m/g/g0$a;->a:Landroid/hardware/SensorEvent;

    const-string v0, "AR"

    const-wide/16 v1, 0x7530

    const/4 v3, 0x1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lc/t/m/g/g0$a;->b:Landroid/hardware/SensorEvent;

    if-nez p1, :cond_4

    .line 8
    :cond_1
    iget-wide v6, p0, Lc/t/m/g/g0$a;->f:J

    sub-long v6, v4, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    cmp-long p1, v6, v1

    if-ltz p1, :cond_4

    .line 9
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v6, "acc:"

    invoke-direct {p1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, p0, Lc/t/m/g/g0$a;->a:Landroid/hardware/SensorEvent;

    const/4 v7, 0x0

    if-nez v6, :cond_2

    const/4 v6, 0x1

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    :goto_0
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ",gyr:"

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lc/t/m/g/g0$a;->b:Landroid/hardware/SensorEvent;

    if-nez v6, :cond_3

    const/4 v7, 0x1

    :cond_3
    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    iput-wide v4, p0, Lc/t/m/g/g0$a;->f:J

    .line 19
    :cond_4
    iget-wide v6, p0, Lc/t/m/g/g0$a;->e:J

    sub-long v6, v4, v6

    iget-wide v8, p0, Lc/t/m/g/g0$a;->d:J

    cmp-long p1, v6, v8

    if-gez p1, :cond_5

    goto/16 :goto_7

    .line 23
    :cond_5
    iput-wide v4, p0, Lc/t/m/g/g0$a;->e:J

    .line 26
    iget-object p1, p0, Lc/t/m/g/g0$a;->a:Landroid/hardware/SensorEvent;

    const/4 v6, 0x4

    const/4 v9, 0x2

    if-eqz p1, :cond_6

    iget-object p1, p0, Lc/t/m/g/g0$a;->b:Landroid/hardware/SensorEvent;

    if-nez p1, :cond_6

    const/4 p1, 0x1

    goto :goto_1

    .line 28
    :cond_6
    iget-object p1, p0, Lc/t/m/g/g0$a;->a:Landroid/hardware/SensorEvent;

    if-nez p1, :cond_7

    iget-object p1, p0, Lc/t/m/g/g0$a;->b:Landroid/hardware/SensorEvent;

    if-eqz p1, :cond_7

    const/4 p1, 0x2

    goto :goto_1

    .line 30
    :cond_7
    iget-object p1, p0, Lc/t/m/g/g0$a;->a:Landroid/hardware/SensorEvent;

    if-eqz p1, :cond_8

    iget-object p1, p0, Lc/t/m/g/g0$a;->b:Landroid/hardware/SensorEvent;

    if-eqz p1, :cond_8

    const/4 p1, 0x3

    goto :goto_1

    :cond_8
    const/4 p1, 0x4

    :goto_1
    if-eq p1, v9, :cond_13

    if-ne p1, v6, :cond_9

    goto/16 :goto_7

    .line 39
    :cond_9
    sget-boolean v6, Lc/t/m/g/m0;->d:Z

    if-eqz v6, :cond_a

    const/4 v8, 0x1

    goto :goto_2

    :cond_a
    move v8, p1

    .line 43
    :goto_2
    iget-object p1, p0, Lc/t/m/g/g0$a;->a:Landroid/hardware/SensorEvent;

    if-eqz p1, :cond_c

    iget-object p1, p0, Lc/t/m/g/g0$a;->a:Landroid/hardware/SensorEvent;

    iget p1, p1, Landroid/hardware/SensorEvent;->accuracy:I

    if-gt p1, v3, :cond_b

    goto :goto_3

    :cond_b
    iget-object p1, p0, Lc/t/m/g/g0$a;->a:Landroid/hardware/SensorEvent;

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    goto :goto_4

    :cond_c
    :goto_3
    sget-object p1, Lc/t/m/g/g0$a;->i:[F

    :goto_4
    move-object v6, p1

    const/4 p1, 0x0

    if-ne v8, v3, :cond_d

    move-object v7, p1

    goto :goto_5

    .line 44
    :cond_d
    iget-object v7, p0, Lc/t/m/g/g0$a;->b:Landroid/hardware/SensorEvent;

    iget-object v7, v7, Landroid/hardware/SensorEvent;->values:[F

    .line 45
    :goto_5
    iget-object v10, p0, Lc/t/m/g/g0$a;->a:Landroid/hardware/SensorEvent;

    iget v10, v10, Landroid/hardware/SensorEvent;->accuracy:I

    if-ne v8, v3, :cond_e

    const/4 v3, -0x1

    goto :goto_6

    .line 46
    :cond_e
    iget-object v3, p0, Lc/t/m/g/g0$a;->b:Landroid/hardware/SensorEvent;

    iget v3, v3, Landroid/hardware/SensorEvent;->accuracy:I

    .line 47
    :goto_6
    iget-wide v11, p0, Lc/t/m/g/g0$a;->f:J

    sub-long v11, v4, v11

    invoke-static {v11, v12}, Ljava/lang/Math;->abs(J)J

    move-result-wide v11

    cmp-long v13, v11, v1

    if-ltz v13, :cond_f

    .line 48
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "accuracy:acc="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", gyr="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 49
    iput-wide v4, p0, Lc/t/m/g/g0$a;->f:J

    .line 52
    :cond_f
    invoke-static {}, Lc/t/m/g/d0;->c()Lc/t/m/g/d0;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 53
    invoke-static {}, Lc/t/m/g/d0;->c()Lc/t/m/g/d0;

    move-result-object v3

    invoke-virtual/range {v3 .. v8}, Lc/t/m/g/d0;->a(J[F[FI)V

    .line 55
    :cond_10
    iget-wide v0, p0, Lc/t/m/g/g0$a;->c:J

    sub-long v0, v4, v0

    const-wide/16 v2, 0x9c4

    cmp-long v6, v0, v2

    if-gtz v6, :cond_11

    iget-wide v0, p0, Lc/t/m/g/g0$a;->h:D

    const-wide/high16 v2, 0x4034000000000000L    # 20.0

    cmpg-double v6, v0, v2

    if-gez v6, :cond_13

    .line 57
    :cond_11
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Ar reset by sensor:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Lc/t/m/g/g0$a;->c:J

    sub-long/2addr v4, v1

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lc/t/m/g/g0$a;->h:D

    invoke-static {v1, v2, v9}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SensorHandler"

    invoke-static {v1, v0}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    invoke-static {}, Lc/t/m/g/d0;->c()Lc/t/m/g/d0;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 59
    invoke-static {}, Lc/t/m/g/d0;->c()Lc/t/m/g/d0;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/d0;->d()V

    .line 61
    :cond_12
    iput-object p1, p0, Lc/t/m/g/g0$a;->b:Landroid/hardware/SensorEvent;

    iput-object p1, p0, Lc/t/m/g/g0$a;->a:Landroid/hardware/SensorEvent;

    :cond_13
    :goto_7
    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Lc/t/m/g/g0$a;->a(Landroid/os/Message;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " error."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SensorHandler"

    invoke-static {v1, v0, p1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

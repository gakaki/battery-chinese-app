.class public Lc/t/m/g/f0;
.super Lc/t/m/g/i3;
.source "TML"


# instance fields
.field public e:J

.field public f:Lc/t/m/g/g0;

.field public g:Lc/t/m/g/e0;

.field public h:Lc/t/m/g/h0;

.field public i:Lc/t/m/g/d0;

.field public j:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lc/t/m/g/s;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lc/t/m/g/i3;-><init>()V

    const-wide/16 v0, 0x1388

    .line 2
    iput-wide v0, p0, Lc/t/m/g/f0;->e:J

    .line 12
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/f0;->j:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 13
    new-instance v0, Lc/t/m/g/g0;

    invoke-direct {v0}, Lc/t/m/g/g0;-><init>()V

    iput-object v0, p0, Lc/t/m/g/f0;->f:Lc/t/m/g/g0;

    .line 14
    new-instance v0, Lc/t/m/g/e0;

    invoke-direct {v0}, Lc/t/m/g/e0;-><init>()V

    iput-object v0, p0, Lc/t/m/g/f0;->g:Lc/t/m/g/e0;

    .line 16
    invoke-virtual {p0}, Lc/t/m/g/f0;->g()V

    return-void
.end method

.method public static a(Landroid/content/Context;)I
    .locals 13

    .line 141
    const-string v0, ","

    .line 0
    const-string v1, "min,"

    const-string v2, "sen,"

    .line 141
    sget-boolean v3, Lc/t/m/g/m0;->d:Z

    const/4 v4, 0x6

    if-eqz v3, :cond_0

    return v4

    :cond_0
    :try_start_0
    const-string v3, "sensor"

    .line 147
    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/hardware/SensorManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x2

    const-string v5, "ar"

    if-nez p0, :cond_1

    :try_start_1
    const-string p0, "senMgr,null"

    .line 149
    invoke-static {v5, p0}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    :cond_1
    const/4 v6, 0x1

    .line 152
    invoke-virtual {p0, v6}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v7

    const/4 v8, 0x4

    .line 153
    invoke-virtual {p0, v8}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v8, "pseudo"

    const/4 v9, 0x0

    if-eqz v7, :cond_2

    .line 155
    :try_start_2
    invoke-virtual {v7}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_2

    const/4 v10, 0x1

    goto :goto_0

    :cond_2
    const/4 v10, 0x0

    :goto_0
    if-eqz p0, :cond_3

    .line 156
    invoke-virtual {p0}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_3

    goto :goto_1

    :cond_3
    const/4 v6, 0x0

    .line 157
    :goto_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v10, :cond_4

    if-nez v6, :cond_4

    goto :goto_2

    :cond_4
    const v2, 0xa9d6

    if-eqz v10, :cond_5

    if-nez v6, :cond_5

    .line 165
    invoke-virtual {v7}, Landroid/hardware/Sensor;->getMinDelay()I

    move-result p0

    .line 166
    invoke-virtual {v7}, Landroid/hardware/Sensor;->getMinDelay()I

    move-result v3

    move v9, p0

    const/4 p0, 0x0

    if-le v3, v2, :cond_9

    goto :goto_4

    :cond_5
    if-nez v10, :cond_6

    if-eqz v6, :cond_6

    :goto_2
    const/4 p0, 0x0

    const/4 v4, 0x2

    goto :goto_5

    .line 172
    :cond_6
    invoke-virtual {p0}, Landroid/hardware/Sensor;->getMinDelay()I

    move-result p0

    .line 173
    invoke-virtual {v7}, Landroid/hardware/Sensor;->getMinDelay()I

    move-result v3

    if-gt v3, v2, :cond_8

    if-le p0, v2, :cond_7

    goto :goto_3

    :cond_7
    move v9, v3

    const/4 v4, 0x0

    goto :goto_5

    :cond_8
    :goto_3
    move v9, v3

    :goto_4
    const/4 v4, 0x3

    .line 178
    :cond_9
    :goto_5
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v5, p0}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return v4

    :catchall_0
    const/16 p0, 0x64

    return p0
.end method

.method public static b(Landroid/content/Context;)I
    .locals 0

    .line 23
    invoke-static {p0}, Lc/t/m/g/f0;->a(Landroid/content/Context;)I

    move-result p0

    return p0
.end method


# virtual methods
.method public a(Landroid/os/Looper;)I
    .locals 13

    const-string p1, "ArMgrImpl"

    const-string v0, "ar listeners size = "

    const/4 v1, -0x1

    .line 51
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v2

    if-nez v2, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_3

    .line 52
    invoke-virtual {v2}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->isAlive()Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    .line 55
    :cond_1
    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lc/t/m/g/f0;->b(Landroid/content/Context;)I

    move-result v12

    if-eqz v12, :cond_2

    const/4 v3, 0x6

    if-eq v12, v3, :cond_2

    const/4 p1, -0x2

    return p1

    .line 59
    :cond_2
    new-instance v4, Lc/t/m/g/d0;

    invoke-direct {v4}, Lc/t/m/g/d0;-><init>()V

    iput-object v4, p0, Lc/t/m/g/f0;->i:Lc/t/m/g/d0;

    .line 60
    sget-object v8, Lc/t/m/g/o0;->a:[[D

    sget-object v9, Lc/t/m/g/o0;->b:[[D

    sget-object v10, Lc/t/m/g/z;->d:[[D

    sget-object v11, Lc/t/m/g/z;->e:[D

    const/4 v5, 0x3

    const/16 v6, 0x19

    const v7, 0x3f4ccccd    # 0.8f

    invoke-virtual/range {v4 .. v12}, Lc/t/m/g/d0;->a(IIF[[D[[D[[D[DI)V

    .line 63
    iget-object v3, p0, Lc/t/m/g/f0;->f:Lc/t/m/g/g0;

    invoke-virtual {p0, v3, v2}, Lc/t/m/g/f0;->a(Lc/t/m/g/j3;Landroid/os/Looper;)V

    .line 64
    iget-object v3, p0, Lc/t/m/g/f0;->g:Lc/t/m/g/e0;

    invoke-virtual {p0, v3, v2}, Lc/t/m/g/f0;->a(Lc/t/m/g/j3;Landroid/os/Looper;)V

    .line 65
    iget-object v3, p0, Lc/t/m/g/f0;->h:Lc/t/m/g/h0;

    invoke-virtual {p0, v3, v2}, Lc/t/m/g/f0;->a(Lc/t/m/g/j3;Landroid/os/Looper;)V

    const/16 v2, 0x3e9

    const-wide/16 v3, 0x7d0

    .line 67
    invoke-virtual {p0, v2, v3, v4}, Lc/t/m/g/i3;->a(IJ)Z

    .line 68
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lc/t/m/g/f0;->j:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 p1, 0x0

    return p1

    :cond_3
    :goto_1
    return v1

    :catchall_0
    move-exception v0

    const-string v2, "startupSubPro error."

    .line 70
    invoke-static {p1, v2, v0}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 71
    instance-of p1, v0, Ljava/lang/UnsatisfiedLinkError;

    if-eqz p1, :cond_4

    const/4 p1, 0x5

    return p1

    :cond_4
    return v1
.end method

.method public final a(JJJ)J
    .locals 0

    .line 49
    invoke-static {p1, p2, p5, p6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    .line 50
    invoke-static {p3, p4, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public a()Ljava/lang/String;
    .locals 1

    const-string v0, "ArMgrImpl"

    return-object v0
.end method

.method public a(Landroid/os/Message;)V
    .locals 31

    move-object/from16 v0, p0

    .line 79
    invoke-virtual {v0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v1

    if-nez v1, :cond_0

    goto/16 :goto_0

    :cond_0
    move-object/from16 v1, p1

    .line 82
    iget v1, v1, Landroid/os/Message;->what:I

    const/16 v2, 0x3e9

    if-eq v1, v2, :cond_1

    goto/16 :goto_0

    .line 84
    :cond_1
    iget-wide v3, v0, Lc/t/m/g/f0;->e:J

    invoke-virtual {v0, v2, v3, v4}, Lc/t/m/g/i3;->a(IJ)Z

    .line 85
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 87
    new-instance v3, Lc/t/m/g/j0;

    invoke-direct {v3}, Lc/t/m/g/j0;-><init>()V

    .line 88
    sget-boolean v4, Lc/t/m/g/m0;->b:Z

    const-string v5, "ArMgrImpl"

    if-eqz v4, :cond_3

    .line 89
    iget-object v4, v0, Lc/t/m/g/f0;->i:Lc/t/m/g/d0;

    invoke-virtual {v4, v1, v2}, Lc/t/m/g/d0;->a(J)[D

    move-result-object v4

    if-eqz v4, :cond_3

    .line 92
    invoke-virtual {v3, v4}, Lc/t/m/g/j0;->c([D)V

    .line 93
    iget-object v4, v0, Lc/t/m/g/f0;->i:Lc/t/m/g/d0;

    invoke-virtual {v4}, Lc/t/m/g/d0;->a()[D

    move-result-object v4

    .line 94
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 95
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "getArClassifyResultWithNoGpsFromJava,"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Ljava/util/Arrays;->toString([D)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    :cond_2
    invoke-virtual {v3, v4}, Lc/t/m/g/j0;->d([D)V

    .line 98
    invoke-virtual {v0, v3}, Lc/t/m/g/f0;->a(Lc/t/m/g/q;)V

    .line 104
    :cond_3
    new-instance v4, Lc/t/m/g/j0;

    invoke-direct {v4}, Lc/t/m/g/j0;-><init>()V

    .line 105
    sget-boolean v6, Lc/t/m/g/m0;->a:Z

    if-eqz v6, :cond_7

    .line 106
    iget-object v6, v0, Lc/t/m/g/f0;->i:Lc/t/m/g/d0;

    invoke-virtual {v6, v1, v2}, Lc/t/m/g/d0;->b(J)[D

    move-result-object v1

    if-eqz v1, :cond_7

    .line 108
    iget-object v2, v0, Lc/t/m/g/f0;->i:Lc/t/m/g/d0;

    invoke-virtual {v2}, Lc/t/m/g/d0;->b()[D

    move-result-object v2

    .line 109
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v6

    if-eqz v6, :cond_5

    const/4 v6, 0x7

    if-nez v2, :cond_4

    .line 111
    new-array v2, v6, [D

    .line 113
    :cond_4
    sget-object v7, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    const/4 v8, 0x2

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const/4 v10, 0x0

    aget-wide v11, v1, v10

    invoke-static {v11, v12}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    const/4 v12, 0x1

    aget-wide v13, v1, v12

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    aget-wide v14, v1, v8

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    const/4 v15, 0x3

    aget-wide v16, v1, v15

    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v16

    const/16 v17, 0x4

    aget-wide v18, v1, v17

    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v18

    const/16 v19, 0x5

    aget-wide v20, v1, v19

    invoke-static/range {v20 .. v21}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v20

    const/16 v21, 0x6

    aget-wide v22, v1, v21

    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v22

    aget-wide v23, v2, v10

    invoke-static/range {v23 .. v24}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v23

    aget-wide v24, v2, v12

    invoke-static/range {v24 .. v25}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v24

    aget-wide v25, v2, v8

    invoke-static/range {v25 .. v26}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v25

    aget-wide v26, v2, v15

    invoke-static/range {v26 .. v27}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v26

    aget-wide v27, v2, v17

    invoke-static/range {v27 .. v28}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v27

    aget-wide v28, v2, v19

    invoke-static/range {v28 .. v29}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v28

    aget-wide v29, v2, v21

    invoke-static/range {v29 .. v30}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v29

    const/16 p1, 0x7

    const/16 v6, 0xf

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v9, v6, v10

    aput-object v11, v6, v12

    aput-object v13, v6, v8

    aput-object v14, v6, v15

    aput-object v16, v6, v17

    aput-object v18, v6, v19

    aput-object v20, v6, v21

    aput-object v22, v6, p1

    const/16 v8, 0x8

    aput-object v23, v6, v8

    const/16 v8, 0x9

    aput-object v24, v6, v8

    const/16 v8, 0xa

    aput-object v25, v6, v8

    const/16 v8, 0xb

    aput-object v26, v6, v8

    const/16 v8, 0xc

    aput-object v27, v6, v8

    const/16 v8, 0xd

    aput-object v28, v6, v8

    const/16 v8, 0xe

    aput-object v29, v6, v8

    const-string v8, "%d&&%.2f,%.2f,%.2f,%.2f,%.2f,%.2f,%.2f&&%.2f,%.2f,%.2f,%.2f,%.2f,%.2f,%.2f"

    invoke-static {v7, v8, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 114
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, ",dar,"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "TxFusionProvider"

    .line 115
    invoke-static {v7, v6}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 117
    :cond_5
    invoke-virtual {v4, v1}, Lc/t/m/g/j0;->a([D)V

    .line 119
    invoke-virtual {v4, v2}, Lc/t/m/g/j0;->a([D)V

    .line 121
    iget-object v6, v0, Lc/t/m/g/f0;->i:Lc/t/m/g/d0;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8, v1, v2}, Lc/t/m/g/d0;->a(J[D[D)V

    .line 123
    invoke-virtual {v4, v1}, Lc/t/m/g/j0;->c([D)V

    .line 124
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 125
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v6, "getArClassifyResultWithNoGpsFromNative,"

    invoke-direct {v1, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/util/Arrays;->toString([D)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lc/t/m/g/u4;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 127
    :cond_6
    invoke-virtual {v4, v2}, Lc/t/m/g/j0;->d([D)V

    .line 128
    invoke-virtual {v0, v4}, Lc/t/m/g/f0;->b(Lc/t/m/g/q;)V

    .line 133
    :cond_7
    sget-boolean v1, Lc/t/m/g/m0;->b:Z

    if-eqz v1, :cond_8

    .line 135
    invoke-virtual {v0, v3}, Lc/t/m/g/f0;->c(Lc/t/m/g/q;)V

    return-void

    .line 136
    :cond_8
    sget-boolean v1, Lc/t/m/g/m0;->a:Z

    if-eqz v1, :cond_9

    .line 138
    invoke-virtual {v0, v4}, Lc/t/m/g/f0;->c(Lc/t/m/g/q;)V

    :cond_9
    :goto_0
    return-void
.end method

.method public final a(Lc/t/m/g/j3;Landroid/os/Looper;)V
    .locals 0

    if-eqz p1, :cond_0

    .line 72
    invoke-virtual {p1, p2}, Lc/t/m/g/j3;->a(Landroid/os/Looper;)I

    :cond_0
    return-void
.end method

.method public final a(Lc/t/m/g/q;)V
    .locals 2

    .line 139
    iget-object v0, p0, Lc/t/m/g/f0;->j:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/t/m/g/s;

    .line 140
    invoke-interface {v1, p1}, Lc/t/m/g/s;->a(Lc/t/m/g/q;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public a(Lc/t/m/g/s;)V
    .locals 2

    .line 76
    iget-object v0, p0, Lc/t/m/g/f0;->j:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 77
    iget-object v0, p0, Lc/t/m/g/f0;->j:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "addArListener:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ArMgrImpl"

    invoke-static {v0, p1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public final varargs a([Lc/t/m/g/j3;)V
    .locals 3

    .line 73
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    if-eqz v2, :cond_0

    .line 75
    invoke-virtual {v2}, Lc/t/m/g/k3;->c()V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 9

    const-string v0, "setArData:"

    const-string v1, "ArMgrImpl"

    .line 1
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "set_is_d"

    .line 3
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const-string p1, "true"

    .line 4
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    sput-boolean p1, Lc/t/m/g/m0;->c:Z

    return v1

    :cond_0
    const-string v0, "set_ar_detect_cycle"

    .line 5
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 6
    invoke-static {p2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v5, 0x3e8

    const-wide/16 v7, 0x3a98

    move-object v2, p0

    :try_start_1
    invoke-virtual/range {v2 .. v8}, Lc/t/m/g/f0;->a(JJJ)J

    move-result-wide p1

    iput-wide p1, v2, Lc/t/m/g/f0;->e:J

    return v1

    :cond_1
    move-object v2, p0

    const-string v0, "set_ar_model_tran_p"

    .line 7
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 8
    sget-object p1, Lc/t/m/g/o0;->a:[[D

    invoke-virtual {p0, p1, p2}, Lc/t/m/g/f0;->a([[DLjava/lang/String;)Z

    move-result p1

    return p1

    :cond_2
    const-string v0, "set_ar_speed_model"

    .line 9
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 10
    sget-object p1, Lc/t/m/g/o0;->b:[[D

    invoke-virtual {p0, p1, p2}, Lc/t/m/g/f0;->a([[DLjava/lang/String;)Z

    move-result p1

    return p1

    :cond_3
    const-string v0, "set_ar_svm_coefs"

    .line 11
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 12
    sget-object p1, Lc/t/m/g/z;->d:[[D

    invoke-virtual {p0, p1, p2}, Lc/t/m/g/f0;->a([[DLjava/lang/String;)Z

    move-result p1

    return p1

    :cond_4
    const-string v0, "set_ar_svm_bias"

    .line 13
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 14
    sget-object p1, Lc/t/m/g/z;->e:[D

    invoke-virtual {p0, p1, p2}, Lc/t/m/g/f0;->a([DLjava/lang/String;)Z

    move-result p1

    return p1

    :cond_5
    const-string v0, "set_ar_lr_coefs"

    .line 15
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 16
    sget-object p1, Lc/t/m/g/x;->a:[[D

    invoke-virtual {p0, p1, p2}, Lc/t/m/g/f0;->a([[DLjava/lang/String;)Z

    move-result p1

    return p1

    :cond_6
    const-string v0, "set_ar_lr_bias"

    .line 17
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 18
    sget-object p1, Lc/t/m/g/x;->b:[D

    invoke-virtual {p0, p1, p2}, Lc/t/m/g/f0;->a([DLjava/lang/String;)Z

    move-result p1

    return p1

    :cond_7
    const-string v0, "set_ar_open_available_checker"

    .line 19
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 20
    invoke-static {p2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    sput-boolean p1, Lc/t/m/g/t;->i:Z

    return v1

    :cond_8
    const-string v0, "set_ar_register_gps_type"

    .line 21
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 22
    iget-object p1, v2, Lc/t/m/g/f0;->g:Lc/t/m/g/e0;

    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Lc/t/m/g/e0;->a(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return v1

    :catchall_0
    move-object v2, p0

    :catchall_1
    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public final a([DLjava/lang/String;)Z
    .locals 5

    const-string v0, ","

    .line 39
    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 40
    array-length v0, p2

    array-length v1, p1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 43
    :cond_0
    invoke-static {}, Lc/t/m/g/n3;->a()Lc/t/m/g/n3;

    move-result-object v0

    array-length v1, p1

    invoke-virtual {v0, v1}, Lc/t/m/g/n3;->a(I)[D

    move-result-object v0

    const/4 v1, 0x0

    .line 44
    :goto_0
    array-length v3, v0

    if-ge v1, v3, :cond_1

    .line 45
    aget-object v3, p2, v1

    invoke-static {v3}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v3

    aput-wide v3, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 47
    :cond_1
    array-length p2, p1

    invoke-static {v0, v2, p1, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 48
    invoke-static {}, Lc/t/m/g/n3;->a()Lc/t/m/g/n3;

    move-result-object p1

    invoke-virtual {p1, v0}, Lc/t/m/g/n3;->a([D)V

    const/4 p1, 0x1

    return p1
.end method

.method public final a([[DLjava/lang/String;)Z
    .locals 9

    const-string v0, ";"

    .line 23
    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    .line 24
    array-length v0, p2

    array-length v1, p1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_0

    return v2

    .line 28
    :cond_0
    array-length v0, p1

    aget-object v1, p1, v2

    array-length v1, v1

    const/4 v3, 0x2

    new-array v3, v3, [I

    const/4 v4, 0x1

    aput v1, v3, v4

    aput v0, v3, v2

    sget-object v0, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v0, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[D

    const/4 v1, 0x0

    .line 29
    :goto_0
    array-length v3, p2

    if-ge v1, v3, :cond_3

    .line 30
    aget-object v3, p2, v1

    const-string v5, ","

    invoke-virtual {v3, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 31
    array-length v5, v3

    aget-object v6, p1, v1

    array-length v6, v6

    if-eq v5, v6, :cond_1

    return v2

    :cond_1
    const/4 v5, 0x0

    .line 34
    :goto_1
    array-length v6, v3

    if-ge v5, v6, :cond_2

    .line 35
    aget-object v6, v0, v1

    aget-object v7, v3, v5

    invoke-static {v7}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v7

    aput-wide v7, v6, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 38
    :cond_3
    invoke-static {p1, v0}, Lc/t/m/g/b3;->a([[D[[D)V

    return v4
.end method

.method public b(Landroid/os/Looper;)I
    .locals 3

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/l3;->b()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/f0;->b(Landroid/content/Context;)I

    move-result v0

    :goto_0
    if-eqz v0, :cond_1

    const/4 v1, 0x6

    if-ne v0, v1, :cond_3

    .line 3
    :cond_1
    invoke-super {p0, p1}, Lc/t/m/g/i3;->b(Landroid/os/Looper;)I

    move-result p1

    if-gez p1, :cond_2

    const/16 p1, 0x64

    const/16 v0, 0x64

    goto :goto_1

    :cond_2
    move v0, p1

    :goto_1
    if-eqz v0, :cond_3

    const-wide/16 v1, 0xc8

    .line 8
    invoke-super {p0, v1, v2}, Lc/t/m/g/i3;->a(J)V

    .line 11
    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "startup : "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", ar : "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/r;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", common lib: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/x2;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "ArMgrImpl"

    invoke-static {v1, p1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public final b(Lc/t/m/g/q;)V
    .locals 2

    .line 17
    iget-object v0, p0, Lc/t/m/g/f0;->j:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/t/m/g/s;

    .line 18
    invoke-interface {v1, p1}, Lc/t/m/g/s;->c(Lc/t/m/g/q;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public b(Lc/t/m/g/s;)V
    .locals 3

    const-string v0, "ArMgrImpl"

    if-nez p1, :cond_0

    .line 12
    iget-object p1, p0, Lc/t/m/g/f0;->j:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V

    const-string p1, "removeArListener:clear all"

    .line 13
    invoke-static {v0, p1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 15
    :cond_0
    iget-object v1, p0, Lc/t/m/g/f0;->j:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 16
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "removeArListener:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "@"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public c()V
    .locals 3

    const/4 v0, 0x3

    .line 1
    new-array v0, v0, [Lc/t/m/g/j3;

    iget-object v1, p0, Lc/t/m/g/f0;->f:Lc/t/m/g/g0;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    iget-object v1, p0, Lc/t/m/g/f0;->g:Lc/t/m/g/e0;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    iget-object v1, p0, Lc/t/m/g/f0;->h:Lc/t/m/g/h0;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    invoke-virtual {p0, v0}, Lc/t/m/g/f0;->a([Lc/t/m/g/j3;)V

    .line 4
    iget-object v0, p0, Lc/t/m/g/f0;->i:Lc/t/m/g/d0;

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {v0}, Lc/t/m/g/d0;->e()V

    :cond_0
    const/4 v0, 0x0

    .line 7
    iput-object v0, p0, Lc/t/m/g/f0;->i:Lc/t/m/g/d0;

    const-string v0, "ArMgrImpl"

    const-string v1, "status : [shutdown]"

    .line 8
    invoke-static {v0, v1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public final c(Lc/t/m/g/q;)V
    .locals 2

    .line 9
    iget-object v0, p0, Lc/t/m/g/f0;->j:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lc/t/m/g/s;

    .line 10
    invoke-interface {v1, p1}, Lc/t/m/g/s;->b(Lc/t/m/g/q;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final g()V
    .locals 3

    const-string v0, "ArMgrImpl"

    const-string v1, "set ar default settings."

    .line 1
    invoke-static {v0, v1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    invoke-static {}, Lc/t/m/g/o0;->a()Ljava/util/HashMap;

    move-result-object v0

    .line 3
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 4
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v2, v1}, Lc/t/m/g/f0;->a(Ljava/lang/String;Ljava/lang/String;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

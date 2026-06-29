.class public Lc/t/m/g/e8;
.super Ljava/lang/Object;
.source "TML"


# direct methods
.method public static a(Landroid/location/GnssClock;)Ljava/lang/String;
    .locals 7

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 28
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Raw,"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 29
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssClock;)J

    move-result-wide v3

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/location/GnssClock;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssClock;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_0

    :cond_1
    move-object v3, v0

    :goto_0
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$3(Landroid/location/GnssClock;)Z

    move-result v3

    const/4 v4, 0x6

    if-eqz v3, :cond_2

    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/location/GnssClock;)D

    move-result-wide v5

    invoke-static {v5, v6, v4}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_2
    move-object v3, v0

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/location/GnssClock;)J

    move-result-wide v5

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/location/GnssClock;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/location/GnssClock;)D

    move-result-wide v5

    invoke-static {v5, v6, v4}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    move-object v3, v0

    :goto_2
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$1(Landroid/location/GnssClock;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$1(Landroid/location/GnssClock;)D

    move-result-wide v5

    invoke-static {v5, v6, v4}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v3

    goto :goto_3

    :cond_4
    move-object v3, v0

    :goto_3
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssClock;)Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssClock;)D

    move-result-wide v5

    invoke-static {v5, v6, v4}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :cond_5
    move-object v3, v0

    :goto_4
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssClock;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssClock;)D

    move-result-wide v5

    invoke-static {v5, v6, v4}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v0

    :cond_6
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssClock;)I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/location/GnssMeasurement;)Ljava/lang/String;
    .locals 2

    .line 39
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lc/t/m/g/e8;->b(Landroid/location/GnssMeasurement;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lc/t/m/g/e8;->c(Landroid/location/GnssMeasurement;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/location/GnssMeasurementsEvent;)Ljava/lang/String;
    .locals 3

    .line 22
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurementsEvent;)Landroid/location/GnssClock;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/e8;->a(Landroid/location/GnssClock;)Ljava/lang/String;

    move-result-object v0

    .line 23
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ";"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurementsEvent;)Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/location/GnssMeasurement;

    move-result-object v0

    .line 25
    invoke-static {v0}, Lc/t/m/g/e8;->a(Landroid/location/GnssMeasurement;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "#"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 27
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static a(Landroid/location/Location;Landroid/location/GnssStatus;)Ljava/lang/String;
    .locals 20

    move-object/from16 v0, p1

    .line 1
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 2
    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getTime()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getLatitude()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    .line 3
    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getAltitude()D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getAccuracy()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getBearing()F

    move-result v7

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    .line 4
    invoke-virtual/range {p0 .. p0}, Landroid/location/Location;->getSpeed()F

    move-result v8

    invoke-static {v8}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-static {}, Lc/t/m/g/g5;->g()Ljava/lang/String;

    move-result-object v9

    const/16 v10, 0x8

    new-array v10, v10, [Ljava/lang/Object;

    const/4 v11, 0x0

    aput-object v2, v10, v11

    const/4 v2, 0x1

    aput-object v3, v10, v2

    const/4 v3, 0x2

    aput-object v4, v10, v3

    const/4 v4, 0x3

    aput-object v5, v10, v4

    const/4 v5, 0x4

    aput-object v6, v10, v5

    const/4 v6, 0x5

    aput-object v7, v10, v6

    const/4 v7, 0x6

    aput-object v8, v10, v7

    const/4 v8, 0x7

    aput-object v9, v10, v8

    const-string v9, "STAT,%d,%.7f,%.7f,%.1f,%.1f,%.0f,%.1f,%s;"

    .line 5
    invoke-static {v1, v9, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 9
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v10, 0x0

    .line 10
    :goto_0
    invoke-static {v0}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssStatus;)I

    move-result v12

    if-ge v10, v12, :cond_0

    .line 11
    sget-object v12, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 12
    invoke-static {v0, v10}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssStatus;I)I

    move-result v13

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v0, v10}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)I

    move-result v14

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v0, v10}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/location/GnssStatus;I)F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    .line 13
    invoke-static {v0, v10}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssStatus;I)F

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    invoke-static {v0, v10}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/location/GnssStatus;I)F

    move-result v17

    const v18, 0x461c4000    # 10000.0f

    div-float v17, v17, v18

    invoke-static/range {v17 .. v17}, Ljava/lang/Math;->round(F)I

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    .line 14
    invoke-static {v0, v10}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)F

    move-result v18

    invoke-static/range {v18 .. v18}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v18

    invoke-static {v0, v10}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)Z

    move-result v19

    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    const/16 p0, 0x1

    new-array v2, v8, [Ljava/lang/Object;

    aput-object v13, v2, v11

    aput-object v14, v2, p0

    aput-object v15, v2, v3

    aput-object v16, v2, v4

    aput-object v17, v2, v5

    aput-object v18, v2, v6

    aput-object v19, v2, v7

    .line 15
    const-string v13, "%d,%d,%.1f,%.1f,%d,%.0f,%d#"

    invoke-static {v12, v13, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 19
    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v10, v10, 0x1

    const/4 v2, 0x1

    goto :goto_0

    .line 21
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static b(Landroid/location/GnssMeasurement;)Ljava/lang/String;
    .locals 5

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/location/GnssMeasurement;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2
    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$1(Landroid/location/GnssMeasurement;)D

    move-result-wide v2

    const/4 v4, 0x6

    invoke-static {v2, v3, v4}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurement;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurement;)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/location/GnssMeasurement;)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6
    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/location/GnssMeasurement;)D

    move-result-wide v2

    const/4 p0, 0x1

    invoke-static {v2, v3, p0}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static c(Landroid/location/GnssMeasurement;)Ljava/lang/String;
    .locals 8

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$2(Landroid/location/GnssMeasurement;)D

    move-result-wide v1

    const/4 v3, 0x6

    invoke-static {v1, v2, v3}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssMeasurement;)D

    move-result-wide v4

    invoke-static {v4, v5, v3}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/location/GnssMeasurement;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 4
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/location/GnssMeasurement;)D

    move-result-wide v4

    invoke-static {v4, v5, v3}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$3(Landroid/location/GnssMeasurement;)D

    move-result-wide v4

    invoke-static {v4, v5, v3}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 6
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurement;)Z

    move-result v2

    const/4 v4, 0x2

    const-string v5, ""

    if-eqz v2, :cond_0

    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurement;)F

    move-result v2

    float-to-double v6, v2

    invoke-static {v6, v7, v4}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v5

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssMeasurement;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssMeasurement;)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_1
    move-object v2, v5

    :goto_1
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 8
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/location/GnssMeasurement;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$3(Landroid/location/GnssMeasurement;)D

    move-result-wide v6

    invoke-static {v6, v7, v4}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_2
    move-object v2, v5

    :goto_2
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/location/GnssMeasurement;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$4(Landroid/location/GnssMeasurement;)D

    move-result-wide v6

    invoke-static {v6, v7, v3}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_3
    move-object v2, v5

    :goto_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 10
    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$1(Landroid/location/GnssMeasurement;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    invoke-static {p0}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$1(Landroid/location/GnssMeasurement;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurement;)D

    move-result-wide v2

    const/4 v4, 0x1

    invoke-static {v2, v3, v4}, Lc/t/m/g/z4;->a(DI)Ljava/lang/String;

    move-result-object v5

    :cond_4
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssMeasurement;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    if-lt v2, v3, :cond_5

    invoke-static {p0}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurement;)Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_5
    const-string p0, "-1"

    :goto_4
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

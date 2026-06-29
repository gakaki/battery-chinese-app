.class public Lc/t/m/g/c8;
.super Ljava/lang/Object;
.source "TML"


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(I)I
    .locals 1

    const/16 v0, 0x20

    if-gt p0, v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/16 v0, 0x40

    if-gt p0, v0, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    const/16 v0, 0x60

    if-gt p0, v0, :cond_2

    const/4 p0, 0x3

    return p0

    :cond_2
    const/16 v0, 0xc1

    if-lt p0, v0, :cond_3

    const/16 v0, 0xc3

    if-gt p0, v0, :cond_3

    const/4 p0, 0x4

    return p0

    :cond_3
    const/16 v0, 0xc9

    if-lt p0, v0, :cond_4

    const/16 v0, 0xeb

    if-gt p0, v0, :cond_4

    const/4 p0, 0x5

    return p0

    :cond_4
    const/4 p0, -0x1

    return p0
.end method

.method public static a(Ljava/lang/Object;)Lc/t/m/g/c7;
    .locals 22

    move-object/from16 v1, p0

    const-string v2, "GnssStatusAnalysis"

    .line 1
    new-instance v3, Lc/t/m/g/c7;

    invoke-direct {v3}, Lc/t/m/g/c7;-><init>()V

    .line 2
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 3
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 4
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 5
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    const/4 v7, 0x0

    .line 19
    :try_start_0
    move-object v8, v1

    check-cast v8, Landroid/location/GpsStatus;

    if-nez v8, :cond_0

    const/4 v8, 0x0

    goto :goto_0

    .line 20
    :cond_0
    invoke-virtual {v8}, Landroid/location/GpsStatus;->getSatellites()Ljava/lang/Iterable;

    move-result-object v8

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :goto_0
    if-eqz v8, :cond_8

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 22
    :goto_1
    :try_start_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_7

    .line 23
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    check-cast v18, Landroid/location/GpsSatellite;

    .line 24
    invoke-virtual/range {v18 .. v18}, Landroid/location/GpsSatellite;->getPrn()I

    move-result v19

    .line 25
    invoke-virtual/range {v18 .. v18}, Landroid/location/GpsSatellite;->usedInFix()Z

    move-result v18
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move/from16 v20, v7

    .line 26
    :try_start_2
    invoke-static/range {v19 .. v19}, Lc/t/m/g/c8;->a(I)I

    move-result v7

    move-object/from16 v21, v8

    const/4 v8, 0x1

    if-eq v7, v8, :cond_4

    const/4 v8, 0x3

    if-eq v7, v8, :cond_3

    const/4 v8, 0x5

    if-eq v7, v8, :cond_2

    const/4 v8, 0x6

    if-eq v7, v8, :cond_1

    add-int/lit8 v12, v12, 0x1

    if-eqz v18, :cond_5

    add-int/lit8 v17, v17, 0x1

    goto :goto_2

    .line 43
    :cond_1
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 44
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    if-eqz v18, :cond_5

    add-int/lit8 v15, v15, 0x1

    goto :goto_2

    .line 50
    :cond_2
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 51
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v11, v11, 0x1

    if-eqz v18, :cond_5

    add-int/lit8 v16, v16, 0x1

    goto :goto_2

    .line 52
    :cond_3
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 53
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    if-eqz v18, :cond_5

    add-int/lit8 v14, v14, 0x1

    goto :goto_2

    .line 54
    :cond_4
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    .line 55
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v7, v20, 0x1

    if-eqz v18, :cond_6

    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    :cond_5
    :goto_2
    move/from16 v7, v20

    :cond_6
    :goto_3
    move-object/from16 v8, v21

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    move/from16 v7, v20

    goto :goto_4

    :cond_7
    move/from16 v20, v7

    move v7, v13

    move/from16 v0, v16

    move/from16 v4, v20

    goto :goto_5

    :catchall_1
    move-exception v0

    move/from16 v20, v7

    goto :goto_4

    :cond_8
    const/4 v0, 0x0

    const/4 v4, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    goto :goto_5

    :catchall_2
    move-exception v0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    .line 89
    :goto_4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_9

    const-string v4, "processNmeaData exception: "

    invoke-static {v2, v4, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_9
    move v4, v7

    move v7, v13

    move/from16 v0, v16

    .line 91
    :goto_5
    invoke-virtual {v3, v1}, Lc/t/m/g/c7;->d(Ljava/lang/Object;)V

    .line 92
    invoke-virtual {v3, v4}, Lc/t/m/g/c7;->l(I)V

    .line 93
    invoke-virtual {v3, v9}, Lc/t/m/g/c7;->k(I)V

    .line 94
    invoke-virtual {v3, v10}, Lc/t/m/g/c7;->q(I)V

    .line 95
    invoke-virtual {v3, v11}, Lc/t/m/g/c7;->j(I)V

    add-int/2addr v4, v9

    add-int/2addr v4, v10

    add-int/2addr v4, v11

    add-int/2addr v4, v12

    .line 97
    invoke-virtual {v3, v4}, Lc/t/m/g/c7;->p(I)V

    .line 99
    invoke-virtual {v3, v7}, Lc/t/m/g/c7;->e(I)V

    .line 100
    invoke-virtual {v3, v14}, Lc/t/m/g/c7;->d(I)V

    .line 101
    invoke-virtual {v3, v15}, Lc/t/m/g/c7;->c(I)V

    .line 102
    invoke-virtual {v3, v0}, Lc/t/m/g/c7;->b(I)V

    add-int/2addr v7, v14

    add-int/2addr v7, v15

    add-int/2addr v7, v0

    add-int v7, v7, v17

    .line 104
    invoke-virtual {v3, v7}, Lc/t/m/g/c7;->i(I)V

    .line 106
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "processGnssStatus, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Lc/t/m/g/c7;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a
    return-object v3
.end method

.method public static b(Ljava/lang/Object;)Lc/t/m/g/c7;
    .locals 28

    const-string v1, "GnssStatusAnalysis"

    .line 1
    new-instance v2, Lc/t/m/g/c7;

    invoke-direct {v2}, Lc/t/m/g/c7;-><init>()V

    .line 2
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 3
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 4
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 5
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    .line 6
    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 7
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    .line 8
    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    const/4 v9, 0x0

    .line 26
    :try_start_0
    invoke-static/range {p0 .. p0}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/location/GnssStatus;

    move-result-object v10
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v10, :cond_3

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    .line 28
    :goto_0
    :try_start_1
    invoke-static {v10}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssStatus;)I

    move-result v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ge v9, v11, :cond_2

    .line 30
    :try_start_2
    invoke-static {v10, v9}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssStatus;I)I

    move-result v11

    .line 31
    invoke-static {v10, v9}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)I

    move-result v26

    .line 32
    invoke-static {v10, v9}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)Z

    move-result v27

    packed-switch v11, :pswitch_data_0

    goto/16 :goto_1

    .line 77
    :pswitch_0
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 78
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v17, v17, 0x1

    if-eqz v27, :cond_1

    add-int/lit8 v24, v24, 0x1

    goto/16 :goto_1

    .line 79
    :pswitch_1
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 80
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    if-eqz v27, :cond_1

    add-int/lit8 v20, v20, 0x1

    goto/16 :goto_1

    .line 86
    :pswitch_2
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 87
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v6, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    if-eqz v27, :cond_1

    add-int/lit8 v21, v21, 0x1

    goto :goto_1

    .line 93
    :pswitch_3
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 94
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v16, v16, 0x1

    if-eqz v27, :cond_1

    add-int/lit8 v23, v23, 0x1

    goto :goto_1

    .line 95
    :pswitch_4
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 96
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v4, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v12, v12, 0x1

    if-eqz v27, :cond_1

    add-int/lit8 v19, v19, 0x1

    goto :goto_1

    .line 123
    :pswitch_5
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 124
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v3, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    if-eqz v27, :cond_1

    add-int/lit8 v22, v22, 0x1

    goto :goto_1

    .line 125
    :pswitch_6
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_1

    .line 126
    invoke-static/range {v26 .. v26}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v0, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    add-int/lit8 v11, v25, 0x1

    if-eqz v27, :cond_0

    add-int/lit8 v18, v18, 0x1

    :cond_0
    move/from16 v25, v11

    :catchall_0
    :cond_1
    :goto_1
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    :cond_2
    move/from16 v11, v16

    move/from16 v10, v17

    move/from16 v9, v18

    move/from16 v0, v19

    move/from16 v7, v20

    move/from16 v6, v21

    move/from16 v4, v22

    move/from16 v5, v23

    move/from16 v3, v24

    move/from16 v8, v25

    goto :goto_4

    :catchall_1
    move-exception v0

    move/from16 v9, v25

    goto :goto_3

    :cond_3
    move-object/from16 v16, v1

    const/4 v0, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_2
    move-object/from16 v1, p0

    goto :goto_5

    :catchall_2
    move-exception v0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    .line 182
    :goto_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "processNmeaData exception: "

    invoke-static {v1, v3, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_4
    move v8, v9

    move/from16 v11, v16

    move/from16 v10, v17

    move/from16 v9, v18

    move/from16 v0, v19

    move/from16 v7, v20

    move/from16 v6, v21

    move/from16 v4, v22

    move/from16 v5, v23

    move/from16 v3, v24

    :goto_4
    move-object/from16 v16, v1

    goto :goto_2

    .line 184
    :goto_5
    invoke-virtual {v2, v1}, Lc/t/m/g/c7;->d(Ljava/lang/Object;)V

    .line 185
    invoke-virtual {v2, v8}, Lc/t/m/g/c7;->l(I)V

    .line 186
    invoke-virtual {v2, v12}, Lc/t/m/g/c7;->k(I)V

    .line 187
    invoke-virtual {v2, v13}, Lc/t/m/g/c7;->q(I)V

    .line 188
    invoke-virtual {v2, v14}, Lc/t/m/g/c7;->j(I)V

    .line 189
    invoke-virtual {v2, v11}, Lc/t/m/g/c7;->n(I)V

    .line 190
    invoke-virtual {v2, v15}, Lc/t/m/g/c7;->o(I)V

    .line 191
    invoke-virtual {v2, v10}, Lc/t/m/g/c7;->m(I)V

    add-int/2addr v8, v12

    add-int/2addr v8, v13

    add-int/2addr v8, v14

    add-int/2addr v8, v11

    add-int/2addr v8, v15

    add-int/2addr v8, v10

    .line 194
    invoke-virtual {v2, v8}, Lc/t/m/g/c7;->p(I)V

    .line 196
    invoke-virtual {v2, v9}, Lc/t/m/g/c7;->e(I)V

    .line 197
    invoke-virtual {v2, v0}, Lc/t/m/g/c7;->d(I)V

    .line 198
    invoke-virtual {v2, v7}, Lc/t/m/g/c7;->c(I)V

    .line 199
    invoke-virtual {v2, v6}, Lc/t/m/g/c7;->b(I)V

    .line 200
    invoke-virtual {v2, v5}, Lc/t/m/g/c7;->g(I)V

    .line 201
    invoke-virtual {v2, v4}, Lc/t/m/g/c7;->h(I)V

    .line 202
    invoke-virtual {v2, v3}, Lc/t/m/g/c7;->f(I)V

    add-int/2addr v9, v0

    add-int/2addr v9, v7

    add-int/2addr v9, v6

    add-int/2addr v9, v5

    add-int/2addr v9, v4

    add-int/2addr v9, v3

    .line 205
    invoke-virtual {v2, v9}, Lc/t/m/g/c7;->i(I)V

    .line 207
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "processGnssStatus, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lc/t/m/g/c7;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v16

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-object v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static c(Ljava/lang/Object;)Lc/t/m/g/c7;
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    .line 2
    invoke-static {p0}, Lc/t/m/g/c8;->b(Ljava/lang/Object;)Lc/t/m/g/c7;

    move-result-object p0

    return-object p0

    .line 4
    :cond_0
    invoke-static {p0}, Lc/t/m/g/c8;->a(Ljava/lang/Object;)Lc/t/m/g/c7;

    move-result-object p0

    return-object p0
.end method

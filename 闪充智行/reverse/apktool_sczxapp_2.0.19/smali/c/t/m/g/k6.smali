.class public Lc/t/m/g/k6;
.super Ljava/lang/Object;
.source "TML"


# instance fields
.field public a:F

.field public b:F

.field public c:J

.field public d:D

.field public e:D

.field public f:D

.field public g:D

.field public h:D

.field public i:D

.field public j:D


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 2
    iput-wide v0, p0, Lc/t/m/g/k6;->d:D

    .line 3
    iput-wide v0, p0, Lc/t/m/g/k6;->e:D

    .line 4
    iput-wide v0, p0, Lc/t/m/g/k6;->f:D

    const/high16 v0, -0x40800000    # -1.0f

    .line 5
    iput v0, p0, Lc/t/m/g/k6;->a:F

    const-wide/16 v0, -0x1

    .line 6
    iput-wide v0, p0, Lc/t/m/g/k6;->c:J

    const-wide/16 v0, 0x0

    .line 7
    iput-wide v0, p0, Lc/t/m/g/k6;->h:D

    .line 8
    iput-wide v0, p0, Lc/t/m/g/k6;->i:D

    return-void
.end method


# virtual methods
.method public a()D
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/k6;->d:D

    return-wide v0
.end method

.method public a(DDDJ)V
    .locals 30

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p7

    const-wide/high16 v7, 0x3ff0000000000000L    # 1.0

    cmpg-double v9, p5, v7

    if-gez v9, :cond_0

    move-wide v9, v7

    goto :goto_0

    :cond_0
    move-wide/from16 v9, p5

    .line 2
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v11

    const-string v12, "a"

    if-eqz v11, :cond_1

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "lat_me:"

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v13, ",lng_me:"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v13, ",accuracy:"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v13, ",time:"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, ",lat:"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v13, v0, Lc/t/m/g/k6;->d:D

    invoke-virtual {v11, v13, v14}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v13, ",lng:"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v13, v0, Lc/t/m/g/k6;->e:D

    invoke-virtual {v11, v13, v14}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_1
    iget-wide v13, v0, Lc/t/m/g/k6;->c:J

    sub-long v13, v5, v13

    const-wide/16 v15, 0x4e20

    cmp-long v11, v13, v15

    if-ltz v11, :cond_3

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v11

    if-eqz v11, :cond_2

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "Time:"

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v13, ",last_time:"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v13, v0, Lc/t/m/g/k6;->c:J

    invoke-virtual {v11, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_2
    invoke-virtual {v0}, Lc/t/m/g/k6;->c()V

    .line 8
    :cond_3
    iget-wide v13, v0, Lc/t/m/g/k6;->d:D

    sub-double v13, v1, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    const-wide v15, 0x412e848000000000L    # 1000000.0

    mul-double v13, v13, v15

    double-to-float v11, v13

    iput v11, v0, Lc/t/m/g/k6;->a:F

    .line 9
    iget-wide v13, v0, Lc/t/m/g/k6;->e:D

    sub-double v13, v3, v13

    invoke-static {v13, v14}, Ljava/lang/Math;->abs(D)D

    move-result-wide v13

    mul-double v13, v13, v15

    double-to-float v11, v13

    iput v11, v0, Lc/t/m/g/k6;->b:F

    .line 10
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v11

    if-eqz v11, :cond_4

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "Q:"

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v13, v0, Lc/t/m/g/k6;->a:F

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v13, ",QLng:"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v13, v0, Lc/t/m/g/k6;->b:F

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_4
    iget-wide v13, v0, Lc/t/m/g/k6;->f:D

    move-wide v15, v7

    const-wide/16 v7, 0x0

    cmpg-double v11, v13, v7

    if-gez v11, :cond_5

    .line 13
    iput-wide v5, v0, Lc/t/m/g/k6;->c:J

    .line 14
    iput-wide v1, v0, Lc/t/m/g/k6;->d:D

    iput-wide v3, v0, Lc/t/m/g/k6;->e:D

    mul-double v9, v9, v9

    iput-wide v9, v0, Lc/t/m/g/k6;->f:D

    return-void

    :cond_5
    move-wide/from16 p5, v7

    .line 17
    iget-wide v7, v0, Lc/t/m/g/k6;->c:J

    sub-long v7, v5, v7

    const-wide/16 v17, 0x3e8

    cmp-long v11, v7, v17

    if-gez v11, :cond_6

    move-wide/from16 v7, v17

    :cond_6
    const-wide/16 v19, 0x0

    cmp-long v11, v7, v19

    if-lez v11, :cond_7

    move-wide/from16 v19, v13

    long-to-double v13, v7

    move-wide/from16 v21, v13

    add-double v13, v19, v21

    .line 23
    iput-wide v13, v0, Lc/t/m/g/k6;->f:D

    .line 24
    iget-wide v13, v0, Lc/t/m/g/k6;->g:D

    add-double v13, v13, v21

    iput-wide v13, v0, Lc/t/m/g/k6;->g:D

    .line 29
    :cond_7
    iget-wide v13, v0, Lc/t/m/g/k6;->f:D

    move-wide/from16 v19, v13

    mul-double v13, v9, v9

    add-double v21, v19, v13

    iget v11, v0, Lc/t/m/g/k6;->a:F

    const/high16 v23, 0x40a00000    # 5.0f

    mul-float v11, v11, v23

    move-wide/from16 v24, v9

    float-to-double v9, v11

    add-double v21, v21, v9

    div-double v9, v19, v21

    move-wide/from16 v19, v13

    .line 30
    iget-wide v13, v0, Lc/t/m/g/k6;->g:D

    add-double v21, v13, v19

    iget v11, v0, Lc/t/m/g/k6;->b:F

    mul-float v11, v11, v23

    move-wide/from16 v26, v13

    float-to-double v13, v11

    add-double v21, v21, v13

    div-double v13, v26, v21

    .line 32
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v11

    if-eqz v11, :cond_8

    new-instance v11, Ljava/lang/StringBuilder;

    move-wide/from16 v21, v15

    const-string v15, "K:"

    invoke-direct {v11, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v15, ",KLng:"

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13, v14}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_8
    move-wide/from16 v21, v15

    :goto_1
    const-wide v15, 0x3fd999999999999aL    # 0.4

    cmpl-double v11, v9, v15

    if-ltz v11, :cond_11

    cmpl-double v11, v13, v15

    if-ltz v11, :cond_11

    move-wide v15, v9

    .line 36
    iget-wide v9, v0, Lc/t/m/g/k6;->d:D

    move-wide/from16 v26, v13

    .line 37
    iget-wide v13, v0, Lc/t/m/g/k6;->h:D

    cmpl-double v11, v13, p5

    if-lez v11, :cond_a

    sub-double v28, v1, v9

    cmpl-double v11, v28, p5

    if-gtz v11, :cond_9

    goto :goto_3

    :cond_9
    :goto_2
    move-wide/from16 v28, v13

    goto :goto_4

    :cond_a
    :goto_3
    cmpg-double v11, v13, p5

    if-gez v11, :cond_b

    sub-double v28, v1, v9

    cmpg-double v11, v28, p5

    if-gez v11, :cond_b

    goto :goto_2

    .line 38
    :goto_4
    div-long v13, v7, v17

    long-to-double v13, v13

    mul-double v13, v13, v28

    add-double/2addr v13, v9

    iput-wide v13, v0, Lc/t/m/g/k6;->d:D

    .line 39
    :cond_b
    iget-wide v13, v0, Lc/t/m/g/k6;->d:D

    sub-double v28, v1, v13

    mul-double v28, v28, v15

    add-double v13, v13, v28

    iput-wide v13, v0, Lc/t/m/g/k6;->d:D

    .line 40
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v11

    const-string v13, ",timeInc:"

    const-string v14, ",tmp:"

    if-eqz v11, :cond_c

    new-instance v11, Ljava/lang/StringBuilder;

    move-wide/from16 v28, v15

    const-string v15, "lat:"

    invoke-direct {v11, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v3, v0, Lc/t/m/g/k6;->d:D

    invoke-virtual {v11, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_5

    :cond_c
    move-wide/from16 v28, v15

    .line 41
    :goto_5
    iget-wide v3, v0, Lc/t/m/g/k6;->d:D

    sub-double/2addr v3, v9

    div-long v9, v7, v17

    long-to-double v9, v9

    div-double/2addr v3, v9

    iput-wide v3, v0, Lc/t/m/g/k6;->h:D

    .line 42
    iget-wide v3, v0, Lc/t/m/g/k6;->e:D

    move-wide v15, v9

    .line 43
    iget-wide v9, v0, Lc/t/m/g/k6;->i:D

    cmpl-double v11, v9, p5

    if-lez v11, :cond_d

    sub-double v17, p3, v3

    cmpl-double v11, v17, p5

    if-gtz v11, :cond_e

    :cond_d
    cmpg-double v11, v9, p5

    if-gez v11, :cond_f

    sub-double v17, p3, v3

    cmpg-double v11, v17, p5

    if-gez v11, :cond_f

    :cond_e
    mul-double v9, v9, v15

    add-double/2addr v9, v3

    .line 44
    iput-wide v9, v0, Lc/t/m/g/k6;->e:D

    .line 45
    :cond_f
    iget-wide v9, v0, Lc/t/m/g/k6;->e:D

    sub-double v17, p3, v9

    mul-double v17, v17, v26

    add-double v9, v9, v17

    iput-wide v9, v0, Lc/t/m/g/k6;->e:D

    .line 46
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v9

    if-eqz v9, :cond_10

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "lng:"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v10, v0, Lc/t/m/g/k6;->e:D

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v12, v7}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 47
    :cond_10
    iget-wide v7, v0, Lc/t/m/g/k6;->e:D

    sub-double/2addr v7, v3

    div-double/2addr v7, v15

    iput-wide v7, v0, Lc/t/m/g/k6;->i:D

    sub-double v7, v21, v28

    .line 50
    iget-wide v3, v0, Lc/t/m/g/k6;->f:D

    mul-double v7, v7, v3

    iput-wide v7, v0, Lc/t/m/g/k6;->f:D

    sub-double v7, v21, v26

    .line 51
    iget-wide v3, v0, Lc/t/m/g/k6;->g:D

    mul-double v7, v7, v3

    iput-wide v7, v0, Lc/t/m/g/k6;->g:D

    .line 52
    iput-wide v5, v0, Lc/t/m/g/k6;->c:J

    .line 53
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_18

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "last_metres_per_second:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v7, v0, Lc/t/m/g/k6;->h:D

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, ",last_metres_per_second_lng:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v0, Lc/t/m/g/k6;->i:D

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_6

    :cond_11
    move-wide/from16 v28, v9

    move-wide/from16 v26, v13

    .line 56
    iget-wide v3, v0, Lc/t/m/g/k6;->h:D

    cmpl-double v9, v3, p5

    if-lez v9, :cond_12

    iget-wide v9, v0, Lc/t/m/g/k6;->d:D

    sub-double v9, v1, v9

    cmpl-double v11, v9, p5

    if-gtz v11, :cond_13

    :cond_12
    cmpg-double v9, v3, p5

    if-gez v9, :cond_14

    iget-wide v9, v0, Lc/t/m/g/k6;->d:D

    sub-double v9, v1, v9

    cmpg-double v11, v9, p5

    if-gez v11, :cond_14

    .line 57
    :cond_13
    iget-wide v9, v0, Lc/t/m/g/k6;->d:D

    div-long v13, v7, v17

    long-to-double v13, v13

    mul-double v3, v3, v13

    add-double/2addr v9, v3

    iput-wide v9, v0, Lc/t/m/g/k6;->d:D

    .line 58
    :cond_14
    iget-wide v3, v0, Lc/t/m/g/k6;->i:D

    cmpl-double v9, v3, p5

    if-lez v9, :cond_15

    iget-wide v9, v0, Lc/t/m/g/k6;->e:D

    sub-double v9, p3, v9

    cmpl-double v11, v9, p5

    if-gtz v11, :cond_16

    :cond_15
    cmpg-double v9, v3, p5

    if-gez v9, :cond_17

    iget-wide v9, v0, Lc/t/m/g/k6;->e:D

    sub-double v9, p3, v9

    cmpg-double v11, v9, p5

    if-gez v11, :cond_17

    .line 59
    :cond_16
    iget-wide v9, v0, Lc/t/m/g/k6;->e:D

    div-long v13, v7, v17

    long-to-double v13, v13

    mul-double v3, v3, v13

    add-double/2addr v9, v3

    iput-wide v9, v0, Lc/t/m/g/k6;->e:D

    .line 60
    :cond_17
    iget-wide v3, v0, Lc/t/m/g/k6;->f:D

    long-to-double v7, v7

    sub-double/2addr v3, v7

    iput-wide v3, v0, Lc/t/m/g/k6;->f:D

    .line 61
    iget-wide v3, v0, Lc/t/m/g/k6;->g:D

    sub-double/2addr v3, v7

    iput-wide v3, v0, Lc/t/m/g/k6;->g:D

    .line 63
    :cond_18
    :goto_6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_19

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "variance:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v7, v0, Lc/t/m/g/k6;->f:D

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v4, ",vaLng:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v0, Lc/t/m/g/k6;->g:D

    invoke-virtual {v3, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v12, v3}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_19
    const-wide/high16 v3, 0x403e000000000000L    # 30.0

    cmpl-double v7, v24, v3

    if-nez v7, :cond_1a

    const-wide/high16 v7, 0x3fe0000000000000L    # 0.5

    cmpl-double v9, v28, v7

    if-ltz v9, :cond_1a

    cmpl-double v9, v26, v7

    if-ltz v9, :cond_1a

    .line 67
    iput-wide v1, v0, Lc/t/m/g/k6;->d:D

    move-wide/from16 v7, p3

    .line 68
    iput-wide v7, v0, Lc/t/m/g/k6;->e:D

    move-wide/from16 v9, p5

    .line 69
    iput-wide v9, v0, Lc/t/m/g/k6;->h:D

    .line 70
    iput-wide v9, v0, Lc/t/m/g/k6;->i:D

    .line 71
    iput-wide v5, v0, Lc/t/m/g/k6;->c:J

    move-wide/from16 v9, v19

    .line 72
    iput-wide v9, v0, Lc/t/m/g/k6;->f:D

    goto :goto_7

    :cond_1a
    move-wide/from16 v7, p3

    move-wide/from16 v9, v19

    .line 74
    :goto_7
    iget-wide v11, v0, Lc/t/m/g/k6;->j:D

    const-wide/high16 v13, 0x4059000000000000L    # 100.0

    cmpl-double v15, v11, v13

    if-lez v15, :cond_1b

    cmpg-double v11, v24, v3

    if-gtz v11, :cond_1b

    .line 75
    iput-wide v1, v0, Lc/t/m/g/k6;->d:D

    .line 76
    iput-wide v7, v0, Lc/t/m/g/k6;->e:D

    const-wide/16 v1, 0x0

    .line 77
    iput-wide v1, v0, Lc/t/m/g/k6;->h:D

    .line 78
    iput-wide v1, v0, Lc/t/m/g/k6;->i:D

    .line 79
    iput-wide v5, v0, Lc/t/m/g/k6;->c:J

    .line 80
    iput-wide v9, v0, Lc/t/m/g/k6;->f:D

    :cond_1b
    move-wide/from16 v7, v24

    .line 82
    iput-wide v7, v0, Lc/t/m/g/k6;->j:D

    return-void
.end method

.method public b()D
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/k6;->e:D

    return-wide v0
.end method

.method public c()V
    .locals 2

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 1
    iput-wide v0, p0, Lc/t/m/g/k6;->f:D

    const/high16 v0, -0x40800000    # -1.0f

    .line 2
    iput v0, p0, Lc/t/m/g/k6;->a:F

    const-wide/16 v0, -0x1

    .line 3
    iput-wide v0, p0, Lc/t/m/g/k6;->c:J

    const-wide/16 v0, 0x0

    .line 4
    iput-wide v0, p0, Lc/t/m/g/k6;->h:D

    .line 5
    iput-wide v0, p0, Lc/t/m/g/k6;->i:D

    return-void
.end method

.class public final Lcom/autonavi/aps/amapapi/filters/a;
.super Ljava/lang/Object;
.source "LocFilter.java"


# instance fields
.field a:Lcom/autonavi/aps/amapapi/model/a;

.field b:J

.field c:J

.field d:I

.field e:J

.field f:Lcom/amap/api/location/AMapLocation;

.field g:J

.field private h:Z


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 23
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    const-wide/16 v1, 0x0

    .line 24
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/filters/a;->b:J

    .line 25
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/filters/a;->c:J

    const/4 v3, 0x1

    .line 27
    iput-boolean v3, p0, Lcom/autonavi/aps/amapapi/filters/a;->h:Z

    const/4 v3, 0x0

    .line 56
    iput v3, p0, Lcom/autonavi/aps/amapapi/filters/a;->d:I

    .line 57
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/filters/a;->e:J

    .line 306
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    .line 325
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/filters/a;->g:J

    return-void
.end method

.method private b(Lcom/autonavi/aps/amapapi/model/a;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 2

    .line 261
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 263
    iget-boolean v0, p0, Lcom/autonavi/aps/amapapi/filters/a;->h:Z

    if-eqz v0, :cond_1

    .line 264
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/autonavi/aps/amapapi/utils/a;->a(J)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 265
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v0

    const/4 v1, 0x5

    if-eq v0, v1, :cond_0

    .line 267
    invoke-virtual {p1}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_2

    :cond_0
    const/4 v0, 0x4

    .line 268
    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V

    goto :goto_0

    .line 272
    :cond_1
    iget v0, p0, Lcom/autonavi/aps/amapapi/filters/a;->d:I

    invoke-virtual {p1, v0}, Lcom/autonavi/aps/amapapi/model/a;->setLocationType(I)V

    :cond_2
    :goto_0
    return-object p1
.end method


# virtual methods
.method public final a(Lcom/amap/api/location/AMapLocation;)Lcom/amap/api/location/AMapLocation;
    .locals 5

    .line 343
    invoke-static {p1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 346
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/autonavi/aps/amapapi/filters/a;->g:J

    sub-long/2addr v0, v2

    .line 347
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/autonavi/aps/amapapi/filters/a;->g:J

    const-wide/16 v2, 0x1388

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    return-object p1

    .line 354
    :cond_1
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    if-nez v0, :cond_2

    .line 355
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    return-object p1

    :cond_2
    const/4 v1, 0x1

    .line 360
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getLocationType()I

    move-result v0

    if-eq v1, v0, :cond_3

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    .line 361
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getProvider()Ljava/lang/String;

    move-result-object v0

    const-string v1, "gps"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 362
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    return-object p1

    .line 367
    :cond_3
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getAltitude()D

    move-result-wide v0

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAltitude()D

    move-result-wide v2

    cmpl-double v4, v0, v2

    if-nez v4, :cond_4

    iget-object v0, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    .line 368
    invoke-virtual {v0}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v0

    .line 369
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getLongitude()D

    move-result-wide v2

    cmpl-double v4, v0, v2

    if-nez v4, :cond_4

    .line 370
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    return-object p1

    .line 376
    :cond_4
    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v0

    iget-object v2, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocation;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v2, 0x7530

    cmp-long v4, v2, v0

    if-gez v4, :cond_5

    .line 380
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    return-object p1

    .line 385
    :cond_5
    iget-object v2, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    invoke-virtual {v2}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v2

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getSpeed()F

    move-result v3

    add-float/2addr v2, v3

    long-to-float v0, v0

    mul-float v2, v2, v0

    const/high16 v0, 0x44fa0000    # 2000.0f

    div-float/2addr v2, v0

    .line 389
    iget-object v0, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    invoke-static {p1, v0}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)F

    move-result v0

    const/high16 v1, 0x40000000    # 2.0f

    .line 392
    iget-object v3, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    .line 393
    invoke-virtual {v3}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v3

    invoke-virtual {p1}, Lcom/amap/api/location/AMapLocation;->getAccuracy()F

    move-result v4

    add-float/2addr v3, v4

    mul-float v3, v3, v1

    add-float/2addr v2, v3

    const v1, 0x453b8000    # 3000.0f

    add-float/2addr v2, v1

    cmpl-float v0, v0, v2

    if-lez v0, :cond_6

    .line 398
    iget-object p1, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    return-object p1

    .line 401
    :cond_6
    iput-object p1, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    return-object p1
.end method

.method public final a(Lcom/autonavi/aps/amapapi/model/a;)Lcom/autonavi/aps/amapapi/model/a;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 82
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v2

    iget-wide v4, v0, Lcom/autonavi/aps/amapapi/filters/a;->e:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x7530

    cmp-long v6, v2, v4

    if-lez v6, :cond_0

    .line 83
    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    .line 84
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->e:J

    .line 85
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    return-object v1

    .line 87
    :cond_0
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/autonavi/aps/amapapi/filters/a;->e:J

    .line 88
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    invoke-static {v2}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v2

    if-eqz v2, :cond_13

    invoke-static/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/autonavi/aps/amapapi/model/a;)Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_4

    .line 96
    :cond_1
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v2

    iget-object v6, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v6}, Lcom/autonavi/aps/amapapi/model/a;->getTime()J

    move-result-wide v6

    const/high16 v8, 0x43960000    # 300.0f

    cmp-long v9, v2, v6

    if-nez v9, :cond_2

    .line 97
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/a;->getAccuracy()F

    move-result v2

    cmpg-float v2, v2, v8

    if-gez v2, :cond_2

    return-object v1

    .line 99
    :cond_2
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/a;->getProvider()Ljava/lang/String;

    move-result-object v2

    const-string v3, "gps"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 103
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/autonavi/aps/amapapi/filters/a;->b:J

    .line 104
    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    return-object v1

    .line 106
    :cond_3
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/a;->c()I

    move-result v2

    iget-object v3, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/model/a;->c()I

    move-result v3

    if-eq v2, v3, :cond_4

    .line 114
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/autonavi/aps/amapapi/filters/a;->b:J

    .line 115
    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    return-object v1

    .line 118
    :cond_4
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/a;->getBuildingId()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/a;->getBuildingId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/model/a;->getBuildingId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 125
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/a;->getBuildingId()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 126
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/autonavi/aps/amapapi/filters/a;->b:J

    .line 127
    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    return-object v1

    .line 132
    :cond_5
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/a;->getLocationType()I

    move-result v2

    iput v2, v0, Lcom/autonavi/aps/amapapi/filters/a;->d:I

    .line 134
    iget-object v2, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    invoke-static {v1, v2}, Lcom/autonavi/aps/amapapi/utils/i;->a(Lcom/amap/api/location/AMapLocation;Lcom/amap/api/location/AMapLocation;)F

    move-result v2

    .line 135
    iget-object v3, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    invoke-virtual {v3}, Lcom/autonavi/aps/amapapi/model/a;->getAccuracy()F

    move-result v3

    .line 136
    invoke-virtual/range {p1 .. p1}, Lcom/autonavi/aps/amapapi/model/a;->getAccuracy()F

    move-result v6

    sub-float v7, v6, v3

    .line 138
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v9

    .line 139
    iget-wide v11, v0, Lcom/autonavi/aps/amapapi/filters/a;->b:J

    sub-long v11, v9, v11

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/high16 v15, 0x42c80000    # 100.0f

    const v16, 0x43958000    # 299.0f

    cmpg-float v17, v3, v15

    if-gtz v17, :cond_6

    cmpl-float v17, v6, v16

    if-lez v17, :cond_6

    const/16 v17, 0x1

    goto :goto_0

    :cond_6
    const/16 v17, 0x0

    :goto_0
    cmpl-float v18, v3, v16

    if-lez v18, :cond_7

    cmpl-float v19, v6, v16

    if-lez v19, :cond_7

    goto :goto_1

    :cond_7
    const/4 v13, 0x0

    :goto_1
    const-wide/16 v4, 0x0

    if-nez v17, :cond_10

    if-eqz v13, :cond_8

    goto :goto_2

    :cond_8
    cmpg-float v13, v6, v15

    if-gez v13, :cond_9

    if-lez v18, :cond_9

    .line 170
    iput-wide v9, v0, Lcom/autonavi/aps/amapapi/filters/a;->b:J

    .line 171
    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    .line 172
    iput-wide v4, v0, Lcom/autonavi/aps/amapapi/filters/a;->c:J

    return-object v1

    :cond_9
    cmpg-float v13, v6, v16

    if-gtz v13, :cond_a

    .line 175
    iput-wide v4, v0, Lcom/autonavi/aps/amapapi/filters/a;->c:J

    :cond_a
    const/high16 v4, 0x41200000    # 10.0f

    cmpg-float v4, v2, v4

    if-gez v4, :cond_d

    float-to-double v4, v2

    const-wide v13, 0x3fb999999999999aL    # 0.1

    cmpl-double v2, v4, v13

    if-lez v2, :cond_d

    const/high16 v2, 0x40a00000    # 5.0f

    cmpl-float v2, v6, v2

    if-lez v2, :cond_d

    const/high16 v2, -0x3c6a0000    # -300.0f

    cmpl-float v2, v7, v2

    if-ltz v2, :cond_b

    .line 194
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/filters/a;->b(Lcom/autonavi/aps/amapapi/model/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v1

    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    return-object v1

    :cond_b
    div-float/2addr v3, v6

    const/high16 v2, 0x40000000    # 2.0f

    cmpl-float v2, v3, v2

    if-ltz v2, :cond_c

    .line 204
    iput-wide v9, v0, Lcom/autonavi/aps/amapapi/filters/a;->b:J

    .line 205
    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    return-object v1

    .line 216
    :cond_c
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/filters/a;->b(Lcom/autonavi/aps/amapapi/model/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v1

    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    return-object v1

    :cond_d
    cmpl-float v2, v7, v8

    if-ltz v2, :cond_f

    const-wide/16 v2, 0x7530

    cmp-long v4, v11, v2

    if-ltz v4, :cond_e

    .line 236
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/autonavi/aps/amapapi/filters/a;->b:J

    .line 237
    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    return-object v1

    .line 248
    :cond_e
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/filters/a;->b(Lcom/autonavi/aps/amapapi/model/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v1

    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    return-object v1

    .line 255
    :cond_f
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/autonavi/aps/amapapi/filters/a;->b:J

    .line 256
    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    return-object v1

    .line 145
    :cond_10
    :goto_2
    iget-wide v2, v0, Lcom/autonavi/aps/amapapi/filters/a;->c:J

    cmp-long v6, v2, v4

    if-nez v6, :cond_11

    .line 146
    iput-wide v9, v0, Lcom/autonavi/aps/amapapi/filters/a;->c:J

    goto :goto_3

    :cond_11
    sub-long v2, v9, v2

    const-wide/16 v6, 0x7530

    cmp-long v8, v2, v6

    if-lez v8, :cond_12

    .line 149
    iput-wide v9, v0, Lcom/autonavi/aps/amapapi/filters/a;->b:J

    .line 150
    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    .line 151
    iput-wide v4, v0, Lcom/autonavi/aps/amapapi/filters/a;->c:J

    return-object v1

    .line 162
    :cond_12
    :goto_3
    iget-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    invoke-direct {v0, v1}, Lcom/autonavi/aps/amapapi/filters/a;->b(Lcom/autonavi/aps/amapapi/model/a;)Lcom/autonavi/aps/amapapi/model/a;

    move-result-object v1

    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    return-object v1

    .line 92
    :cond_13
    :goto_4
    invoke-static {}, Lcom/autonavi/aps/amapapi/utils/i;->b()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/autonavi/aps/amapapi/filters/a;->b:J

    .line 93
    iput-object v1, v0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    return-object v1
.end method

.method public final a()V
    .locals 3

    const/4 v0, 0x0

    .line 49
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/filters/a;->a:Lcom/autonavi/aps/amapapi/model/a;

    const-wide/16 v1, 0x0

    .line 50
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/filters/a;->b:J

    .line 51
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/filters/a;->c:J

    .line 52
    iput-object v0, p0, Lcom/autonavi/aps/amapapi/filters/a;->f:Lcom/amap/api/location/AMapLocation;

    .line 53
    iput-wide v1, p0, Lcom/autonavi/aps/amapapi/filters/a;->g:J

    return-void
.end method

.method public final a(Z)V
    .locals 0

    .line 298
    iput-boolean p1, p0, Lcom/autonavi/aps/amapapi/filters/a;->h:Z

    return-void
.end method

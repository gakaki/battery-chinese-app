.class public Lcom/mtxny/ibms/util/GPSTransformer;
.super Ljava/lang/Object;
.source "GPSTransformer.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;
    }
.end annotation


# static fields
.field public static a:D = 6378245.0

.field public static ee:D = 0.006693421622965943

.field public static pi:D = 3.141592653589793

.field public static x_pi:D = 52.35987755982988


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static OutOfChina(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Ljava/lang/Boolean;
    .locals 6

    .line 103
    iget-wide v0, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    const/4 v2, 0x1

    .line 105
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    const-wide v3, 0x4052004189374bc7L    # 72.004

    cmpg-double v5, v0, v3

    if-ltz v5, :cond_2

    .line 103
    iget-wide v0, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    const-wide v3, 0x40613ab5dcc63f14L    # 137.8347

    cmpl-double v5, v0, v3

    if-lez v5, :cond_0

    goto :goto_0

    .line 107
    :cond_0
    iget-wide v0, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    const-wide v3, 0x3fea89a027525461L    # 0.8293

    cmpg-double v5, v0, v3

    if-ltz v5, :cond_2

    iget-wide v0, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    const-wide v3, 0x404be9de69ad42c4L    # 55.8271

    cmpl-double p0, v0, v3

    if-lez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 111
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_0
    return-object v2
.end method

.method public static bd09togcj02(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;
    .locals 10

    .line 29
    iget-wide v0, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    const-wide v2, 0x3f7a9fbe76c8b439L    # 0.0065

    sub-double/2addr v0, v2

    .line 30
    iget-wide v2, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    const-wide v4, 0x3f789374bc6a7efaL    # 0.006

    sub-double/2addr v2, v4

    mul-double v4, v0, v0

    mul-double v6, v2, v2

    add-double/2addr v4, v6

    .line 31
    invoke-static {v4, v5}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v4

    sget-wide v6, Lcom/mtxny/ibms/util/GPSTransformer;->x_pi:D

    mul-double v6, v6, v2

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    const-wide v8, 0x3ef4f8b588e368f1L    # 2.0E-5

    mul-double v6, v6, v8

    sub-double/2addr v4, v6

    .line 32
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    sget-wide v6, Lcom/mtxny/ibms/util/GPSTransformer;->x_pi:D

    mul-double v0, v0, v6

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    const-wide v6, 0x3ec92a737110e454L    # 3.0E-6

    mul-double v0, v0, v6

    sub-double/2addr v2, v0

    .line 33
    new-instance p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    invoke-direct {p0}, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;-><init>()V

    .line 34
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    mul-double v0, v0, v4

    iput-wide v0, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    .line 35
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double v4, v4, v0

    iput-wide v4, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    return-object p0
.end method

.method public static bd09towgs84(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;
    .locals 0

    .line 87
    invoke-static {p0}, Lcom/mtxny/ibms/util/GPSTransformer;->bd09togcj02(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    move-result-object p0

    .line 88
    invoke-static {p0}, Lcom/mtxny/ibms/util/GPSTransformer;->gcj02towgs84(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    move-result-object p0

    return-object p0
.end method

.method public static gcj02tobd09(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;
    .locals 8

    .line 18
    iget-wide v0, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    iget-wide v2, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    mul-double v0, v0, v2

    iget-wide v2, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    iget-wide v4, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    mul-double v2, v2, v4

    add-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    iget-wide v2, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    sget-wide v4, Lcom/mtxny/ibms/util/GPSTransformer;->x_pi:D

    mul-double v2, v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide v4, 0x3ef4f8b588e368f1L    # 2.0E-5

    mul-double v2, v2, v4

    add-double/2addr v0, v2

    .line 19
    iget-wide v2, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    iget-wide v4, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v2

    iget-wide v4, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    sget-wide v6, Lcom/mtxny/ibms/util/GPSTransformer;->x_pi:D

    mul-double v4, v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    const-wide v6, 0x3ec92a737110e454L    # 3.0E-6

    mul-double v4, v4, v6

    add-double/2addr v2, v4

    .line 20
    new-instance p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    invoke-direct {p0}, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;-><init>()V

    .line 21
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    mul-double v4, v4, v0

    const-wide v6, 0x3f7a9fbe76c8b439L    # 0.0065

    add-double/2addr v4, v6

    iput-wide v4, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    .line 22
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double v0, v0, v2

    const-wide v2, 0x3f789374bc6a7efaL    # 0.006

    add-double/2addr v0, v2

    iput-wide v0, p0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    return-object p0
.end method

.method public static gcj02towgs84(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;
    .locals 19

    move-object/from16 v0, p0

    .line 64
    invoke-static/range {p0 .. p0}, Lcom/mtxny/ibms/util/GPSTransformer;->OutOfChina(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 68
    :cond_0
    iget-wide v1, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    const-wide v3, 0x405a400000000000L    # 105.0

    sub-double/2addr v1, v3

    iget-wide v5, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    const-wide v7, 0x4041800000000000L    # 35.0

    sub-double/2addr v5, v7

    invoke-static {v1, v2, v5, v6}, Lcom/mtxny/ibms/util/GPSTransformer;->transformlat(DD)D

    move-result-wide v1

    .line 69
    iget-wide v5, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    sub-double/2addr v5, v3

    iget-wide v3, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    sub-double/2addr v3, v7

    invoke-static {v5, v6, v3, v4}, Lcom/mtxny/ibms/util/GPSTransformer;->transformlng(DD)D

    move-result-wide v3

    .line 70
    iget-wide v5, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    const-wide v7, 0x4066800000000000L    # 180.0

    div-double/2addr v5, v7

    sget-wide v9, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double v5, v5, v9

    .line 71
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    .line 72
    sget-wide v11, Lcom/mtxny/ibms/util/GPSTransformer;->ee:D

    mul-double v11, v11, v9

    mul-double v11, v11, v9

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    sub-double v11, v9, v11

    .line 73
    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v13

    mul-double v1, v1, v7

    .line 74
    sget-wide v15, Lcom/mtxny/ibms/util/GPSTransformer;->a:D

    sget-wide v17, Lcom/mtxny/ibms/util/GPSTransformer;->ee:D

    sub-double v9, v9, v17

    mul-double v9, v9, v15

    mul-double v11, v11, v13

    div-double/2addr v9, v11

    sget-wide v11, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double v9, v9, v11

    div-double/2addr v1, v9

    mul-double v3, v3, v7

    div-double/2addr v15, v13

    .line 75
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double v15, v15, v5

    sget-wide v5, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double v15, v15, v5

    div-double/2addr v3, v15

    .line 76
    new-instance v5, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    invoke-direct {v5}, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;-><init>()V

    .line 77
    iget-wide v6, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    add-double/2addr v6, v1

    .line 78
    iget-wide v1, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    add-double/2addr v1, v3

    .line 79
    iget-wide v3, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    const-wide/high16 v8, 0x4000000000000000L    # 2.0

    mul-double v3, v3, v8

    sub-double/2addr v3, v6

    iput-wide v3, v5, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    .line 80
    iget-wide v3, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    mul-double v3, v3, v8

    sub-double/2addr v3, v1

    iput-wide v3, v5, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    return-object v5
.end method

.method public static transform(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;Ljava/lang/String;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;
    .locals 6

    .line 147
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x5

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "\u706b\u661f\u8f6c\u767e\u5ea6"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x4

    goto :goto_1

    :sswitch_1
    const-string v0, "\u706b\u661f\u8f6c84"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "84\u8f6c\u767e\u5ea6"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x5

    goto :goto_1

    :sswitch_3
    const-string v0, "84\u8f6c\u706b\u661f"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x3

    goto :goto_1

    :sswitch_4
    const-string v0, "\u767e\u5ea6\u8f6c\u706b\u661f"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_1

    :sswitch_5
    const-string v0, "\u767e\u5ea6\u8f6c84"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_1

    :cond_0
    :goto_0
    const/4 p1, -0x1

    :goto_1
    if-eqz p1, :cond_6

    if-eq p1, v5, :cond_5

    if-eq p1, v4, :cond_4

    if-eq p1, v3, :cond_3

    if-eq p1, v2, :cond_2

    if-eq p1, v1, :cond_1

    return-object p0

    .line 160
    :cond_1
    invoke-static {p0}, Lcom/mtxny/ibms/util/GPSTransformer;->wgs84tobd09(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    move-result-object p0

    return-object p0

    .line 158
    :cond_2
    invoke-static {p0}, Lcom/mtxny/ibms/util/GPSTransformer;->gcj02tobd09(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    move-result-object p0

    return-object p0

    .line 156
    :cond_3
    invoke-static {p0}, Lcom/mtxny/ibms/util/GPSTransformer;->wgs84togcj02(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    move-result-object p0

    return-object p0

    .line 154
    :cond_4
    invoke-static {p0}, Lcom/mtxny/ibms/util/GPSTransformer;->gcj02towgs84(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    move-result-object p0

    return-object p0

    .line 152
    :cond_5
    invoke-static {p0}, Lcom/mtxny/ibms/util/GPSTransformer;->bd09towgs84(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    move-result-object p0

    return-object p0

    .line 150
    :cond_6
    invoke-static {p0}, Lcom/mtxny/ibms/util/GPSTransformer;->bd09togcj02(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4d1a3580 -> :sswitch_5
        -0x4d0c3968 -> :sswitch_4
        0x5552f04 -> :sswitch_3
        0x555e3d8 -> :sswitch_2
        0x60b29fd4 -> :sswitch_1
        0x60c150c0 -> :sswitch_0
    .end sparse-switch
.end method

.method private static transformlat(DD)D
    .locals 12

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    mul-double v2, p0, v0

    const-wide/high16 v4, -0x3fa7000000000000L    # -100.0

    add-double/2addr v4, v2

    const-wide/high16 v6, 0x4008000000000000L    # 3.0

    mul-double v8, p2, v6

    add-double/2addr v4, v8

    const-wide v8, 0x3fc999999999999aL    # 0.2

    mul-double v10, p2, v8

    mul-double v10, v10, p2

    add-double/2addr v4, v10

    const-wide v10, 0x3fb999999999999aL    # 0.1

    mul-double v10, v10, p0

    mul-double v10, v10, p2

    add-double/2addr v4, v10

    .line 119
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v10

    mul-double v10, v10, v8

    add-double/2addr v4, v10

    const-wide/high16 v8, 0x4018000000000000L    # 6.0

    mul-double p0, p0, v8

    .line 120
    sget-wide v8, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double p0, p0, v8

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    const-wide/high16 v8, 0x4034000000000000L    # 20.0

    mul-double p0, p0, v8

    sget-wide v10, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double v2, v2, v10

    .line 121
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    mul-double v2, v2, v8

    add-double/2addr p0, v2

    mul-double p0, p0, v0

    div-double/2addr p0, v6

    add-double/2addr v4, p0

    .line 122
    sget-wide p0, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double p0, p0, p2

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    mul-double p0, p0, v8

    div-double v2, p2, v6

    sget-wide v8, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double v2, v2, v8

    .line 123
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide/high16 v8, 0x4044000000000000L    # 40.0

    mul-double v2, v2, v8

    add-double/2addr p0, v2

    mul-double p0, p0, v0

    div-double/2addr p0, v6

    add-double/2addr v4, p0

    const-wide/high16 p0, 0x4028000000000000L    # 12.0

    div-double p0, p2, p0

    .line 124
    sget-wide v2, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double p0, p0, v2

    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    const-wide/high16 v2, 0x4064000000000000L    # 160.0

    mul-double p0, p0, v2

    sget-wide v2, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double p2, p2, v2

    const-wide/high16 v2, 0x403e000000000000L    # 30.0

    div-double/2addr p2, v2

    .line 125
    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    const-wide/high16 v2, 0x4074000000000000L    # 320.0

    mul-double p2, p2, v2

    add-double/2addr p0, p2

    mul-double p0, p0, v0

    div-double/2addr p0, v6

    add-double/2addr v4, p0

    return-wide v4
.end method

.method private static transformlng(DD)D
    .locals 12

    const-wide v0, 0x4072c00000000000L    # 300.0

    add-double v2, p0, v0

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    mul-double v6, p2, v4

    add-double/2addr v2, v6

    const-wide v6, 0x3fb999999999999aL    # 0.1

    mul-double v8, p0, v6

    mul-double v10, v8, p0

    add-double/2addr v2, v10

    mul-double v8, v8, p2

    add-double/2addr v2, v8

    .line 134
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(D)D

    move-result-wide p2

    invoke-static {p2, p3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p2

    mul-double p2, p2, v6

    add-double/2addr v2, p2

    const-wide/high16 p2, 0x4018000000000000L    # 6.0

    mul-double p2, p2, p0

    .line 135
    sget-wide v6, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double p2, p2, v6

    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    const-wide/high16 v6, 0x4034000000000000L    # 20.0

    mul-double p2, p2, v6

    mul-double v8, p0, v4

    sget-wide v10, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double v8, v8, v10

    .line 136
    invoke-static {v8, v9}, Ljava/lang/Math;->sin(D)D

    move-result-wide v8

    mul-double v8, v8, v6

    add-double/2addr p2, v8

    mul-double p2, p2, v4

    const-wide/high16 v8, 0x4008000000000000L    # 3.0

    div-double/2addr p2, v8

    add-double/2addr v2, p2

    .line 137
    sget-wide p2, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double p2, p2, p0

    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    mul-double p2, p2, v6

    div-double v6, p0, v8

    sget-wide v10, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double v6, v6, v10

    .line 138
    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    const-wide/high16 v10, 0x4044000000000000L    # 40.0

    mul-double v6, v6, v10

    add-double/2addr p2, v6

    mul-double p2, p2, v4

    div-double/2addr p2, v8

    add-double/2addr v2, p2

    const-wide/high16 p2, 0x4028000000000000L    # 12.0

    div-double p2, p0, p2

    .line 139
    sget-wide v6, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double p2, p2, v6

    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    const-wide v6, 0x4062c00000000000L    # 150.0

    mul-double p2, p2, v6

    const-wide/high16 v6, 0x403e000000000000L    # 30.0

    div-double/2addr p0, v6

    sget-wide v6, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double p0, p0, v6

    .line 140
    invoke-static {p0, p1}, Ljava/lang/Math;->sin(D)D

    move-result-wide p0

    mul-double p0, p0, v0

    add-double/2addr p2, p0

    mul-double p2, p2, v4

    div-double/2addr p2, v8

    add-double/2addr v2, p2

    return-wide v2
.end method

.method public static wgs84tobd09(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;
    .locals 0

    .line 95
    invoke-static {p0}, Lcom/mtxny/ibms/util/GPSTransformer;->wgs84togcj02(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    move-result-object p0

    .line 96
    invoke-static {p0}, Lcom/mtxny/ibms/util/GPSTransformer;->gcj02tobd09(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    move-result-object p0

    return-object p0
.end method

.method public static wgs84togcj02(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;
    .locals 19

    move-object/from16 v0, p0

    .line 42
    invoke-static/range {p0 .. p0}, Lcom/mtxny/ibms/util/GPSTransformer;->OutOfChina(Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    .line 46
    :cond_0
    iget-wide v1, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    const-wide v3, 0x405a400000000000L    # 105.0

    sub-double/2addr v1, v3

    iget-wide v5, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    const-wide v7, 0x4041800000000000L    # 35.0

    sub-double/2addr v5, v7

    invoke-static {v1, v2, v5, v6}, Lcom/mtxny/ibms/util/GPSTransformer;->transformlat(DD)D

    move-result-wide v1

    .line 47
    iget-wide v5, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    sub-double/2addr v5, v3

    iget-wide v3, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    sub-double/2addr v3, v7

    invoke-static {v5, v6, v3, v4}, Lcom/mtxny/ibms/util/GPSTransformer;->transformlng(DD)D

    move-result-wide v3

    .line 48
    iget-wide v5, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    const-wide v7, 0x4066800000000000L    # 180.0

    div-double/2addr v5, v7

    sget-wide v9, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double v5, v5, v9

    .line 49
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v9

    .line 50
    sget-wide v11, Lcom/mtxny/ibms/util/GPSTransformer;->ee:D

    mul-double v11, v11, v9

    mul-double v11, v11, v9

    const-wide/high16 v9, 0x3ff0000000000000L    # 1.0

    sub-double v11, v9, v11

    .line 51
    invoke-static {v11, v12}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v13

    mul-double v1, v1, v7

    .line 52
    sget-wide v15, Lcom/mtxny/ibms/util/GPSTransformer;->a:D

    sget-wide v17, Lcom/mtxny/ibms/util/GPSTransformer;->ee:D

    sub-double v9, v9, v17

    mul-double v9, v9, v15

    mul-double v11, v11, v13

    div-double/2addr v9, v11

    sget-wide v11, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double v9, v9, v11

    div-double/2addr v1, v9

    mul-double v3, v3, v7

    div-double/2addr v15, v13

    .line 53
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    mul-double v15, v15, v5

    sget-wide v5, Lcom/mtxny/ibms/util/GPSTransformer;->pi:D

    mul-double v15, v15, v5

    div-double/2addr v3, v15

    .line 54
    new-instance v5, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;

    invoke-direct {v5}, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;-><init>()V

    .line 55
    iget-wide v6, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    add-double/2addr v6, v1

    iput-wide v6, v5, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lat:D

    .line 56
    iget-wide v0, v0, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    add-double/2addr v0, v3

    iput-wide v0, v5, Lcom/mtxny/ibms/util/GPSTransformer$GPSPoint;->lng:D

    return-object v5
.end method

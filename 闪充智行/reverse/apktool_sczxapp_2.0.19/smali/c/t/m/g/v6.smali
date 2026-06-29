.class public Lc/t/m/g/v6;
.super Lc/t/m/g/i3;
.source "TML"


# static fields
.field public static l:I = 0x0

.field public static m:Ljava/lang/String; = "LocationSDKDefKey"

.field public static n:Ljava/lang/String; = "LocationSDKDefPass"

.field public static o:I = 0xa

.field public static p:Z = true

.field public static q:Ljava/lang/String; = "https://corssdk.map.qq.com"

.field public static r:I = 0x1f42

.field public static s:Ljava/lang/String; = "RTCM32"

.field public static t:I = 0x0

.field public static u:I = 0x15

.field public static v:Z = false


# instance fields
.field public e:Lcom/tencent/tencentmap/lbssdk/officialservice/TxGposListener;

.field public f:Lc/t/m/g/h3;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:J

.field public final j:[B

.field public k:Lc/t/m/g/k2;


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lc/t/m/g/i3;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lc/t/m/g/v6;->f:Lc/t/m/g/h3;

    const-string v0, "LocationSDKDefId"

    .line 3
    iput-object v0, p0, Lc/t/m/g/v6;->g:Ljava/lang/String;

    const-string v0, "LocationSDKDefType"

    .line 4
    iput-object v0, p0, Lc/t/m/g/v6;->h:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 15
    iput-wide v0, p0, Lc/t/m/g/v6;->i:J

    const/4 v0, 0x0

    .line 18
    new-array v0, v0, [B

    iput-object v0, p0, Lc/t/m/g/v6;->j:[B

    .line 20
    new-instance v0, Lc/t/m/g/v6$a;

    invoke-direct {v0, p0}, Lc/t/m/g/v6$a;-><init>(Lc/t/m/g/v6;)V

    iput-object v0, p0, Lc/t/m/g/v6;->k:Lc/t/m/g/k2;

    .line 35
    invoke-static {}, Lc/t/m/g/p2;->a()Lc/t/m/g/p2;

    move-result-object v0

    sget-object v1, Lc/t/m/g/g3$a;->e:Lc/t/m/g/g3$a;

    invoke-virtual {v0, v1}, Lc/t/m/g/p2;->a(Lc/t/m/g/g3$a;)Lc/t/m/g/h3;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/v6;->f:Lc/t/m/g/h3;

    return-void
.end method

.method public static a(Lc/t/m/g/v7;)Ljava/lang/String;
    .locals 2

    const-string v0, ""

    if-nez p0, :cond_1

    .line 81
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "RTK"

    const-string v1, "location is null"

    invoke-static {p0, v1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-object v0

    .line 84
    :cond_1
    invoke-virtual {p0}, Lc/t/m/g/v7;->getExtra()Landroid/os/Bundle;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v1, "gnss_source"

    .line 86
    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 87
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    return-object p0

    :cond_2
    return-object v0
.end method

.method public static a(I)V
    .locals 2

    const/16 v0, 0x15

    if-eq p0, v0, :cond_2

    const/16 v1, 0x16

    if-ne p0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x1f

    if-ne p0, v0, :cond_1

    .line 1
    sput v1, Lc/t/m/g/v6;->u:I

    goto :goto_1

    :cond_1
    const/16 p0, 0x14

    .line 3
    sput p0, Lc/t/m/g/v6;->u:I

    return-void

    .line 4
    :cond_2
    :goto_0
    sput v0, Lc/t/m/g/v6;->u:I

    .line 11
    :goto_1
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setLocMode:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ","

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget p0, Lc/t/m/g/v6;->u:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "RTK"

    invoke-static {v0, p0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    return-void
.end method

.method public static a(Ljava/lang/Object;)V
    .locals 4

    .line 59
    sget v0, Lc/t/m/g/v6;->l:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    invoke-static {p0}, Lc/t/m/g/c8;->c(Ljava/lang/Object;)Lc/t/m/g/c7;

    move-result-object p0

    .line 61
    invoke-virtual {p0}, Lc/t/m/g/c7;->a()I

    move-result v0

    const-string v2, "is_support_beidou"

    const-string v3, "LocationSDK"

    if-lt v0, v1, :cond_1

    .line 62
    sput v1, Lc/t/m/g/v6;->l:I

    .line 63
    invoke-static {v3, v2, v1}, Lc/t/m/g/k8;->b(Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    .line 64
    :cond_1
    invoke-virtual {p0}, Lc/t/m/g/c7;->b()I

    move-result p0

    const/16 v0, 0xc

    if-lt p0, v0, :cond_2

    const/4 p0, -0x1

    .line 65
    sput p0, Lc/t/m/g/v6;->l:I

    .line 66
    invoke-static {v3, v2, p0}, Lc/t/m/g/k8;->b(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_2
    :goto_0
    return-void
.end method

.method public static b(Lc/t/m/g/v7;)Z
    .locals 1

    .line 41
    invoke-static {p0}, Lc/t/m/g/v6;->a(Lc/t/m/g/v7;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "beidou"

    .line 42
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "rtk"

    .line 43
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "single"

    .line 44
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic g()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/v6;->q:Ljava/lang/String;

    return-object v0
.end method

.method public static synthetic h()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/v6;->s:Ljava/lang/String;

    return-object v0
.end method

.method public static k()I
    .locals 1

    .line 1
    sget v0, Lc/t/m/g/v6;->l:I

    return v0
.end method


# virtual methods
.method public a(Landroid/os/Looper;)I
    .locals 5

    .line 13
    const-string p1, "LocationSDK"

    const-string v0, "is_support_beidou"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lc/t/m/g/k8;->a(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p1

    sput p1, Lc/t/m/g/v6;->l:I

    .line 14
    sget p1, Lc/t/m/g/v6;->u:I

    const/16 v0, 0x15

    const-string v2, "TxRtkProvider"

    if-eq p1, v0, :cond_0

    const/16 v0, 0x16

    if-eq p1, v0, :cond_0

    .line 18
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "not rtk mode"

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    const/16 p1, 0x177a

    const-wide/16 v3, 0x0

    .line 19
    invoke-virtual {p0, p1, v3, v4}, Lc/t/m/g/i3;->a(IJ)Z

    .line 20
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_1

    const-string p1, "startup rtkProvider"

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return v1
.end method

.method public a()Ljava/lang/String;
    .locals 1

    const-string v0, "TxRtkProvider"

    return-object v0
.end method

.method public a(Landroid/location/GnssMeasurementsEvent;)Ljava/lang/String;
    .locals 39

    .line 88
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 89
    invoke-static/range {p1 .. p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurementsEvent;)Ljava/util/Collection;

    move-result-object v1

    .line 90
    invoke-static/range {p1 .. p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurementsEvent;)Landroid/location/GnssClock;

    move-result-object v2

    .line 92
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/location/GnssMeasurement;

    move-result-object v6

    const/4 v7, 0x1

    add-int/2addr v5, v7

    .line 94
    sget-object v8, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 96
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v2}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssClock;)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    invoke-static {v2}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/location/GnssClock;)Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-static {v2}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssClock;)I

    move-result v11

    goto :goto_1

    :cond_0
    const/4 v11, 0x0

    :goto_1
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 97
    invoke-static {v2}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$3(Landroid/location/GnssClock;)Z

    move-result v12

    const-wide/16 v13, 0x0

    if-eqz v12, :cond_1

    invoke-static {v2}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/location/GnssClock;)D

    move-result-wide v15

    goto :goto_2

    :cond_1
    move-wide v15, v13

    :goto_2
    invoke-static/range {v15 .. v16}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    invoke-static {v2}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/location/GnssClock;)J

    move-result-wide v15

    invoke-static/range {v15 .. v16}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-static {v2}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/location/GnssClock;)Z

    move-result v16

    if-eqz v16, :cond_2

    invoke-static {v2}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/location/GnssClock;)D

    move-result-wide v16

    goto :goto_3

    :cond_2
    move-wide/from16 v16, v13

    :goto_3
    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v16

    .line 98
    invoke-static {v2}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$1(Landroid/location/GnssClock;)Z

    move-result v17

    if-eqz v17, :cond_3

    invoke-static {v2}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$1(Landroid/location/GnssClock;)D

    move-result-wide v17

    goto :goto_4

    :cond_3
    move-wide/from16 v17, v13

    :goto_4
    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v17

    invoke-static {v2}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssClock;)Z

    move-result v18

    if-eqz v18, :cond_4

    invoke-static {v2}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssClock;)D

    move-result-wide v18

    goto :goto_5

    :cond_4
    move-wide/from16 v18, v13

    :goto_5
    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v18

    .line 99
    invoke-static {v2}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssClock;)Z

    move-result v19

    if-eqz v19, :cond_5

    invoke-static {v2}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssClock;)D

    move-result-wide v19

    goto :goto_6

    :cond_5
    move-wide/from16 v19, v13

    :goto_6
    invoke-static/range {v19 .. v20}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v19

    invoke-static {v2}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssClock;)I

    move-result v20

    invoke-static/range {v20 .. v20}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    .line 100
    invoke-static {v6}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/location/GnssMeasurement;)I

    move-result v21

    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    invoke-static {v6}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$1(Landroid/location/GnssMeasurement;)D

    move-result-wide v22

    invoke-static/range {v22 .. v23}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v22

    invoke-static {v6}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurement;)I

    move-result v23

    invoke-static/range {v23 .. v23}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    invoke-static {v6}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurement;)J

    move-result-wide v24

    invoke-static/range {v24 .. v25}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v24

    .line 101
    invoke-static {v6}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/location/GnssMeasurement;)J

    move-result-wide v25

    invoke-static/range {v25 .. v26}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v25

    invoke-static {v6}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Landroid/location/GnssMeasurement;)D

    move-result-wide v26

    invoke-static/range {v26 .. v27}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v26

    .line 102
    invoke-static {v6}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$2(Landroid/location/GnssMeasurement;)D

    move-result-wide v27

    invoke-static/range {v27 .. v28}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v27

    invoke-static {v6}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssMeasurement;)D

    move-result-wide v28

    invoke-static/range {v28 .. v29}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v28

    .line 103
    invoke-static {v6}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/location/GnssMeasurement;)I

    move-result v29

    invoke-static/range {v29 .. v29}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v29

    invoke-static {v6}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$2(Landroid/location/GnssMeasurement;)D

    move-result-wide v30

    invoke-static/range {v30 .. v31}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v30

    .line 104
    invoke-static {v6}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$3(Landroid/location/GnssMeasurement;)D

    move-result-wide v31

    invoke-static/range {v31 .. v32}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v31

    invoke-static {v6}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurement;)F

    move-result v32

    invoke-static/range {v32 .. v32}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v32

    .line 105
    invoke-static {v6}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssMeasurement;)J

    move-result-wide v33

    invoke-static/range {v33 .. v34}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v33

    invoke-static {v6}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$3(Landroid/location/GnssMeasurement;)D

    move-result-wide v34

    invoke-static/range {v34 .. v35}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v34

    invoke-static {v6}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$4(Landroid/location/GnssMeasurement;)D

    move-result-wide v35

    invoke-static/range {v35 .. v36}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v35

    .line 106
    invoke-static {v6}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m$1(Landroid/location/GnssMeasurement;)I

    move-result v36

    invoke-static/range {v36 .. v36}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v36

    invoke-static {v6}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurement;)D

    move-result-wide v37

    invoke-static/range {v37 .. v38}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v37

    invoke-static {v6}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssMeasurement;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 107
    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    const/16 v14, 0x1d

    new-array v14, v14, [Ljava/lang/Object;

    aput-object v9, v14, v4

    aput-object v10, v14, v7

    const/4 v7, 0x2

    aput-object v11, v14, v7

    const/4 v7, 0x3

    aput-object v12, v14, v7

    const/4 v7, 0x4

    aput-object v15, v14, v7

    const/4 v7, 0x5

    aput-object v16, v14, v7

    const/4 v7, 0x6

    aput-object v17, v14, v7

    const/4 v7, 0x7

    aput-object v18, v14, v7

    const/16 v7, 0x8

    aput-object v19, v14, v7

    const/16 v7, 0x9

    aput-object v20, v14, v7

    const/16 v7, 0xa

    aput-object v21, v14, v7

    const/16 v7, 0xb

    aput-object v22, v14, v7

    const/16 v7, 0xc

    aput-object v23, v14, v7

    const/16 v7, 0xd

    aput-object v24, v14, v7

    const/16 v7, 0xe

    aput-object v25, v14, v7

    const/16 v7, 0xf

    aput-object v26, v14, v7

    const/16 v7, 0x10

    aput-object v27, v14, v7

    const/16 v7, 0x11

    aput-object v28, v14, v7

    const/16 v7, 0x12

    aput-object v29, v14, v7

    const/16 v7, 0x13

    aput-object v30, v14, v7

    const/16 v7, 0x14

    aput-object v31, v14, v7

    const/16 v7, 0x15

    aput-object v32, v14, v7

    const/16 v7, 0x16

    aput-object v33, v14, v7

    const/16 v7, 0x17

    aput-object v34, v14, v7

    const/16 v7, 0x18

    aput-object v35, v14, v7

    const/16 v7, 0x19

    aput-object v36, v14, v7

    const/16 v7, 0x1a

    aput-object v37, v14, v7

    const/16 v7, 0x1b

    aput-object v6, v14, v7

    const/16 v6, 0x1c

    aput-object v13, v14, v6

    .line 108
    const-string v6, "Raw,%d,%d,%d,%f,%d,%f,%f,%f,%f,%d,%d,%f,%d,%d,%d,%f,%f,%f,%d,%f,%f,%f,%d,%f,%f,%d,%f,%d,%f"

    invoke-static {v8, v6, v14}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .line 122
    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v7

    if-ne v5, v7, :cond_6

    .line 123
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ",TXEPOCHEND"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 125
    :cond_6
    invoke-virtual {v0, v6}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v6

    const-string v7, "\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto/16 :goto_0

    .line 127
    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public a(Landroid/location/Location;)Ljava/lang/String;
    .locals 11

    .line 128
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 130
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-virtual {p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {p1}, Landroid/location/Location;->getSpeed()F

    move-result v4

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    .line 131
    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v5

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {p1}, Landroid/location/Location;->getBearing()F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    .line 132
    invoke-virtual {p1}, Landroid/location/Location;->getTime()J

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/16 v8, 0x9

    new-array v8, v8, [Ljava/lang/Object;

    const-string v9, "gps"

    const/4 v10, 0x0

    aput-object v9, v8, v10

    const/4 v9, 0x1

    aput-object v1, v8, v9

    const/4 v1, 0x2

    aput-object v2, v8, v1

    const/4 v1, 0x3

    aput-object v3, v8, v1

    const/4 v1, 0x4

    aput-object v4, v8, v1

    const/4 v1, 0x5

    aput-object v5, v8, v1

    const/4 v1, 0x6

    aput-object v6, v8, v1

    const/4 v1, 0x7

    aput-object v7, v8, v1

    const/16 v1, 0x8

    aput-object p1, v8, v1

    const-string p1, "Fix,%s,%f,%f,%f,%f,%f,%f,%d,%d\n"

    .line 133
    invoke-static {v0, p1, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public a(IIILjava/lang/Object;)V
    .locals 1

    .line 67
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v0

    invoke-static {v0, p1, p2, p3, p4}, Lc/t/m/g/n4;->b(Landroid/os/Handler;IIILjava/lang/Object;)Z

    return-void
.end method

.method public a(Landroid/os/Message;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 21
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x1771

    const-string v2, "TxRtkProvider"

    if-eq v0, v1, :cond_5

    const/16 v1, 0x1772

    if-eq v0, v1, :cond_3

    const/16 p1, 0x1779

    if-eq v0, p1, :cond_2

    const/16 p1, 0x177a

    if-eq v0, p1, :cond_0

    goto/16 :goto_0

    .line 41
    :cond_0
    iget-object p1, p0, Lc/t/m/g/v6;->e:Lcom/tencent/tencentmap/lbssdk/officialservice/TxGposListener;

    if-eqz p1, :cond_1

    .line 42
    invoke-static {p1}, Lcom/tencent/tencentmap/lbssdk/officialservice/RegTxGposListener;->registTxGposListener(Lcom/tencent/tencentmap/lbssdk/officialservice/TxGposListener;)V

    .line 44
    :cond_1
    invoke-virtual {p0}, Lc/t/m/g/v6;->l()V

    return-void

    .line 47
    :cond_2
    invoke-virtual {p0}, Lc/t/m/g/v6;->i()V

    return-void

    .line 48
    :cond_3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/location/Location;

    .line 49
    invoke-virtual {p0, p1}, Lc/t/m/g/v6;->a(Landroid/location/Location;)Ljava/lang/String;

    move-result-object p1

    .line 50
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setGnssLoc:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    :cond_4
    sget-boolean v0, Lc/t/m/g/v6;->v:Z

    if-eqz v0, :cond_7

    .line 52
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v1, "loc"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {v0, p1}, Lcom/tencent/tencentmap/lbssdk/officialservice/TencentRtkJni;->setGlobalConfigStringValue([B[B)V

    return-void

    .line 53
    :cond_5
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_7

    .line 54
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-static {p1}, Lc/t/m/g/e8$$ExternalSyntheticApiModelOutline3;->m(Ljava/lang/Object;)Landroid/location/GnssMeasurementsEvent;

    move-result-object p1

    .line 55
    invoke-virtual {p0, p1}, Lc/t/m/g/v6;->a(Landroid/location/GnssMeasurementsEvent;)Ljava/lang/String;

    move-result-object v0

    .line 56
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "setMeasureMent size:"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lc/t/m/g/e7$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssMeasurementsEvent;)Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",lenth:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    :cond_6
    sget-boolean p1, Lc/t/m/g/v6;->v:Z

    if-eqz p1, :cond_7

    .line 58
    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    const-string v1, "measurement"

    invoke-virtual {v1, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-static {p1, v0}, Lcom/tencent/tencentmap/lbssdk/officialservice/TencentRtkJni;->setGlobalConfigStringValue([B[B)V

    :cond_7
    :goto_0
    return-void
.end method

.method public a(Lcom/tencent/tencentmap/lbssdk/officialservice/TxGposListener;)V
    .locals 0

    .line 12
    iput-object p1, p0, Lc/t/m/g/v6;->e:Lcom/tencent/tencentmap/lbssdk/officialservice/TxGposListener;

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const-string v0, "RTK"

    if-eqz p1, :cond_0

    if-eqz p2, :cond_0

    .line 68
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 69
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "param not valid, auth:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", ephSystem:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    :cond_1
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 74
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Basic "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "Authorization"

    invoke-virtual {v1, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "encryptType"

    const-string v2, "3"

    .line 75
    invoke-virtual {v1, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "ephSystem"

    .line 76
    invoke-virtual {v1, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 79
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p1

    if-eqz p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "requestNav, ephSystem:"

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    :cond_2
    new-instance p1, Lc/t/m/g/v6$c;

    invoke-direct {p1, p0, v1}, Lc/t/m/g/v6$c;-><init>(Lc/t/m/g/v6;Ljava/util/HashMap;)V

    invoke-static {p1}, Lc/t/m/g/h5;->a(Lc/t/m/g/r4;)V

    return-void
.end method

.method public b(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 1
    sget-boolean v0, Lc/t/m/g/v6;->p:Z

    const-string v1, "TxRtkProvider"

    if-nez v0, :cond_0

    .line 2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "not allow ntrip"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 5
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "requestNtripAsync "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v0, "RTK"

    if-eqz p1, :cond_8

    if-eqz p2, :cond_8

    .line 6
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_1

    .line 12
    :cond_2
    invoke-static {p1}, Lc/t/m/g/s3;->a(Ljava/lang/String;)[B

    move-result-object p1

    if-nez p1, :cond_3

    .line 14
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "base64 decode fail"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 17
    :cond_3
    iget-object v1, p0, Lc/t/m/g/v6;->f:Lc/t/m/g/h3;

    if-nez v1, :cond_4

    .line 18
    invoke-static {}, Lc/t/m/g/p2;->a()Lc/t/m/g/p2;

    move-result-object v1

    sget-object v2, Lc/t/m/g/g3$a;->e:Lc/t/m/g/g3$a;

    invoke-virtual {v1, v2}, Lc/t/m/g/p2;->a(Lc/t/m/g/g3$a;)Lc/t/m/g/h3;

    move-result-object v1

    iput-object v1, p0, Lc/t/m/g/v6;->f:Lc/t/m/g/h3;

    :cond_4
    const/16 v1, 0x10

    .line 20
    invoke-static {v1}, Lc/t/m/g/i4;->a(I)[B

    move-result-object v1

    .line 21
    iget-object v2, p0, Lc/t/m/g/v6;->f:Lc/t/m/g/h3;

    invoke-interface {v2, p1, v1}, Lc/t/m/g/h3;->a([B[B)[B

    move-result-object p1

    if-eqz p1, :cond_7

    .line 22
    array-length v2, p1

    if-nez v2, :cond_5

    goto :goto_0

    .line 26
    :cond_5
    invoke-static {p1}, Lc/t/m/g/s3;->a([B)Ljava/lang/String;

    move-result-object p1

    .line 29
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 30
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Basic "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, "Authorization"

    invoke-virtual {v2, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string p1, "encryptType"

    const-string v3, "4"

    .line 31
    invoke-virtual {v2, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    sget p1, Lc/t/m/g/v6;->r:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string v3, "coordType"

    invoke-virtual {v2, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    iget-object p1, p0, Lc/t/m/g/v6;->g:Ljava/lang/String;

    const-string v3, "deviceId"

    invoke-virtual {v2, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    iget-object p1, p0, Lc/t/m/g/v6;->h:Ljava/lang/String;

    const-string v3, "deviceType"

    invoke-virtual {v2, v3, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p1

    if-eqz p1, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "requestNtrip, gga:"

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    :cond_6
    new-instance p1, Lc/t/m/g/v6$b;

    invoke-direct {p1, p0, p2, v2, v1}, Lc/t/m/g/v6$b;-><init>(Lc/t/m/g/v6;Ljava/lang/String;Ljava/util/HashMap;[B)V

    invoke-static {p1}, Lc/t/m/g/h5;->a(Lc/t/m/g/r4;)V

    return-void

    .line 39
    :cond_7
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "rsa enc fail"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 40
    :cond_8
    :goto_1
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v1

    if-eqz v1, :cond_9

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "param not valid, auth:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", gga:"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method public c()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v0

    const/16 v1, 0x177a

    invoke-static {v0, v1}, Lc/t/m/g/n4;->a(Landroid/os/Handler;I)V

    const/16 v0, 0x1779

    const-wide/16 v1, 0x0

    .line 2
    invoke-virtual {p0, v0, v1, v2}, Lc/t/m/g/i3;->a(IJ)Z

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxRtkProvider"

    const-string v1, "shutdown rtkProvider"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public i()V
    .locals 3

    .line 1
    iget-object v0, p0, Lc/t/m/g/v6;->j:[B

    monitor-enter v0

    .line 2
    :try_start_0
    invoke-static {}, Lcom/tencent/tencentmap/lbssdk/officialservice/TencentRtkJni;->stopRtk()I

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "RTK"

    const-string v2, "stopRTK"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_0
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v1

    iget-object v2, p0, Lc/t/m/g/v6;->k:Lc/t/m/g/k2;

    invoke-virtual {v1, v2}, Lc/t/m/g/i2;->b(Lc/t/m/g/k2;)V

    const/4 v1, 0x0

    .line 5
    sput-boolean v1, Lc/t/m/g/v6;->v:Z

    .line 6
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final j()I
    .locals 1

    .line 1
    sget v0, Lc/t/m/g/v6;->u:I

    return v0
.end method

.method public final l()V
    .locals 15

    const-string v0, "startRtk fail,"

    const-string v1, "setDeviceInfo, UniID:"

    const-string v2, "getUserId, "

    const-string v3, "timeFromStart:"

    .line 1
    iget-object v4, p0, Lc/t/m/g/v6;->j:[B

    monitor-enter v4

    .line 2
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-wide v7, p0, Lc/t/m/g/v6;->i:J

    sub-long/2addr v5, v7

    const-wide/16 v7, 0x1388

    cmp-long v9, v5, v7

    if-gez v9, :cond_1

    const-wide/16 v0, 0x1770

    sub-long/2addr v0, v5

    const/16 v2, 0x177a

    .line 4
    invoke-virtual {p0, v2, v0, v1}, Lc/t/m/g/i3;->a(IJ)Z

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    const-string v0, "TxRtkProvider"

    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ",startDelay"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    monitor-exit v4

    return-void

    .line 8
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lc/t/m/g/v6;->i:J

    .line 11
    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lc/t/m/g/v5;->a(Landroid/content/Context;)Lc/t/m/g/v5;

    move-result-object v3

    invoke-virtual {v3}, Lc/t/m/g/v5;->a()Lc/t/m/g/w5;

    move-result-object v3

    invoke-virtual {v3}, Lc/t/m/g/w5;->r()Ljava/lang/String;

    move-result-object v3

    const-string v5, "_"

    const-string v6, ""

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 12
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_2

    const-string v5, "TxRtkProvider"

    :try_start_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lc/t/m/g/v5;->a(Landroid/content/Context;)Lc/t/m/g/v5;

    move-result-object v3

    invoke-virtual {v3}, Lc/t/m/g/v5;->a()Lc/t/m/g/w5;

    move-result-object v3

    invoke-virtual {v3}, Lc/t/m/g/w5;->n()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Lc/t/m/g/m6;->b:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 14
    invoke-static {}, Lc/t/m/g/g5;->h()Ljava/lang/String;

    move-result-object v3

    .line 15
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    iget-object v3, p0, Lc/t/m/g/v6;->h:Ljava/lang/String;

    :cond_3
    iput-object v3, p0, Lc/t/m/g/v6;->h:Ljava/lang/String;

    .line 16
    iput-object v2, p0, Lc/t/m/g/v6;->g:Ljava/lang/String;

    .line 17
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v2, :cond_4

    const-string v2, "TxRtkProvider"

    :try_start_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lc/t/m/g/v6;->g:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", DeviceType:"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lc/t/m/g/v6;->h:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    :cond_4
    invoke-virtual {p0}, Lc/t/m/g/v6;->j()I

    move-result v10

    .line 22
    invoke-static {}, Lc/t/m/g/f8;->b()Z

    move-result v1

    invoke-static {v1}, Lcom/tencent/tencentmap/lbssdk/officialservice/TencentRtkJni;->startLog(Z)V

    .line 23
    sget-object v5, Lc/t/m/g/v6;->m:Ljava/lang/String;

    sget-object v6, Lc/t/m/g/v6;->n:Ljava/lang/String;

    iget-object v7, p0, Lc/t/m/g/v6;->h:Ljava/lang/String;

    iget-object v8, p0, Lc/t/m/g/v6;->g:Ljava/lang/String;

    sget v9, Lc/t/m/g/v6;->o:I

    sget v11, Lc/t/m/g/v6;->t:I

    sget-object v12, Lc/t/m/g/v6;->q:Ljava/lang/String;

    sget v13, Lc/t/m/g/v6;->r:I

    sget-object v14, Lc/t/m/g/v6;->s:Ljava/lang/String;

    invoke-static/range {v5 .. v14}, Lcom/tencent/tencentmap/lbssdk/officialservice/TencentRtkJni;->startRtk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;ILjava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_6

    .line 26
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v0, :cond_5

    const-string v0, "RTK"

    :try_start_4
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-string v3, "startRtk succ,%s,%s,%s,%s,%d,%d,%d,%s,%s,%s"

    :try_start_5
    iget-object v5, p0, Lc/t/m/g/v6;->h:Ljava/lang/String;

    iget-object v6, p0, Lc/t/m/g/v6;->g:Ljava/lang/String;

    sget v7, Lc/t/m/g/v6;->o:I

    .line 27
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    sget v9, Lc/t/m/g/v6;->t:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    sget v10, Lc/t/m/g/v6;->r:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v11, 0xa

    new-array v11, v11, [Ljava/lang/Object;

    sget-object v12, Lc/t/m/g/v6;->m:Ljava/lang/String;

    const/4 v13, 0x0

    aput-object v12, v11, v13

    sget-object v12, Lc/t/m/g/v6;->n:Ljava/lang/String;

    aput-object v12, v11, v2

    const/4 v12, 0x2

    aput-object v5, v11, v12

    const/4 v5, 0x3

    aput-object v6, v11, v5

    const/4 v5, 0x4

    aput-object v7, v11, v5

    const/4 v5, 0x5

    aput-object v8, v11, v5

    const/4 v5, 0x6

    aput-object v9, v11, v5

    sget-object v5, Lc/t/m/g/v6;->q:Ljava/lang/String;

    const/4 v6, 0x7

    aput-object v5, v11, v6

    const/16 v5, 0x8

    aput-object v10, v11, v5

    sget-object v5, Lc/t/m/g/v6;->s:Ljava/lang/String;

    const/16 v6, 0x9

    aput-object v5, v11, v6

    .line 28
    invoke-static {v1, v3, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    :cond_5
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v0

    iget-object v1, p0, Lc/t/m/g/v6;->k:Lc/t/m/g/k2;

    invoke-virtual {v0, v1}, Lc/t/m/g/i2;->a(Lc/t/m/g/k2;)V

    .line 31
    sput-boolean v2, Lc/t/m/g/v6;->v:Z

    goto :goto_0

    .line 33
    :cond_6
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v2, :cond_7

    const-string v2, "RTK"

    :try_start_6
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    :cond_7
    :goto_0
    monitor-exit v4

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0
.end method

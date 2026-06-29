.class public Lc/t/m/g/t5;
.super Lc/t/m/g/y1;
.source "TML"


# static fields
.field public static volatile p:Lc/t/m/g/t5;


# instance fields
.field public e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public f:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public g:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public volatile h:J

.field public volatile i:I

.field public volatile j:I

.field public volatile k:I

.field public volatile l:I

.field public volatile m:F

.field public volatile n:F

.field public volatile o:J


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lc/t/m/g/y1;-><init>()V

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/t5;->e:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/t5;->f:Ljava/util/ArrayList;

    .line 22
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lc/t/m/g/t5;->g:Ljava/util/HashSet;

    return-void
.end method

.method public static j()Lc/t/m/g/t5;
    .locals 2

    .line 1
    sget-object v0, Lc/t/m/g/t5;->p:Lc/t/m/g/t5;

    if-nez v0, :cond_1

    .line 2
    const-class v0, Lc/t/m/g/t5;

    monitor-enter v0

    .line 3
    :try_start_0
    sget-object v1, Lc/t/m/g/t5;->p:Lc/t/m/g/t5;

    if-nez v1, :cond_0

    .line 4
    new-instance v1, Lc/t/m/g/t5;

    invoke-direct {v1}, Lc/t/m/g/t5;-><init>()V

    sput-object v1, Lc/t/m/g/t5;->p:Lc/t/m/g/t5;

    .line 6
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 8
    :cond_1
    :goto_0
    sget-object v0, Lc/t/m/g/t5;->p:Lc/t/m/g/t5;

    return-object v0
.end method


# virtual methods
.method public final a(Ljava/util/List;)F
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Float;",
            ">;)F"
        }
    .end annotation

    .line 126
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 129
    :cond_0
    rem-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_1

    .line 130
    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v1, v0, -0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    add-float/2addr v1, p1

    const/high16 p1, 0x40000000    # 2.0f

    div-float/2addr v1, p1

    return v1

    :cond_1
    add-int/lit8 v0, v0, -0x1

    .line 132
    div-int/lit8 v0, v0, 0x2

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1
.end method

.method public a(IJLjava/lang/Object;)V
    .locals 6

    if-nez p4, :cond_0

    goto/16 :goto_5

    .line 40
    :cond_0
    iget-object v0, p0, Lc/t/m/g/k3;->b:[B

    monitor-enter v0

    .line 41
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/t5;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 42
    iget-object v1, p0, Lc/t/m/g/t5;->f:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 43
    iget-object v1, p0, Lc/t/m/g/t5;->g:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 45
    iput p1, p0, Lc/t/m/g/t5;->l:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v3, :cond_4

    .line 47
    check-cast p4, Landroid/location/GpsStatus;

    .line 48
    invoke-virtual {p4}, Landroid/location/GpsStatus;->getSatellites()Ljava/lang/Iterable;

    move-result-object p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    .line 49
    :cond_1
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    if-eqz p1, :cond_c

    .line 50
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_c

    .line 51
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/location/GpsSatellite;

    .line 52
    invoke-virtual {p4}, Landroid/location/GpsSatellite;->getSnr()F

    move-result v3

    .line 53
    invoke-virtual {p4}, Landroid/location/GpsSatellite;->usedInFix()Z

    move-result p4

    if-eqz p4, :cond_3

    .line 54
    iget-object p4, p0, Lc/t/m/g/t5;->f:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {p4, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 57
    invoke-static {v3, v1}, Lc/t/m/g/z4;->a(FF)Z

    move-result p4

    if-nez p4, :cond_2

    .line 58
    iget-object p4, p0, Lc/t/m/g/t5;->e:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {p4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    const/4 v3, 0x2

    if-ne p1, v3, :cond_8

    .line 61
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v3, v4, :cond_8

    .line 62
    invoke-static {p4}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/location/GnssStatus;

    move-result-object p1

    const/4 p4, 0x0

    .line 63
    :goto_1
    invoke-static {p1}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssStatus;)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ge v2, v3, :cond_7

    .line 65
    :try_start_1
    invoke-static {p1, v2}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)I

    move-result v3

    invoke-static {p1, v2}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssStatus;I)I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    add-int/2addr v3, v4

    .line 66
    iget-object v4, p0, Lc/t/m/g/t5;->g:Ljava/util/HashSet;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 67
    iget-object v4, p0, Lc/t/m/g/t5;->g:Ljava/util/HashSet;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 68
    invoke-static {p1, v2}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)F

    move-result v3

    .line 69
    invoke-static {p1, v2}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 70
    iget-object v4, p0, Lc/t/m/g/t5;->f:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 p4, p4, 0x1

    .line 73
    invoke-static {v3, v1}, Lc/t/m/g/z4;->a(FF)Z

    move-result v4

    if-nez v4, :cond_6

    .line 74
    iget-object v4, p0, Lc/t/m/g/t5;->e:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :catchall_0
    :cond_7
    move v2, p4

    goto :goto_4

    :cond_8
    const/4 v3, 0x3

    if-ne p1, v3, :cond_c

    .line 83
    :try_start_2
    check-cast p4, Lc/t/m/g/e;

    if-eqz p4, :cond_c

    .line 84
    iget-object p1, p4, Lc/t/m/g/e;->a:Ljava/util/List;

    if-eqz p1, :cond_c

    .line 85
    iget-object p1, p4, Lc/t/m/g/e;->a:Ljava/util/List;

    const/4 p4, 0x0

    .line 86
    :goto_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_7

    .line 87
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc/t/m/g/f;

    if-nez v3, :cond_9

    goto :goto_3

    .line 91
    :cond_9
    iget-boolean v4, v3, Lc/t/m/g/f;->b:Z

    if-eqz v4, :cond_a

    .line 92
    iget-object v4, p0, Lc/t/m/g/t5;->f:Ljava/util/ArrayList;

    iget v5, v3, Lc/t/m/g/f;->a:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a
    add-int/lit8 p4, p4, 0x1

    .line 95
    iget v4, v3, Lc/t/m/g/f;->a:F

    invoke-static {v4, v1}, Lc/t/m/g/z4;->a(FF)Z

    move-result v4

    if-nez v4, :cond_b

    .line 96
    iget-object v4, p0, Lc/t/m/g/t5;->e:Ljava/util/ArrayList;

    iget v3, v3, Lc/t/m/g/f;->a:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 101
    :cond_c
    :goto_4
    iget-object p1, p0, Lc/t/m/g/t5;->e:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 102
    iget-object p1, p0, Lc/t/m/g/t5;->f:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 103
    iput-wide p2, p0, Lc/t/m/g/t5;->h:J

    .line 104
    iput v2, p0, Lc/t/m/g/t5;->i:I

    .line 105
    iget-object p1, p0, Lc/t/m/g/t5;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Lc/t/m/g/t5;->j:I

    .line 106
    iget-object p1, p0, Lc/t/m/g/t5;->f:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Lc/t/m/g/t5;->k:I

    .line 107
    iget-object p1, p0, Lc/t/m/g/t5;->e:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lc/t/m/g/t5;->a(Ljava/util/List;)F

    move-result p1

    iput p1, p0, Lc/t/m/g/t5;->m:F

    .line 108
    iget-object p1, p0, Lc/t/m/g/t5;->f:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lc/t/m/g/t5;->a(Ljava/util/List;)F

    move-result p1

    iput p1, p0, Lc/t/m/g/t5;->n:F

    .line 109
    monitor-exit v0

    :goto_5
    return-void

    :catchall_1
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public a(ILandroid/location/Location;)V
    .locals 29

    move-object/from16 v1, p0

    .line 1
    invoke-virtual {v1}, Lc/t/m/g/k3;->b()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 5
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 6
    iget-wide v4, v1, Lc/t/m/g/t5;->o:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x384

    cmp-long v0, v4, v6

    if-gez v0, :cond_1

    goto/16 :goto_1

    .line 9
    :cond_1
    iput-wide v2, v1, Lc/t/m/g/t5;->o:J

    if-eqz p2, :cond_5

    const-string v0, "gps"

    .line 11
    :try_start_0
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_1

    .line 15
    :cond_2
    sget-boolean v0, Lc/t/m/g/l;->k:Z

    if-nez v0, :cond_3

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->isFromMockProvider()Z

    move-result v0

    if-eqz v0, :cond_3

    goto/16 :goto_1

    .line 20
    :cond_3
    iget-wide v4, v1, Lc/t/m/g/t5;->h:J

    sub-long v4, v2, v4

    const-wide/16 v6, 0x7d0

    const/4 v8, 0x7

    const/4 v9, 0x6

    const/4 v10, 0x5

    const/4 v11, 0x4

    const/4 v12, 0x3

    const/4 v13, 0x2

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x8

    const/16 v0, 0x9

    cmp-long v17, v4, v6

    if-lez v17, :cond_4

    .line 21
    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v5, "%d,G,%d,%d,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f,-1,-1,0,-1,0"

    .line 22
    :try_start_1
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getTime()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v17

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getAltitude()D

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v18

    .line 23
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getAccuracy()F

    move-result v19

    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v19

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getSpeed()F

    move-result v20

    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v20

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getBearing()F

    move-result v21

    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v21

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v2, v0, v15

    aput-object v3, v0, v14

    aput-object v6, v0, v13

    aput-object v7, v0, v12

    aput-object v17, v0, v11

    aput-object v18, v0, v10

    aput-object v19, v0, v9

    aput-object v20, v0, v8

    aput-object v21, v0, v16

    .line 24
    invoke-static {v4, v5, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 28
    :cond_4
    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v5, "%d,G,%d,%d,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f,%d,%d,%.2f,%d,%.2f,%d"

    .line 29
    :try_start_2
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getTime()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v17

    invoke-static/range {v17 .. v18}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v17

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getAltitude()D

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v18

    .line 30
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getAccuracy()F

    move-result v19

    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v19

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getSpeed()F

    move-result v20

    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v20

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getBearing()F

    move-result v21

    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v21

    const/16 v22, 0x9

    iget v0, v1, Lc/t/m/g/t5;->i:I

    .line 31
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v23, 0x7

    iget v8, v1, Lc/t/m/g/t5;->j:I

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v24, 0x6

    iget v9, v1, Lc/t/m/g/t5;->m:F

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    const/16 v25, 0x5

    iget v10, v1, Lc/t/m/g/t5;->k:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const/16 v26, 0x4

    iget v11, v1, Lc/t/m/g/t5;->n:F

    invoke-static {v11}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    const/16 v27, 0x3

    iget v12, v1, Lc/t/m/g/t5;->l:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v28, 0x2

    const/16 v13, 0xf

    new-array v13, v13, [Ljava/lang/Object;

    aput-object v2, v13, v15

    aput-object v3, v13, v14

    aput-object v6, v13, v28

    aput-object v7, v13, v27

    aput-object v17, v13, v26

    aput-object v18, v13, v25

    aput-object v19, v13, v24

    aput-object v20, v13, v23

    aput-object v21, v13, v16

    aput-object v0, v13, v22

    const/16 v0, 0xa

    aput-object v8, v13, v0

    const/16 v0, 0xb

    aput-object v9, v13, v0

    const/16 v0, 0xc

    aput-object v10, v13, v0

    const/16 v0, 0xd

    aput-object v11, v13, v0

    const/16 v0, 0xe

    aput-object v12, v13, v0

    .line 32
    invoke-static {v4, v5, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 37
    :goto_0
    invoke-virtual {v1, v0}, Lc/t/m/g/t5;->a(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    const-string v2, "ReflowUserTrackProvider"

    const-string v3, "setGpsLocation error."

    .line 39
    invoke-static {v2, v3, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_5
    :goto_1
    return-void
.end method

.method public a(Landroid/location/Location;I)V
    .locals 12

    .line 110
    invoke-virtual {p0}, Lc/t/m/g/k3;->b()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 113
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 117
    :try_start_0
    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "%d,R,%d,%d,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f,%d"

    .line 118
    :try_start_1
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p1}, Landroid/location/Location;->getTime()J

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    invoke-virtual {p1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v8

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    .line 119
    invoke-virtual {p1}, Landroid/location/Location;->getAccuracy()F

    move-result v9

    invoke-static {v9}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v9

    invoke-virtual {p1}, Landroid/location/Location;->getSpeed()F

    move-result v10

    invoke-static {v10}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-virtual {p1}, Landroid/location/Location;->getBearing()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/16 v11, 0xa

    new-array v11, v11, [Ljava/lang/Object;

    aput-object v0, v11, v4

    const/4 v0, 0x1

    aput-object v1, v11, v0

    const/4 v0, 0x2

    aput-object v5, v11, v0

    const/4 v0, 0x3

    aput-object v6, v11, v0

    const/4 v0, 0x4

    aput-object v7, v11, v0

    const/4 v0, 0x5

    aput-object v8, v11, v0

    const/4 v0, 0x6

    aput-object v9, v11, v0

    const/4 v0, 0x7

    aput-object v10, v11, v0

    const/16 v0, 0x8

    aput-object p1, v11, v0

    const/16 p1, 0x9

    aput-object p2, v11, p1

    .line 120
    invoke-static {v2, v3, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 123
    invoke-virtual {p0, p1}, Lc/t/m/g/t5;->a(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    const-string p2, "ReflowUserTrackProvider"

    const-string v0, "setRtkLocation error."

    .line 125
    invoke-static {p2, v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 2

    .line 133
    invoke-virtual {p0}, Lc/t/m/g/y1;->i()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 136
    :cond_0
    invoke-static {p1}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :goto_0
    return-void

    .line 140
    :cond_1
    invoke-static {}, Lc/t/m/g/v1;->a()Lc/t/m/g/v1;

    move-result-object v0

    invoke-virtual {p0}, Lc/t/m/g/y1;->h()Lc/t/m/g/z1;

    move-result-object v1

    invoke-virtual {v1}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lc/t/m/g/v1;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public g()Lc/t/m/g/z1;
    .locals 1

    .line 1
    new-instance v0, Lc/t/m/g/s5;

    invoke-direct {v0}, Lc/t/m/g/s5;-><init>()V

    return-object v0
.end method

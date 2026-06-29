.class public Lc/t/m/g/i;
.super Lc/t/m/g/i3;
.source "TML"


# instance fields
.field public final e:Ljava/lang/StringBuilder;

.field public final f:Ljava/io/File;

.field public volatile g:J

.field public volatile h:J

.field public final i:[J

.field public final j:[I

.field public k:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public l:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field public m:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public volatile n:J

.field public volatile o:I

.field public volatile p:I

.field public volatile q:I

.field public volatile r:I

.field public volatile s:F

.field public volatile t:F

.field public u:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Ljava/io/File;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Lc/t/m/g/i3;-><init>()V

    .line 2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lc/t/m/g/i;->e:Ljava/lang/StringBuilder;

    const-wide/16 v0, 0x0

    .line 5
    iput-wide v0, p0, Lc/t/m/g/i;->g:J

    .line 6
    iput-wide v0, p0, Lc/t/m/g/i;->h:J

    const/4 v0, 0x2

    .line 77
    new-array v1, v0, [J

    iput-object v1, p0, Lc/t/m/g/i;->i:[J

    .line 78
    new-array v0, v0, [I

    iput-object v0, p0, Lc/t/m/g/i;->j:[I

    .line 141
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/i;->k:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/i;->l:Ljava/util/ArrayList;

    .line 143
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lc/t/m/g/i;->m:Ljava/util/HashSet;

    .line 415
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lc/t/m/g/i;->u:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 416
    iput-object p1, p0, Lc/t/m/g/i;->f:Ljava/io/File;

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/i;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/i;->h()V

    return-void
.end method

.method public static synthetic b(Lc/t/m/g/i;)Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/i;->u:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object p0
.end method

.method public static synthetic c(Lc/t/m/g/i;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/i;->m()V

    return-void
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

    .line 185
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 188
    :cond_0
    rem-int/lit8 v1, v0, 0x2

    if-nez v1, :cond_1

    .line 189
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

    .line 191
    div-int/lit8 v0, v0, 0x2

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1
.end method

.method public a(Landroid/os/Looper;)I
    .locals 2

    const-wide/16 v0, 0x0

    .line 42
    iput-wide v0, p0, Lc/t/m/g/i;->n:J

    const/4 p1, -0x1

    .line 43
    iput p1, p0, Lc/t/m/g/i;->q:I

    iput p1, p0, Lc/t/m/g/i;->p:I

    const/16 p1, 0x3e9

    .line 44
    invoke-virtual {p0, p1, v0, v1}, Lc/t/m/g/i3;->a(IJ)Z

    const/4 p1, 0x0

    return p1
.end method

.method public a()Ljava/lang/String;
    .locals 1

    const-string v0, "UserTrackPro"

    return-object v0
.end method

.method public a(IJLjava/lang/Object;)V
    .locals 6

    if-nez p4, :cond_0

    goto/16 :goto_5

    .line 111
    :cond_0
    iget-object v0, p0, Lc/t/m/g/l3;->b:[B

    monitor-enter v0

    .line 112
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/i;->k:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 113
    iget-object v1, p0, Lc/t/m/g/i;->l:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 114
    iget-object v1, p0, Lc/t/m/g/i;->m:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    .line 116
    iput p1, p0, Lc/t/m/g/i;->r:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p1, v3, :cond_4

    .line 118
    check-cast p4, Landroid/location/GpsStatus;

    .line 119
    invoke-virtual {p4}, Landroid/location/GpsStatus;->getSatellites()Ljava/lang/Iterable;

    move-result-object p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    .line 120
    :cond_1
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    if-eqz p1, :cond_c

    .line 121
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_c

    .line 122
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/location/GpsSatellite;

    .line 123
    invoke-virtual {p4}, Landroid/location/GpsSatellite;->getSnr()F

    move-result v3

    .line 124
    invoke-virtual {p4}, Landroid/location/GpsSatellite;->usedInFix()Z

    move-result p4

    if-eqz p4, :cond_3

    .line 125
    iget-object p4, p0, Lc/t/m/g/i;->l:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-virtual {p4, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 128
    invoke-static {v3, v1}, Lc/t/m/g/z4;->a(FF)Z

    move-result p4

    if-nez p4, :cond_2

    .line 129
    iget-object p4, p0, Lc/t/m/g/i;->k:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {p4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    const/4 v3, 0x2

    if-ne p1, v3, :cond_8

    .line 132
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x18

    if-lt v3, v4, :cond_8

    .line 133
    invoke-static {p4}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Ljava/lang/Object;)Landroid/location/GnssStatus;

    move-result-object p1

    const/4 p4, 0x0

    .line 134
    :goto_1
    invoke-static {p1}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssStatus;)I

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-ge v2, v3, :cond_7

    .line 136
    :try_start_1
    invoke-static {p1, v2}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)I

    move-result v3

    invoke-static {p1, v2}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m$1(Landroid/location/GnssStatus;I)I

    move-result v4

    mul-int/lit16 v4, v4, 0x3e8

    add-int/2addr v3, v4

    .line 137
    iget-object v4, p0, Lc/t/m/g/i;->m:Ljava/util/HashSet;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    .line 138
    iget-object v4, p0, Lc/t/m/g/i;->m:Ljava/util/HashSet;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 139
    invoke-static {p1, v2}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)F

    move-result v3

    .line 140
    invoke-static {p1, v2}, Landroidx/core/graphics/ColorKt$$ExternalSyntheticApiModelOutline0;->m(Landroid/location/GnssStatus;I)Z

    move-result v4

    if-eqz v4, :cond_5

    .line 141
    iget-object v4, p0, Lc/t/m/g/i;->l:Ljava/util/ArrayList;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    add-int/lit8 p4, p4, 0x1

    .line 144
    invoke-static {v3, v1}, Lc/t/m/g/z4;->a(FF)Z

    move-result v4

    if-nez v4, :cond_6

    .line 145
    iget-object v4, p0, Lc/t/m/g/i;->k:Ljava/util/ArrayList;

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

    .line 154
    :try_start_2
    check-cast p4, Lc/t/m/g/e;

    if-eqz p4, :cond_c

    .line 155
    iget-object p1, p4, Lc/t/m/g/e;->a:Ljava/util/List;

    if-eqz p1, :cond_c

    .line 156
    iget-object p1, p4, Lc/t/m/g/e;->a:Ljava/util/List;

    const/4 p4, 0x0

    .line 157
    :goto_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_7

    .line 158
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc/t/m/g/f;

    if-nez v3, :cond_9

    goto :goto_3

    .line 162
    :cond_9
    iget-boolean v4, v3, Lc/t/m/g/f;->b:Z

    if-eqz v4, :cond_a

    .line 163
    iget-object v4, p0, Lc/t/m/g/i;->l:Ljava/util/ArrayList;

    iget v5, v3, Lc/t/m/g/f;->a:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a
    add-int/lit8 p4, p4, 0x1

    .line 166
    iget v4, v3, Lc/t/m/g/f;->a:F

    invoke-static {v4, v1}, Lc/t/m/g/z4;->a(FF)Z

    move-result v4

    if-nez v4, :cond_b

    .line 167
    iget-object v4, p0, Lc/t/m/g/i;->k:Ljava/util/ArrayList;

    iget v3, v3, Lc/t/m/g/f;->a:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 172
    :cond_c
    :goto_4
    iget-object p1, p0, Lc/t/m/g/i;->k:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 173
    iget-object p1, p0, Lc/t/m/g/i;->l:Ljava/util/ArrayList;

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 174
    iput-wide p2, p0, Lc/t/m/g/i;->n:J

    .line 175
    iput v2, p0, Lc/t/m/g/i;->o:I

    .line 176
    iget-object p1, p0, Lc/t/m/g/i;->k:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Lc/t/m/g/i;->p:I

    .line 177
    iget-object p1, p0, Lc/t/m/g/i;->l:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Lc/t/m/g/i;->q:I

    .line 178
    iget-object p1, p0, Lc/t/m/g/i;->k:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lc/t/m/g/i;->a(Ljava/util/List;)F

    move-result p1

    iput p1, p0, Lc/t/m/g/i;->s:F

    .line 179
    iget-object p1, p0, Lc/t/m/g/i;->l:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Lc/t/m/g/i;->a(Ljava/util/List;)F

    move-result p1

    iput p1, p0, Lc/t/m/g/i;->t:F

    .line 184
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
    .locals 30

    move-object/from16 v1, p0

    .line 45
    iget-object v2, v1, Lc/t/m/g/l3;->b:[B

    monitor-enter v2

    .line 46
    :try_start_0
    invoke-virtual {v1}, Lc/t/m/g/l3;->b()Z

    move-result v0

    if-nez v0, :cond_0

    .line 47
    monitor-exit v2

    return-void

    .line 48
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 49
    iget-object v0, v1, Lc/t/m/g/i;->i:[J

    const/4 v5, 0x0

    aget-wide v6, v0, v5

    sub-long v6, v3, v6

    const-wide/16 v8, 0x384

    cmp-long v10, v6, v8

    if-gez v10, :cond_1

    .line 50
    monitor-exit v2

    return-void

    .line 52
    :cond_1
    aput-wide v3, v0, v5

    .line 53
    iget-object v0, v1, Lc/t/m/g/i;->j:[I

    aget v6, v0, v5

    const/4 v7, 0x1

    add-int/2addr v6, v7

    aput v6, v0, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p2, :cond_5

    const-string v0, "gps"

    .line 55
    :try_start_1
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_1

    .line 59
    :cond_2
    sget-boolean v0, Lc/t/m/g/l;->k:Z

    if-nez v0, :cond_3

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->isFromMockProvider()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_3

    .line 60
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    return-void

    .line 64
    :cond_3
    :try_start_3
    iget-wide v8, v1, Lc/t/m/g/i;->n:J

    sub-long v8, v3, v8

    const-wide/16 v10, 0x7d0

    const/4 v6, 0x7

    const/4 v12, 0x6

    const/4 v13, 0x5

    const/4 v14, 0x4

    const/4 v15, 0x3

    const/16 v16, 0x2

    const/16 v17, 0x8

    const/16 v0, 0x9

    cmp-long v18, v8, v10

    if-lez v18, :cond_4

    .line 65
    sget-object v8, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const-string v9, "%d,G,%d,%d,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f,-1,-1,0,-1,0"

    .line 66
    :try_start_4
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getTime()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v18

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getAltitude()D

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v19

    .line 67
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getAccuracy()F

    move-result v20

    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v20

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getSpeed()F

    move-result v21

    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v21

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getBearing()F

    move-result v22

    invoke-static/range {v22 .. v22}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v22

    new-array v0, v0, [Ljava/lang/Object;

    aput-object v3, v0, v5

    aput-object v4, v0, v7

    aput-object v10, v0, v16

    aput-object v11, v0, v15

    aput-object v18, v0, v14

    aput-object v19, v0, v13

    aput-object v20, v0, v12

    aput-object v21, v0, v6

    aput-object v22, v0, v17

    .line 68
    invoke-static {v8, v9, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_0

    .line 72
    :cond_4
    sget-object v8, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const-string v9, "%d,G,%d,%d,%.6f,%.6f,%.1f,%.1f,%.1f,%.1f,%d,%d,%.2f,%d,%.2f,%d"

    .line 73
    :try_start_5
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getTime()J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v18

    invoke-static/range {v18 .. v19}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v18

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getAltitude()D

    move-result-wide v19

    invoke-static/range {v19 .. v20}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v19

    .line 74
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getAccuracy()F

    move-result v20

    invoke-static/range {v20 .. v20}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v20

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getSpeed()F

    move-result v21

    invoke-static/range {v21 .. v21}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v21

    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getBearing()F

    move-result v22

    invoke-static/range {v22 .. v22}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v22

    const/16 v23, 0x9

    iget v0, v1, Lc/t/m/g/i;->o:I

    .line 75
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v24, 0x7

    iget v6, v1, Lc/t/m/g/i;->p:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v25, 0x1

    iget v7, v1, Lc/t/m/g/i;->s:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    const/16 v26, 0x6

    iget v12, v1, Lc/t/m/g/i;->q:I

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v27, 0x5

    iget v13, v1, Lc/t/m/g/i;->t:F

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    const/16 v28, 0x4

    iget v14, v1, Lc/t/m/g/i;->r:I

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v29, 0x3

    const/16 v15, 0xf

    new-array v15, v15, [Ljava/lang/Object;

    aput-object v3, v15, v5

    aput-object v4, v15, v25

    aput-object v10, v15, v16

    aput-object v11, v15, v29

    aput-object v18, v15, v28

    aput-object v19, v15, v27

    aput-object v20, v15, v26

    aput-object v21, v15, v24

    aput-object v22, v15, v17

    aput-object v0, v15, v23

    const/16 v0, 0xa

    aput-object v6, v15, v0

    const/16 v0, 0xb

    aput-object v7, v15, v0

    const/16 v0, 0xc

    aput-object v12, v15, v0

    const/16 v0, 0xd

    aput-object v13, v15, v0

    const/16 v0, 0xe

    aput-object v14, v15, v0

    .line 76
    invoke-static {v8, v9, v15}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 81
    :goto_0
    invoke-virtual {v1}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object v3

    const/16 v4, 0x3eb

    invoke-static {v3, v4, v5, v5, v0}, Lc/t/m/g/n4;->b(Landroid/os/Handler;IIILjava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 86
    :catchall_0
    :try_start_6
    monitor-exit v2

    return-void

    .line 87
    :cond_5
    :goto_1
    monitor-exit v2

    return-void

    :catchall_1
    move-exception v0

    .line 110
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    throw v0
.end method

.method public a(JIDDD)V
    .locals 0

    return-void
.end method

.method public a(Landroid/os/Message;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 2
    iget v0, p1, Landroid/os/Message;->what:I

    const/16 v1, 0x3ec

    packed-switch v0, :pswitch_data_0

    return-void

    :pswitch_0
    const-wide/32 v2, 0x1b7740

    .line 23
    invoke-virtual {p0, v1, v2, v3}, Lc/t/m/g/i3;->a(IJ)Z

    .line 24
    invoke-virtual {p0}, Lc/t/m/g/i;->g()V

    return-void

    .line 25
    :pswitch_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lc/t/m/g/i;->b(Ljava/lang/String;)V

    return-void

    .line 28
    :pswitch_2
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object p1

    invoke-static {p1}, Lc/t/m/g/n4;->b(Landroid/os/Handler;)V

    .line 29
    iget-object p1, p0, Lc/t/m/g/i;->j:[I

    const/4 v0, 0x0

    aget v0, p1, v0

    const/4 v1, 0x1

    aget p1, p1, v1

    add-int/2addr v0, p1

    const/4 p1, 0x3

    if-lt v0, p1, :cond_0

    .line 30
    iget-object p1, p0, Lc/t/m/g/i;->e:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/t/m/g/i;->c(Ljava/lang/String;)V

    .line 31
    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/i;->l()V

    .line 35
    invoke-virtual {p0}, Lc/t/m/g/i;->g()V

    return-void

    .line 38
    :pswitch_3
    invoke-virtual {p0}, Lc/t/m/g/i;->l()V

    .line 40
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/32 v4, 0x9c40

    sub-long/2addr v2, v4

    iput-wide v2, p0, Lc/t/m/g/i;->g:J

    const-wide/32 v2, 0x493e0

    .line 41
    invoke-virtual {p0, v1, v2, v3}, Lc/t/m/g/i3;->a(IJ)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3e9
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final b(Ljava/lang/String;)V
    .locals 6

    .line 2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 3
    iget-object v2, p0, Lc/t/m/g/i;->e:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-nez v2, :cond_0

    .line 4
    iget-object v2, p0, Lc/t/m/g/i;->e:Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lc/t/m/g/i;->i()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5
    iput-wide v0, p0, Lc/t/m/g/i;->h:J

    .line 7
    :cond_0
    iget-object v2, p0, Lc/t/m/g/i;->e:Ljava/lang/StringBuilder;

    const/16 v3, 0x24

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 10
    iget-object p1, p0, Lc/t/m/g/i;->e:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    int-to-long v2, p1

    const-wide/16 v4, 0x3c00

    cmp-long p1, v2, v4

    if-gez p1, :cond_2

    iget-wide v2, p0, Lc/t/m/g/i;->h:J

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-eqz p1, :cond_1

    iget-wide v2, p0, Lc/t/m/g/i;->h:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x927c0

    cmp-long p1, v0, v2

    if-ltz p1, :cond_1

    goto :goto_0

    :cond_1
    return-void

    .line 12
    :cond_2
    :goto_0
    iget-object p1, p0, Lc/t/m/g/i;->j:[I

    const/4 v0, 0x0

    aget v1, p1, v0

    const/4 v2, 0x1

    aget p1, p1, v2

    add-int/2addr v1, p1

    const/4 p1, 0x3

    if-lt v1, p1, :cond_3

    .line 13
    iget-object p1, p0, Lc/t/m/g/i;->e:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/t/m/g/i;->c(Ljava/lang/String;)V

    .line 14
    :cond_3
    iget-object p1, p0, Lc/t/m/g/i;->e:Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 15
    iget-object p1, p0, Lc/t/m/g/i;->j:[I

    invoke-static {p1, v0}, Ljava/util/Arrays;->fill([II)V

    return-void
.end method

.method public c()V
    .locals 3

    const/16 v0, 0x3ea

    const-wide/16 v1, 0x0

    .line 2
    invoke-virtual {p0, v0, v1, v2}, Lc/t/m/g/i3;->a(IJ)Z

    .line 3
    iget-object v0, p0, Lc/t/m/g/i;->k:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 4
    iget-object v0, p0, Lc/t/m/g/i;->l:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 5
    iget-object v0, p0, Lc/t/m/g/i;->m:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    return-void
.end method

.method public c(J)V
    .locals 3

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-gez v2, :cond_0

    move-wide p1, v0

    :cond_0
    const/16 v0, 0x3ec

    .line 6
    invoke-virtual {p0, v0, p1, p2}, Lc/t/m/g/i3;->a(IJ)Z

    return-void
.end method

.method public final c(Ljava/lang/String;)V
    .locals 6

    const-string v0, "UserTrackPro"

    const-string v1, "srcBytes.len="

    .line 7
    invoke-static {p1}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_0

    :cond_0
    :try_start_0
    const-string v2, "UTF-8"

    .line 11
    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    const/4 v2, 0x3

    .line 12
    invoke-static {p1, v2}, Lc/t/m/g/n;->a([BI)[B

    move-result-object v2

    .line 13
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 14
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length p1, p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",encBytes.len="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length p1, v2

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    :cond_1
    invoke-virtual {p0}, Lc/t/m/g/i;->k()Ljava/lang/String;

    move-result-object p1

    .line 17
    new-instance v1, Ljava/io/File;

    iget-object v3, p0, Lc/t/m/g/i;->f:Ljava/io/File;

    invoke-direct {v1, v3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 18
    invoke-static {v1, v2, p1}, Lc/t/m/g/k4;->a(Ljava/io/File;[BZ)Z

    .line 21
    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/32 v4, 0xc800

    cmp-long p1, v2, v4

    if-lez p1, :cond_2

    .line 22
    new-instance p1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "HHmmss"

    invoke-static {v4}, Lc/t/m/g/c4;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p1, v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 23
    invoke-virtual {v1, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string p1, "th_loc_task_t_consume"

    .line 25
    :try_start_1
    new-instance v1, Lc/t/m/g/i$a;

    invoke-direct {v1, p0}, Lc/t/m/g/i$a;-><init>(Lc/t/m/g/i;)V

    invoke-static {p1, v1}, Lc/t/m/g/l4;->a(Ljava/lang/String;Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p1

    .line 37
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "writeStrToFile error."

    .line 38
    invoke-static {v0, v1, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final g()V
    .locals 14

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 2
    iget-wide v2, p0, Lc/t/m/g/i;->g:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    const-string v6, "UserTrackPro"

    cmp-long v7, v2, v4

    if-gez v7, :cond_0

    .line 4
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "last upload time: < 1min"

    .line 5
    invoke-static {v6, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 8
    :cond_0
    iput-wide v0, p0, Lc/t/m/g/i;->g:J

    .line 10
    invoke-static {}, Lc/t/m/g/y4;->c()Lc/t/m/g/y4$a;

    move-result-object v2

    .line 12
    sget-boolean v3, Lc/t/m/g/l;->i:Z

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    goto :goto_0

    .line 15
    :cond_1
    sget-object v3, Lc/t/m/g/y4$a;->a:Lc/t/m/g/y4$a;

    if-ne v2, v3, :cond_2

    const/4 v4, 0x0

    goto :goto_0

    .line 17
    :cond_2
    sget-object v3, Lc/t/m/g/y4$a;->b:Lc/t/m/g/y4$a;

    if-ne v2, v3, :cond_4

    .line 18
    sget-boolean v2, Lc/t/m/g/l;->h:Z

    if-nez v2, :cond_3

    .line 19
    sget-boolean v3, Lc/t/m/g/l;->j:Z

    if-eqz v3, :cond_3

    .line 21
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v5, "LocationSDK"

    const-string v7, "log_utr_up_in_m"

    invoke-static {v5, v7, v3}, Lc/t/m/g/f5;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    sub-long v10, v0, v8

    const-wide/32 v12, 0x5265c00

    cmp-long v3, v10, v12

    if-lez v3, :cond_3

    .line 24
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v5, v7, v2}, Lc/t/m/g/f5;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 25
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 26
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "upload in mobile once today. lastUpT="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, ",curT="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    move v4, v2

    :cond_4
    :goto_0
    if-eqz v4, :cond_5

    .line 33
    new-instance v0, Lc/t/m/g/i$b;

    invoke-direct {v0, p0}, Lc/t/m/g/i$b;-><init>(Lc/t/m/g/i;)V

    const-string v1, "th_loc_task_t_consume"

    invoke-static {v1, v0}, Lc/t/m/g/l4;->a(Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_5
    return-void
.end method

.method public final h()V
    .locals 11

    .line 1
    iget-object v0, p0, Lc/t/m/g/i;->f:Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/t/m/g/i;->f:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2
    :goto_0
    invoke-static {v0}, Lc/t/m/g/b5;->c([Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_3

    .line 5
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 6
    array-length v3, v0

    const/4 v4, 0x0

    :goto_1
    if-ge v4, v3, :cond_5

    aget-object v5, v0, v4

    .line 7
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 8
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_4

    const-string v7, "utr_"

    .line 9
    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_2

    .line 13
    :cond_2
    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    sub-long v6, v1, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(J)J

    move-result-wide v6

    const-wide/32 v8, 0x4d3f6400

    cmp-long v10, v6, v8

    if-lez v10, :cond_4

    .line 14
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 15
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "del expired file:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "UserTrackPro"

    invoke-static {v7, v6}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    :cond_3
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :cond_4
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_5
    :goto_3
    return-void
.end method

.method public final i()Ljava/lang/String;
    .locals 8

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lc/t/m/g/g5;->d()Ljava/lang/String;

    move-result-object v1

    const-string v2, "[| _,]"

    const-string v3, ""

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2
    invoke-static {}, Lc/t/m/g/g5;->e()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3
    invoke-static {}, Lc/t/m/g/g5;->f()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-static {v5, v3}, Lc/t/m/g/a5;->a(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v5, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 5
    invoke-static {}, Lc/t/m/g/g5;->h()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lc/t/m/g/a5;->a(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 7
    invoke-static {}, Lc/t/m/g/g5;->b()Ljava/lang/String;

    move-result-object v2

    .line 8
    invoke-static {v2}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_0

    const-string v4, "0123456789ABCDEF"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 9
    :cond_0
    invoke-static {}, Lc/t/m/g/g5;->k()Ljava/lang/String;

    move-result-object v2

    .line 12
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "SYSTEM,"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    :try_start_0
    sget-object v5, Lc/t/m/g/l;->b:Ljava/lang/String;

    invoke-static {v5}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 16
    invoke-static {}, Lc/t/m/g/g5;->n()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    .line 18
    :cond_2
    sget-object v5, Lc/t/m/g/l;->b:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    move-object v5, v3

    .line 22
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v6, 0x2c

    .line 23
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v2, Lc/t/m/g/l;->l:Lc/t/m/g/c;

    if-nez v2, :cond_3

    move-object v2, v3

    goto :goto_1

    :cond_3
    sget-object v2, Lc/t/m/g/l;->l:Lc/t/m/g/c;

    invoke-virtual {v2}, Lc/t/m/g/c;->a()Ljava/lang/String;

    move-result-object v2

    :goto_1
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 28
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    sget-object v0, Lc/t/m/g/l;->a:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/o;->c()Ljava/lang/String;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/o;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final j()Ljava/lang/String;
    .locals 3

    .line 1
    sget-boolean v0, Lc/t/m/g/l;->k:Z

    if-eqz v0, :cond_0

    const-string v0, "https://testdatalbs.sparta.html5.qq.com/tr?utr"

    goto :goto_0

    .line 2
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lc/t/m/g/d4;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?utr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3
    :goto_0
    sget-boolean v1, Lc/t/m/g/l;->g:Z

    if-nez v1, :cond_1

    const-string v1, "https:"

    const-string v2, "http:"

    .line 4
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    :cond_1
    return-object v0
.end method

.method public final k()Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "utr_"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v1, Lc/t/m/g/g;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SHA-256"

    invoke-static {v1, v2}, Lc/t/m/g/x4;->a(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/16 v3, 0x8

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "yyyyMMdd"

    .line 2
    invoke-static {v1}, Lc/t/m/g/c4;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final l()V
    .locals 3

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lc/t/m/g/i;->h:J

    .line 2
    iget-object v0, p0, Lc/t/m/g/i;->e:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 3
    iget-object v0, p0, Lc/t/m/g/i;->j:[I

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 4
    iget-object v0, p0, Lc/t/m/g/i;->i:[J

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([JJ)V

    return-void
.end method

.method public final m()V
    .locals 15

    .line 1
    invoke-static {}, Lc/t/m/g/q3;->a()Lc/t/m/g/q3$a;

    move-result-object v0

    sget-object v1, Lc/t/m/g/q3$a;->c:Lc/t/m/g/q3$a;

    if-ne v0, v1, :cond_0

    goto/16 :goto_3

    .line 5
    :cond_0
    iget-object v0, p0, Lc/t/m/g/i;->f:Ljava/io/File;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/t/m/g/i;->f:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 6
    :goto_0
    invoke-static {v0}, Lc/t/m/g/b5;->c([Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto/16 :goto_3

    .line 9
    :cond_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 11
    invoke-static {}, Lc/t/m/g/y4;->c()Lc/t/m/g/y4$a;

    move-result-object v3

    .line 12
    invoke-virtual {p0}, Lc/t/m/g/i;->k()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 13
    :goto_1
    array-length v8, v0

    if-ge v6, v8, :cond_a

    .line 14
    aget-object v8, v0, v6

    .line 15
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    .line 16
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_9

    const-string v10, "utr_"

    .line 17
    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_9

    .line 18
    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto/16 :goto_2

    .line 22
    :cond_3
    invoke-virtual {v8}, Ljava/io/File;->lastModified()J

    move-result-wide v9

    sub-long v9, v1, v9

    invoke-static {v9, v10}, Ljava/lang/Math;->abs(J)J

    move-result-wide v9

    const-wide/32 v11, 0x4d3f6400

    const-string v13, "UserTrackPro"

    cmp-long v14, v9, v11

    if-lez v14, :cond_5

    .line 23
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v9

    if-eqz v9, :cond_4

    .line 24
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "del file:"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v13, v9}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    :cond_4
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    goto :goto_2

    .line 28
    :cond_5
    invoke-static {v8}, Lc/t/m/g/k4;->c(Ljava/io/File;)[B

    move-result-object v9

    .line 29
    array-length v10, v9

    add-int/2addr v7, v10

    .line 31
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v10

    if-eqz v10, :cond_6

    .line 32
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "upload file:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ",len="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v11, v9

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ",sum="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ",netType="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v13, v10}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    :cond_6
    array-length v10, v9

    if-nez v10, :cond_7

    .line 35
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    goto :goto_2

    :cond_7
    const/4 v10, 0x1

    .line 38
    new-array v11, v10, [Z

    aput-boolean v5, v11, v5

    .line 39
    sget-object v12, Lc/t/m/g/l;->n:Lc/t/m/g/v2;

    invoke-virtual {p0}, Lc/t/m/g/i;->j()Ljava/lang/String;

    move-result-object v13

    new-instance v14, Lc/t/m/g/i$c;

    invoke-direct {v14, p0, v8, v11}, Lc/t/m/g/i$c;-><init>(Lc/t/m/g/i;Ljava/io/File;[Z)V

    invoke-interface {v12, v13, v9, v14}, Lc/t/m/g/v2;->a(Ljava/lang/String;[BLc/t/m/g/u2;)Landroid/os/Bundle;

    .line 54
    aget-boolean v8, v11, v5

    if-ne v8, v10, :cond_8

    goto :goto_3

    .line 58
    :cond_8
    sget-object v8, Lc/t/m/g/y4$a;->b:Lc/t/m/g/y4$a;

    if-eq v3, v8, :cond_a

    const v8, 0x7d000

    if-lt v7, v8, :cond_9

    goto :goto_3

    :cond_9
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_1

    :cond_a
    :goto_3
    return-void
.end method

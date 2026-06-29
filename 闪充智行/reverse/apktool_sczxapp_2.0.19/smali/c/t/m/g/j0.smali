.class public Lc/t/m/g/j0;
.super Lc/t/m/g/i0;
.source "TML"

# interfaces
.implements Lc/t/m/g/q;


# instance fields
.field public b:I

.field public c:D

.field public d:I

.field public e:D

.field public f:[D

.field public g:Landroid/os/Bundle;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lc/t/m/g/i0;-><init>()V

    const/4 v0, 0x7

    .line 2
    new-array v0, v0, [D

    iput-object v0, p0, Lc/t/m/g/j0;->f:[D

    .line 3
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    iput-object v0, p0, Lc/t/m/g/j0;->g:Landroid/os/Bundle;

    .line 6
    invoke-virtual {p0}, Lc/t/m/g/j0;->h()V

    return-void
.end method

.method public static final a(I)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x64

    if-eq p0, v0, :cond_3

    const/16 v0, 0xc8

    if-eq p0, v0, :cond_2

    const/16 v0, 0x12c

    if-eq p0, v0, :cond_1

    const/16 v0, 0x190

    if-eq p0, v0, :cond_0

    packed-switch p0, :pswitch_data_0

    const-string p0, "not_support_type"

    return-object p0

    :pswitch_0
    const-string p0, "running"

    return-object p0

    :pswitch_1
    const-string p0, "on_bicycle"

    return-object p0

    :pswitch_2
    const-string p0, "in_vehicle"

    return-object p0

    :pswitch_3
    const-string p0, "walking"

    return-object p0

    :pswitch_4
    const-string p0, "unknown"

    return-object p0

    :cond_0
    :pswitch_5
    const-string p0, "tilting"

    return-object p0

    :cond_1
    const-string p0, "vehicle"

    return-object p0

    :cond_2
    const-string p0, "on_foot"

    return-object p0

    :cond_3
    :pswitch_6
    const-string p0, "still"

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_6
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public a()D
    .locals 4

    .line 1
    iget v0, p0, Lc/t/m/g/j0;->d:I

    if-nez v0, :cond_0

    iget-wide v0, p0, Lc/t/m/g/j0;->e:D

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v0

    return-wide v2

    :cond_0
    iget-wide v0, p0, Lc/t/m/g/j0;->e:D

    return-wide v0
.end method

.method public a([D)V
    .locals 8

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    if-nez p1, :cond_0

    const/4 p1, 0x7

    .line 2
    new-array p1, p1, [D

    .line 3
    invoke-static {p1, v2, v3}, Ljava/util/Arrays;->fill([DD)V

    .line 4
    aput-wide v0, p1, v4

    .line 6
    :cond_0
    invoke-virtual {p0, p1}, Lc/t/m/g/j0;->b([D)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 8
    invoke-static {p1, v2, v3}, Ljava/util/Arrays;->fill([DD)V

    .line 9
    aput-wide v0, p1, v4

    return-void

    .line 12
    :cond_1
    aget-wide v0, p1, v4

    aput-wide v0, p1, v4

    const/4 v0, 0x1

    .line 13
    aget-wide v4, p1, v0

    const/4 v1, 0x2

    aget-wide v6, p1, v1

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v4

    .line 14
    aput-wide v4, p1, v0

    const/4 v0, 0x3

    .line 15
    aget-wide v4, p1, v0

    aput-wide v4, p1, v1

    const/4 v1, 0x4

    .line 16
    aget-wide v4, p1, v1

    aput-wide v4, p1, v0

    const/4 v0, 0x5

    .line 17
    aget-wide v4, p1, v0

    aput-wide v4, p1, v1

    .line 18
    aput-wide v2, p1, v0

    const/4 v0, 0x6

    .line 19
    aget-wide v1, p1, v0

    aput-wide v1, p1, v0

    return-void
.end method

.method public b()I
    .locals 1

    .line 1
    iget v0, p0, Lc/t/m/g/j0;->d:I

    return v0
.end method

.method public final b([D)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 2
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    .line 3
    aget-wide v2, p1, v1

    invoke-static {v2, v3}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public c([D)V
    .locals 12

    .line 1
    invoke-virtual {p0, p1}, Lc/t/m/g/j0;->b([D)Z

    move-result v0

    const/16 v1, 0x190

    const/4 v2, 0x6

    const-wide/16 v3, 0x0

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    const/4 v7, 0x0

    if-eqz v0, :cond_6

    .line 3
    iget-object p1, p0, Lc/t/m/g/j0;->f:[D

    aget-wide v8, p1, v7

    cmpl-double p1, v8, v5

    if-eqz p1, :cond_0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v1, 0x0

    :cond_1
    iput v1, p0, Lc/t/m/g/j0;->b:I

    if-nez v1, :cond_2

    move-wide v10, v3

    goto :goto_0

    :cond_2
    move-wide v10, v5

    .line 4
    :goto_0
    iput-wide v10, p0, Lc/t/m/g/j0;->c:D

    cmpl-double p1, v8, v5

    if-eqz p1, :cond_3

    if-eqz v0, :cond_4

    :cond_3
    const/4 v2, 0x0

    .line 5
    :cond_4
    iput v2, p0, Lc/t/m/g/j0;->d:I

    if-nez v2, :cond_5

    goto :goto_1

    :cond_5
    move-wide v3, v5

    .line 6
    :goto_1
    iput-wide v3, p0, Lc/t/m/g/j0;->e:D

    return-void

    .line 9
    :cond_6
    iget-object v0, p0, Lc/t/m/g/j0;->f:[D

    array-length v8, v0

    invoke-static {p1, v7, v0, v7, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 13
    iget-object p1, p0, Lc/t/m/g/j0;->f:[D

    aget-wide v8, p1, v7

    cmpl-double v0, v8, v5

    if-eqz v0, :cond_e

    aget-wide v10, p1, v2

    cmpl-double v0, v10, v5

    if-nez v0, :cond_7

    goto :goto_6

    :cond_7
    const/4 v0, 0x1

    .line 20
    aget-wide v1, p1, v0

    const/4 v3, 0x3

    .line 21
    aget-wide v3, p1, v3

    const/4 v5, 0x4

    aget-wide v5, p1, v5

    add-double/2addr v3, v5

    const/4 v5, 0x2

    .line 22
    aget-wide v8, p1, v5

    const/4 v6, 0x5

    aget-wide v10, p1, v6

    add-double/2addr v8, v10

    cmpl-double p1, v3, v1

    if-lez p1, :cond_8

    const/16 p1, 0x12c

    move-wide v1, v3

    goto :goto_2

    :cond_8
    const/16 p1, 0x64

    :goto_2
    cmpl-double v3, v8, v1

    if-lez v3, :cond_9

    const/16 p1, 0xc8

    goto :goto_3

    :cond_9
    move-wide v8, v1

    .line 33
    :goto_3
    iput-wide v8, p0, Lc/t/m/g/j0;->c:D

    const-wide v1, 0x3fd999999999999aL    # 0.4

    cmpg-double v3, v8, v1

    if-gez v3, :cond_a

    const/4 p1, 0x0

    .line 34
    :cond_a
    iput p1, p0, Lc/t/m/g/j0;->b:I

    :goto_4
    if-gt v5, v6, :cond_c

    .line 38
    iget-object p1, p0, Lc/t/m/g/j0;->f:[D

    aget-wide v3, p1, v5

    aget-wide v8, p1, v0

    cmpl-double p1, v3, v8

    if-lez p1, :cond_b

    move v0, v5

    :cond_b
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    .line 42
    :cond_c
    iget-object p1, p0, Lc/t/m/g/j0;->f:[D

    aget-wide v3, p1, v0

    iput-wide v3, p0, Lc/t/m/g/j0;->e:D

    cmpg-double p1, v3, v1

    if-gez p1, :cond_d

    goto :goto_5

    :cond_d
    move v7, v0

    .line 43
    :goto_5
    iput v7, p0, Lc/t/m/g/j0;->d:I

    return-void

    :cond_e
    :goto_6
    cmpl-double p1, v8, v5

    if-nez p1, :cond_f

    const/4 v1, 0x0

    .line 44
    :cond_f
    iput v1, p0, Lc/t/m/g/j0;->b:I

    if-nez v1, :cond_10

    move-wide v0, v3

    goto :goto_7

    :cond_10
    move-wide v0, v5

    .line 45
    :goto_7
    iput-wide v0, p0, Lc/t/m/g/j0;->c:D

    cmpl-double p1, v8, v5

    if-nez p1, :cond_11

    const/4 v2, 0x0

    .line 46
    :cond_11
    iput v2, p0, Lc/t/m/g/j0;->d:I

    if-nez v2, :cond_12

    goto :goto_8

    :cond_12
    move-wide v3, v5

    .line 47
    :goto_8
    iput-wide v3, p0, Lc/t/m/g/j0;->e:D

    return-void
.end method

.method public d()D
    .locals 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget v0, p0, Lc/t/m/g/j0;->b:I

    if-nez v0, :cond_0

    iget-wide v0, p0, Lc/t/m/g/j0;->c:D

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v0

    return-wide v2

    :cond_0
    iget-wide v0, p0, Lc/t/m/g/j0;->c:D

    return-wide v0
.end method

.method public d([D)V
    .locals 9

    if-nez p1, :cond_0

    return-void

    .line 2
    :cond_0
    invoke-virtual {p0, p1}, Lc/t/m/g/j0;->b([D)Z

    move-result v0

    const/4 v1, 0x6

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    const/4 v4, 0x0

    if-eqz v0, :cond_2

    .line 6
    aget-wide v5, p1, v4

    cmpl-double v0, v5, v2

    if-nez v0, :cond_1

    const/4 v1, 0x0

    :cond_1
    if-nez v1, :cond_9

    goto :goto_2

    .line 9
    :cond_2
    aget-wide v5, p1, v4

    cmpl-double v0, v5, v2

    if-eqz v0, :cond_7

    aget-wide v7, p1, v1

    cmpl-double v0, v7, v2

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    const/4 v0, 0x1

    const/4 v1, 0x2

    :goto_0
    const/4 v2, 0x5

    if-gt v1, v2, :cond_5

    .line 16
    aget-wide v2, p1, v1

    aget-wide v5, p1, v0

    cmpl-double v7, v2, v5

    if-lez v7, :cond_4

    move v0, v1

    :cond_4
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 20
    :cond_5
    aget-wide v2, p1, v0

    const-wide v5, 0x3fd999999999999aL    # 0.4

    cmpg-double v1, v2, v5

    if-gez v1, :cond_6

    goto :goto_3

    :cond_6
    move v4, v0

    goto :goto_3

    :cond_7
    :goto_1
    cmpl-double v0, v5, v2

    if-nez v0, :cond_8

    const/4 v1, 0x0

    :cond_8
    if-nez v1, :cond_9

    :goto_2
    const-wide/16 v2, 0x0

    :cond_9
    move v4, v1

    .line 35
    :goto_3
    iget-object v0, p0, Lc/t/m/g/j0;->g:Landroid/os/Bundle;

    const-string v1, "ar_no_gps_type"

    invoke-virtual {v0, v1, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 36
    iget-object v0, p0, Lc/t/m/g/j0;->g:Landroid/os/Bundle;

    const-string v1, "ar_no_gps_conf"

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    .line 37
    iget-object v0, p0, Lc/t/m/g/j0;->g:Landroid/os/Bundle;

    const-string v1, "ar_no_gps_conf_arr"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putDoubleArray(Ljava/lang/String;[D)V

    return-void
.end method

.method public e()Ljava/lang/String;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget v0, p0, Lc/t/m/g/j0;->b:I

    invoke-static {v0}, Lc/t/m/g/r;->a(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public f()I
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1
    iget v0, p0, Lc/t/m/g/j0;->b:I

    return v0
.end method

.method public g()Ljava/lang/String;
    .locals 1

    .line 1
    iget v0, p0, Lc/t/m/g/j0;->d:I

    invoke-static {v0}, Lc/t/m/g/r;->a(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public h()V
    .locals 3

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lc/t/m/g/i0;->a(J)V

    .line 2
    iget-object v0, p0, Lc/t/m/g/j0;->f:[D

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([DD)V

    .line 3
    iget-object v0, p0, Lc/t/m/g/j0;->f:[D

    invoke-virtual {p0, v0}, Lc/t/m/g/j0;->c([D)V

    .line 4
    iget-object v0, p0, Lc/t/m/g/j0;->g:Landroid/os/Bundle;

    invoke-virtual {v0}, Landroid/os/Bundle;->clear()V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 10

    .line 1
    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    .line 2
    invoke-virtual {p0}, Lc/t/m/g/i0;->c()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0}, Lc/t/m/g/j0;->f()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0}, Lc/t/m/g/j0;->d()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    invoke-virtual {p0}, Lc/t/m/g/j0;->e()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0}, Lc/t/m/g/j0;->b()I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {p0}, Lc/t/m/g/j0;->a()D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-virtual {p0}, Lc/t/m/g/j0;->g()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x7

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    aput-object v1, v8, v9

    const/4 v1, 0x1

    aput-object v2, v8, v1

    const/4 v1, 0x2

    aput-object v3, v8, v1

    const/4 v1, 0x3

    aput-object v4, v8, v1

    const/4 v1, 0x4

    aput-object v5, v8, v1

    const/4 v1, 0x5

    aput-object v6, v8, v1

    const/4 v1, 0x6

    aput-object v7, v8, v1

    const-string v1, "TLBSArEvent{time=%d, type=%d, conf=%.4f, desc=%s, subType=%d, subConf=%.4f, subDesc=%s}"

    .line 3
    invoke-static {v0, v1, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

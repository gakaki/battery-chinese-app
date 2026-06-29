.class public Lc/t/m/g/c0;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/c0$a;
    }
.end annotation


# static fields
.field public static final o:Lc/t/m/g/c0;


# instance fields
.field public a:[D

.field public b:[D

.field public c:[D

.field public d:[D

.field public e:[D

.field public f:[D

.field public g:[D

.field public h:[D

.field public i:[D

.field public j:[D

.field public k:[D

.field public l:[D

.field public m:[D

.field public n:[D


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lc/t/m/g/c0;

    invoke-direct {v0}, Lc/t/m/g/c0;-><init>()V

    sput-object v0, Lc/t/m/g/c0;->o:Lc/t/m/g/c0;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x8d

    .line 28
    new-array v0, v0, [D

    iput-object v0, p0, Lc/t/m/g/c0;->a:[D

    const/16 v0, 0x8

    .line 34
    new-array v0, v0, [D

    iput-object v0, p0, Lc/t/m/g/c0;->b:[D

    const/4 v0, 0x7

    .line 39
    new-array v0, v0, [D

    iput-object v0, p0, Lc/t/m/g/c0;->c:[D

    const/16 v0, 0x24

    .line 44
    new-array v0, v0, [D

    iput-object v0, p0, Lc/t/m/g/c0;->d:[D

    const/16 v0, 0x80

    .line 49
    new-array v1, v0, [D

    iput-object v1, p0, Lc/t/m/g/c0;->e:[D

    .line 121
    new-array v1, v0, [D

    iput-object v1, p0, Lc/t/m/g/c0;->f:[D

    .line 123
    new-array v0, v0, [D

    iput-object v0, p0, Lc/t/m/g/c0;->g:[D

    const/4 v0, 0x0

    .line 269
    iput-object v0, p0, Lc/t/m/g/c0;->h:[D

    .line 270
    iput-object v0, p0, Lc/t/m/g/c0;->i:[D

    .line 271
    iput-object v0, p0, Lc/t/m/g/c0;->j:[D

    .line 272
    iput-object v0, p0, Lc/t/m/g/c0;->k:[D

    .line 273
    iput-object v0, p0, Lc/t/m/g/c0;->l:[D

    .line 274
    iput-object v0, p0, Lc/t/m/g/c0;->m:[D

    .line 275
    iput-object v0, p0, Lc/t/m/g/c0;->n:[D

    return-void
.end method

.method public static b([[D)[D
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/c0;->o:Lc/t/m/g/c0;

    invoke-virtual {v0, p0}, Lc/t/m/g/c0;->a([[D)[D

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final a([D)V
    .locals 6

    .line 223
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    int-to-double v2, v1

    const-wide v4, 0x401921fb54442d18L    # 6.283185307179586

    mul-double v2, v2, v4

    add-int/lit8 v4, v0, -0x1

    int-to-double v4, v4

    div-double/2addr v2, v4

    .line 225
    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double v2, v2, v4

    sub-double/2addr v4, v2

    aput-wide v4, p1, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final a([DID)V
    .locals 4

    .line 109
    array-length v0, p1

    sub-int/2addr v0, p2

    div-int/lit8 v0, v0, 0x2

    .line 110
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_2

    add-int v2, p2, v0

    if-ge v1, v2, :cond_1

    if-ge v1, v0, :cond_0

    goto :goto_1

    :cond_0
    sub-int v2, v1, v0

    .line 114
    aget-wide v2, p1, v2

    aput-wide v2, p1, v1

    goto :goto_2

    .line 115
    :cond_1
    :goto_1
    aput-wide p3, p1, v1

    :goto_2
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final a([DILc/t/m/g/c0$a;[DD)V
    .locals 2

    .line 42
    sget-object v0, Lc/t/m/g/c0$a;->a:Lc/t/m/g/c0$a;

    const/4 v1, 0x0

    if-ne p3, v0, :cond_0

    .line 43
    iget-object p3, p0, Lc/t/m/g/c0;->b:[D

    invoke-virtual {p0, p3, p4}, Lc/t/m/g/c0;->b([D[D)V

    .line 44
    iget-object p3, p0, Lc/t/m/g/c0;->b:[D

    array-length p4, p3

    invoke-static {p3, v1, p1, p2, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void

    .line 45
    :cond_0
    sget-object v0, Lc/t/m/g/c0$a;->b:Lc/t/m/g/c0$a;

    if-ne p3, v0, :cond_1

    .line 46
    iget-object p3, p0, Lc/t/m/g/c0;->c:[D

    invoke-virtual {p0, p3, p4, p5, p6}, Lc/t/m/g/c0;->a([D[DD)V

    .line 47
    iget-object p3, p0, Lc/t/m/g/c0;->c:[D

    array-length p4, p3

    invoke-static {p3, v1, p1, p2, p4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1
    return-void
.end method

.method public final a([D[D)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 48
    array-length v3, v2

    const-wide/16 v4, 0x0

    .line 49
    invoke-static {v1, v4, v5}, Ljava/util/Arrays;->fill([DD)V

    .line 50
    iget-object v6, v0, Lc/t/m/g/c0;->f:[D

    array-length v7, v2

    const/4 v8, 0x0

    invoke-static {v2, v8, v6, v8, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 51
    iget-object v6, v0, Lc/t/m/g/c0;->f:[D

    invoke-static {v6}, Ljava/util/Arrays;->sort([D)V

    .line 54
    rem-int/lit8 v6, v3, 0x2

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    if-nez v6, :cond_0

    .line 55
    iget-object v6, v0, Lc/t/m/g/c0;->f:[D

    div-int/lit8 v7, v3, 0x2

    add-int/lit8 v11, v7, -0x1

    aget-wide v11, v6, v11

    aget-wide v13, v6, v7

    add-double/2addr v11, v13

    div-double/2addr v11, v9

    aput-wide v11, v1, v8

    goto :goto_0

    .line 57
    :cond_0
    iget-object v6, v0, Lc/t/m/g/c0;->f:[D

    int-to-double v11, v3

    div-double/2addr v11, v9

    invoke-static {v11, v12}, Ljava/lang/Math;->floor(D)D

    move-result-wide v11

    double-to-int v7, v11

    aget-wide v11, v6, v7

    aput-wide v11, v1, v8

    .line 60
    :goto_0
    iget-object v6, v0, Lc/t/m/g/c0;->f:[D

    aget-wide v11, v6, v8

    const/4 v7, 0x1

    sub-int/2addr v3, v7

    aget-wide v13, v6, v3

    add-double/2addr v11, v13

    div-double/2addr v11, v9

    aput-wide v11, v1, v7

    .line 62
    invoke-static {v2}, Lc/t/m/g/w4;->b([D)D

    move-result-wide v6

    .line 63
    sget v9, Lc/t/m/g/t;->c:I

    int-to-double v9, v9

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    div-double/2addr v11, v9

    .line 67
    iget-object v9, v0, Lc/t/m/g/c0;->g:[D

    invoke-static {v9, v4, v5}, Ljava/util/Arrays;->fill([DD)V

    move-wide v13, v4

    const/4 v9, 0x0

    const/4 v10, 0x0

    .line 68
    :goto_1
    array-length v15, v2

    if-ge v9, v15, :cond_2

    .line 69
    aget-wide v15, v2, v9

    cmpl-double v17, v15, v6

    if-lez v17, :cond_1

    .line 70
    iget-object v4, v0, Lc/t/m/g/c0;->g:[D

    add-int/lit8 v5, v10, 0x1

    aput-wide v15, v4, v10

    .line 71
    aget-wide v15, v2, v9

    add-double/2addr v13, v15

    move v10, v5

    :cond_1
    add-int/lit8 v9, v9, 0x1

    const-wide/16 v4, 0x0

    goto :goto_1

    :cond_2
    if-eqz v10, :cond_3

    int-to-double v4, v10

    div-double/2addr v13, v4

    .line 77
    :cond_3
    iget-object v4, v0, Lc/t/m/g/c0;->g:[D

    invoke-virtual {v0, v4, v10, v13, v14}, Lc/t/m/g/c0;->a([DID)V

    .line 78
    iget-object v4, v0, Lc/t/m/g/c0;->g:[D

    array-length v5, v4

    sub-int/2addr v5, v10

    const/4 v9, 0x2

    div-int/2addr v5, v9

    .line 79
    iget-object v13, v0, Lc/t/m/g/c0;->b:[D

    add-int v14, v5, v10

    invoke-virtual {v0, v13, v4, v5, v14}, Lc/t/m/g/c0;->a([D[DII)V

    int-to-double v4, v10

    .line 80
    aput-wide v4, v1, v9

    .line 81
    iget-object v4, v0, Lc/t/m/g/c0;->b:[D

    array-length v5, v4

    const/4 v10, 0x3

    invoke-static {v4, v8, v1, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 82
    iget-object v4, v0, Lc/t/m/g/c0;->c:[D

    iget-object v5, v0, Lc/t/m/g/c0;->g:[D

    invoke-virtual {v0, v4, v5, v11, v12}, Lc/t/m/g/c0;->a([D[DD)V

    .line 83
    iget-object v4, v0, Lc/t/m/g/c0;->c:[D

    array-length v5, v4

    const/16 v10, 0xb

    invoke-static {v4, v8, v1, v10, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 88
    iget-object v4, v0, Lc/t/m/g/c0;->g:[D

    const-wide/16 v13, 0x0

    invoke-static {v4, v13, v14}, Ljava/util/Arrays;->fill([DD)V

    move-wide v4, v13

    const/4 v10, 0x0

    const/4 v13, 0x0

    .line 89
    :goto_2
    array-length v14, v2

    if-ge v10, v14, :cond_5

    .line 90
    aget-wide v14, v2, v10

    cmpg-double v16, v14, v6

    if-gez v16, :cond_4

    const/16 v16, 0x2

    .line 91
    iget-object v9, v0, Lc/t/m/g/c0;->g:[D

    add-int/lit8 v17, v13, 0x1

    aput-wide v14, v9, v13

    .line 92
    aget-wide v13, v2, v10

    add-double/2addr v4, v13

    move/from16 v13, v17

    goto :goto_3

    :cond_4
    const/16 v16, 0x2

    :goto_3
    add-int/lit8 v10, v10, 0x1

    const/4 v9, 0x2

    goto :goto_2

    :cond_5
    const/16 v16, 0x2

    if-eqz v13, :cond_6

    int-to-double v9, v13

    div-double/2addr v4, v9

    .line 98
    :cond_6
    iget-object v2, v0, Lc/t/m/g/c0;->g:[D

    invoke-virtual {v0, v2, v13, v4, v5}, Lc/t/m/g/c0;->a([DID)V

    .line 99
    iget-object v2, v0, Lc/t/m/g/c0;->g:[D

    array-length v4, v2

    sub-int/2addr v4, v13

    div-int/lit8 v4, v4, 0x2

    .line 100
    iget-object v5, v0, Lc/t/m/g/c0;->b:[D

    add-int v9, v4, v13

    invoke-virtual {v0, v5, v2, v4, v9}, Lc/t/m/g/c0;->a([D[DII)V

    int-to-double v4, v13

    const/16 v2, 0x12

    .line 101
    aput-wide v4, v1, v2

    .line 102
    iget-object v2, v0, Lc/t/m/g/c0;->b:[D

    array-length v4, v2

    const/16 v5, 0x13

    invoke-static {v2, v8, v1, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 103
    iget-object v2, v0, Lc/t/m/g/c0;->c:[D

    iget-object v4, v0, Lc/t/m/g/c0;->g:[D

    invoke-virtual {v0, v2, v4, v11, v12}, Lc/t/m/g/c0;->a([D[DD)V

    .line 104
    iget-object v2, v0, Lc/t/m/g/c0;->c:[D

    array-length v4, v2

    const/16 v5, 0x1b

    invoke-static {v2, v8, v1, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 106
    iget-object v2, v0, Lc/t/m/g/c0;->f:[D

    aget-wide v3, v2, v3

    sub-double/2addr v3, v6

    const/16 v5, 0x22

    aput-wide v3, v1, v5

    .line 108
    aget-wide v3, v2, v8

    sub-double/2addr v6, v3

    const/16 v2, 0x23

    aput-wide v6, v1, v2

    return-void
.end method

.method public a([D[DD)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 155
    array-length v3, v2

    .line 156
    div-int/lit8 v4, v3, 0x2

    add-int/lit8 v5, v4, 0x1

    .line 157
    iget-object v6, v0, Lc/t/m/g/c0;->h:[D

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    const/4 v9, 0x0

    if-eqz v6, :cond_0

    array-length v6, v6

    if-eq v6, v3, :cond_1

    .line 158
    :cond_0
    new-array v6, v3, [D

    iput-object v6, v0, Lc/t/m/g/c0;->h:[D

    .line 159
    new-array v6, v3, [D

    iput-object v6, v0, Lc/t/m/g/c0;->i:[D

    .line 160
    new-array v6, v3, [D

    iput-object v6, v0, Lc/t/m/g/c0;->j:[D

    .line 161
    new-array v10, v5, [D

    iput-object v10, v0, Lc/t/m/g/c0;->k:[D

    .line 162
    new-array v10, v5, [D

    iput-object v10, v0, Lc/t/m/g/c0;->l:[D

    .line 163
    new-array v10, v5, [D

    iput-object v10, v0, Lc/t/m/g/c0;->m:[D

    .line 164
    new-array v10, v5, [D

    iput-object v10, v0, Lc/t/m/g/c0;->n:[D

    .line 165
    invoke-virtual {v0, v6}, Lc/t/m/g/c0;->a([D)V

    const/4 v6, 0x0

    .line 166
    :goto_0
    iget-object v10, v0, Lc/t/m/g/c0;->l:[D

    array-length v11, v10

    if-ge v6, v11, :cond_1

    int-to-double v11, v6

    const-wide/high16 v13, 0x3ff0000000000000L    # 1.0

    div-double v13, v13, p3

    mul-double v11, v11, v13

    div-double/2addr v11, v7

    int-to-double v13, v4

    div-double/2addr v11, v13

    .line 167
    aput-wide v11, v10, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    const-wide/16 v10, 0x0

    .line 170
    invoke-static {v1, v10, v11}, Ljava/util/Arrays;->fill([DD)V

    .line 171
    iget-object v4, v0, Lc/t/m/g/c0;->h:[D

    invoke-static {v2, v9, v4, v9, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 172
    iget-object v2, v0, Lc/t/m/g/c0;->i:[D

    invoke-static {v2, v10, v11}, Ljava/util/Arrays;->fill([DD)V

    .line 173
    iget-object v2, v0, Lc/t/m/g/c0;->h:[D

    invoke-static {v2}, Lc/t/m/g/w4;->b([D)D

    move-result-wide v2

    .line 174
    iget-object v4, v0, Lc/t/m/g/c0;->h:[D

    invoke-static {v4, v4, v2, v3}, Lc/t/m/g/w4;->a([D[DD)V

    const/4 v2, 0x0

    .line 176
    :goto_1
    iget-object v3, v0, Lc/t/m/g/c0;->h:[D

    array-length v4, v3

    if-ge v2, v4, :cond_2

    .line 177
    aget-wide v12, v3, v2

    iget-object v4, v0, Lc/t/m/g/c0;->j:[D

    aget-wide v14, v4, v2

    mul-double v12, v12, v14

    aput-wide v12, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 179
    :cond_2
    iget-object v2, v0, Lc/t/m/g/c0;->i:[D

    invoke-static {v3, v2}, Lc/t/m/g/j4;->a([D[D)V

    .line 185
    iget-object v2, v0, Lc/t/m/g/c0;->m:[D

    invoke-static {v2, v10, v11}, Ljava/util/Arrays;->fill([DD)V

    const-wide v2, -0x10000000000001L

    move-wide v12, v10

    move-wide v14, v12

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v5, :cond_4

    .line 187
    iget-object v6, v0, Lc/t/m/g/c0;->k:[D

    move-wide/from16 v16, v7

    iget-object v7, v0, Lc/t/m/g/c0;->h:[D

    aget-wide v18, v7, v4

    mul-double v18, v18, v18

    iget-object v7, v0, Lc/t/m/g/c0;->i:[D

    aget-wide v20, v7, v4

    mul-double v20, v20, v20

    add-double v18, v18, v20

    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Math;->abs(D)D

    move-result-wide v7

    mul-double v7, v7, v16

    move-wide/from16 p3, v10

    const/16 v18, 0x0

    int-to-double v9, v5

    div-double/2addr v7, v9

    aput-wide v7, v6, v4

    .line 188
    iget-object v6, v0, Lc/t/m/g/c0;->k:[D

    aget-wide v7, v6, v4

    cmpl-double v6, v2, v7

    if-lez v6, :cond_3

    goto :goto_3

    :cond_3
    move-wide v2, v7

    :goto_3
    add-double/2addr v12, v7

    mul-double v7, v7, v7

    mul-double v7, v7, v7

    add-double/2addr v14, v7

    .line 194
    iget-object v6, v0, Lc/t/m/g/c0;->m:[D

    aput-wide v7, v6, v4

    add-int/lit8 v4, v4, 0x1

    move-wide/from16 v10, p3

    move-wide/from16 v7, v16

    const/4 v9, 0x0

    goto :goto_2

    :cond_4
    move-wide/from16 p3, v10

    const/16 v18, 0x0

    .line 196
    iget-object v4, v0, Lc/t/m/g/c0;->k:[D

    array-length v4, v4

    int-to-double v6, v4

    div-double v6, v12, v6

    move-wide/from16 v8, p3

    move-wide v10, v8

    const/4 v4, 0x0

    :goto_4
    if-ge v4, v5, :cond_8

    .line 202
    iget-object v1, v0, Lc/t/m/g/c0;->m:[D

    cmpl-double v16, v14, p3

    if-nez v16, :cond_5

    move-wide/from16 v16, p3

    goto :goto_5

    :cond_5
    aget-wide v16, v1, v4

    div-double v16, v16, v14

    :goto_5
    aput-wide v16, v1, v4

    .line 203
    iget-object v1, v0, Lc/t/m/g/c0;->l:[D

    aget-wide v19, v1, v4

    mul-double v16, v16, v19

    add-double v8, v8, v16

    cmpl-double v1, v12, p3

    if-nez v1, :cond_6

    move-wide/from16 v16, p3

    goto :goto_6

    .line 205
    :cond_6
    iget-object v1, v0, Lc/t/m/g/c0;->k:[D

    aget-wide v16, v1, v4

    div-double v16, v16, v12

    :goto_6
    cmpl-double v1, v16, p3

    if-nez v1, :cond_7

    const-wide v16, 0x3e7ad7f29abcaf48L    # 1.0E-7

    .line 207
    :cond_7
    invoke-static/range {v16 .. v17}, Ljava/lang/Math;->log(D)D

    move-result-wide v19

    mul-double v16, v16, v19

    sub-double v10, v10, v16

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v1, p1

    goto :goto_4

    .line 210
    :cond_8
    iget-object v1, v0, Lc/t/m/g/c0;->n:[D

    iget-object v4, v0, Lc/t/m/g/c0;->k:[D

    iget-object v5, v0, Lc/t/m/g/c0;->l:[D

    invoke-static {v1, v4, v5}, Lc/t/m/g/w4;->a([D[D[D)V

    .line 211
    iget-object v1, v0, Lc/t/m/g/c0;->n:[D

    invoke-static {v1}, Lc/t/m/g/w4;->b([D)D

    move-result-wide v4

    .line 212
    iget-object v1, v0, Lc/t/m/g/c0;->n:[D

    invoke-static {v1, v4, v5}, Lc/t/m/g/w4;->a([DD)D

    move-result-wide v12

    cmpl-double v1, v12, p3

    if-nez v1, :cond_9

    move-wide/from16 v12, p3

    goto :goto_7

    :cond_9
    div-double v12, v4, v12

    .line 214
    :goto_7
    iget-object v1, v0, Lc/t/m/g/c0;->k:[D

    invoke-static {v1, v6, v7}, Lc/t/m/g/w4;->a([DD)D

    move-result-wide v14

    .line 216
    aput-wide v8, p1, v18

    cmpl-double v1, v14, p3

    if-nez v1, :cond_a

    move-wide/from16 v8, p3

    goto :goto_8

    :cond_a
    div-double v8, v6, v14

    :goto_8
    const/4 v1, 0x1

    .line 217
    aput-wide v8, p1, v1

    const/4 v1, 0x2

    .line 218
    aput-wide v6, p1, v1

    const/4 v1, 0x3

    .line 219
    aput-wide v2, p1, v1

    const/4 v1, 0x4

    .line 220
    aput-wide v4, p1, v1

    const/4 v1, 0x5

    .line 221
    aput-wide v12, p1, v1

    const/4 v1, 0x6

    .line 222
    aput-wide v10, p1, v1

    return-void
.end method

.method public a([D[DII)V
    .locals 29

    move-object/from16 v0, p1

    move/from16 v1, p3

    move/from16 v2, p4

    const-wide/16 v3, 0x0

    .line 116
    invoke-static {v0, v3, v4}, Ljava/util/Arrays;->fill([DD)V

    sub-int v5, v2, v1

    move v6, v1

    move-wide v7, v3

    :goto_0
    if-ge v6, v2, :cond_0

    .line 120
    aget-wide v9, p2, v6

    add-double/2addr v7, v9

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_0
    int-to-double v5, v5

    div-double/2addr v7, v5

    const v9, 0x7fffffff

    const-wide v11, -0x10000000000001L

    const-wide v13, 0x7fefffffffffffffL    # Double.MAX_VALUE

    const/high16 v15, -0x80000000

    move-wide/from16 v16, v3

    move-wide/from16 v18, v16

    move-wide/from16 v21, v18

    const/4 v4, 0x0

    const v10, 0x7fffffff

    const/16 v20, 0x0

    move v3, v1

    :goto_1
    if-ge v3, v2, :cond_5

    .line 127
    aget-wide v23, p2, v3

    sub-double v25, v23, v7

    sub-double v27, v23, v7

    mul-double v25, v25, v27

    add-double v18, v18, v25

    cmpg-double v25, v11, v23

    if-gez v25, :cond_1

    move-wide/from16 v11, v23

    :cond_1
    cmpl-double v25, v13, v23

    if-lez v25, :cond_2

    move-wide/from16 v13, v23

    :cond_2
    sub-double v23, v23, v7

    .line 130
    invoke-static/range {v23 .. v24}, Ljava/lang/Math;->signum(D)D

    move-result-wide v23

    if-le v3, v1, :cond_4

    cmpl-double v25, v23, v16

    if-eqz v25, :cond_4

    cmpl-double v25, v23, v21

    if-eqz v25, :cond_4

    if-ne v10, v9, :cond_3

    move v10, v3

    :cond_3
    add-int/lit8 v4, v4, 0x1

    move v15, v3

    :cond_4
    add-int/lit8 v3, v3, 0x1

    move-wide/from16 v21, v23

    goto :goto_1

    :cond_5
    div-double v18, v18, v5

    .line 140
    invoke-static/range {v18 .. v19}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    cmpl-double v3, v1, v16

    if-eqz v3, :cond_6

    div-double v5, v7, v1

    goto :goto_2

    :cond_6
    move-wide/from16 v5, v16

    :goto_2
    const/4 v3, 0x1

    if-le v4, v3, :cond_7

    sub-int/2addr v15, v10

    int-to-double v9, v15

    move-wide/from16 p2, v1

    int-to-double v0, v4

    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v0, v15

    div-double v0, v9, v0

    move-wide/from16 v16, v0

    goto :goto_3

    :cond_7
    move-wide/from16 p2, v1

    .line 147
    :goto_3
    aput-wide v7, p1, v20

    .line 148
    aput-wide p2, p1, v3

    const/4 v0, 0x2

    .line 149
    aput-wide v5, p1, v0

    const/4 v0, 0x3

    .line 150
    aput-wide v11, p1, v0

    const/4 v0, 0x4

    .line 151
    aput-wide v13, p1, v0

    sub-double/2addr v11, v13

    const/4 v0, 0x5

    .line 152
    aput-wide v11, p1, v0

    int-to-double v0, v4

    const/4 v2, 0x6

    .line 153
    aput-wide v0, p1, v2

    const/4 v0, 0x7

    .line 154
    aput-wide v16, p1, v0

    return-void
.end method

.method public final declared-synchronized a([[D)[D
    .locals 11

    monitor-enter p0

    .line 1
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/c0;->a:[D

    const-wide/16 v2, 0x0

    invoke-static {v0, v2, v3}, Ljava/util/Arrays;->fill([DD)V

    const/4 v0, 0x3

    .line 2
    aget-object v5, p1, v0

    const/4 v0, 0x4

    .line 3
    aget-object v0, p1, v0

    const/4 v2, 0x5

    .line 4
    aget-object v2, p1, v2

    const/4 v8, 0x0

    const/4 v3, 0x0

    .line 5
    :goto_0
    array-length v4, v2

    if-ge v3, v4, :cond_0

    .line 6
    iget-object v4, p0, Lc/t/m/g/c0;->e:[D

    aget-wide v6, v2, v3

    aget-wide v9, v2, v8

    sub-double/2addr v6, v9

    aput-wide v6, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 8
    :cond_0
    sget v2, Lc/t/m/g/t;->c:I

    int-to-double v2, v2

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    div-double/2addr v6, v2

    .line 10
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->a:Lc/t/m/g/c0$a;

    const/4 v3, 0x0

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 12
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->b:Lc/t/m/g/c0$a;

    const/16 v3, 0x8

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    move-object v9, v5

    .line 14
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->a:Lc/t/m/g/c0$a;

    const/16 v3, 0xf

    move-object v1, p0

    move-object v5, v0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 16
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->b:Lc/t/m/g/c0$a;

    const/16 v3, 0x17

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 18
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->a:Lc/t/m/g/c0$a;

    iget-object v5, p0, Lc/t/m/g/c0;->e:[D

    const/16 v3, 0x1e

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 20
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->b:Lc/t/m/g/c0$a;

    iget-object v5, p0, Lc/t/m/g/c0;->e:[D

    const/16 v3, 0x26

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 22
    iget-object v0, p0, Lc/t/m/g/c0;->d:[D

    invoke-virtual {p0, v0, v9}, Lc/t/m/g/c0;->a([D[D)V

    .line 23
    iget-object v0, p0, Lc/t/m/g/c0;->d:[D

    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    array-length v3, v0

    const/16 v4, 0x2d

    invoke-static {v0, v8, v2, v4, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 26
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->a:Lc/t/m/g/c0$a;

    const/4 v0, 0x6

    aget-object v5, p1, v0

    const/16 v3, 0x51

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 28
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->b:Lc/t/m/g/c0$a;

    aget-object v5, p1, v0

    const/16 v3, 0x59

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 30
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->a:Lc/t/m/g/c0$a;

    const/4 v0, 0x7

    aget-object v5, p1, v0

    const/16 v3, 0x60

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 32
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->b:Lc/t/m/g/c0$a;

    aget-object v5, p1, v0

    const/16 v3, 0x68

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 34
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->a:Lc/t/m/g/c0$a;

    const/16 v0, 0x8

    aget-object v5, p1, v0

    const/16 v3, 0x6f

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 36
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->b:Lc/t/m/g/c0$a;

    aget-object v5, p1, v0

    const/16 v3, 0x77

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 38
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->a:Lc/t/m/g/c0$a;

    const/16 v0, 0x9

    aget-object v5, p1, v0

    const/16 v3, 0x7e

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 40
    iget-object v2, p0, Lc/t/m/g/c0;->a:[D

    sget-object v4, Lc/t/m/g/c0$a;->b:Lc/t/m/g/c0$a;

    aget-object v5, p1, v0

    const/16 v3, 0x86

    move-object v1, p0

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/c0;->a([DILc/t/m/g/c0$a;[DD)V

    .line 41
    iget-object v0, p0, Lc/t/m/g/c0;->a:[D
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public final b([D[D)V
    .locals 2

    .line 2
    array-length v0, p2

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v1, v0}, Lc/t/m/g/c0;->a([D[DII)V

    return-void
.end method

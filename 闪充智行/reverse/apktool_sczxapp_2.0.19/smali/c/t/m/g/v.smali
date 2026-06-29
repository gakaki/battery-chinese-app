.class public Lc/t/m/g/v;
.super Ljava/lang/Object;
.source "TML"


# instance fields
.field public a:Lc/t/m/g/w;

.field public b:Lc/t/m/g/b0;

.field public c:Lc/t/m/g/a0;

.field public volatile d:D

.field public volatile e:J

.field public f:Lc/t/m/g/a3;

.field public g:Lc/t/m/g/a3;

.field public h:Lc/t/m/g/a3;

.field public i:Lc/t/m/g/a3;

.field public j:Lc/t/m/g/a3;

.field public k:Lc/t/m/g/a3;

.field public l:D

.field public m:[D

.field public n:Z

.field public o:Z

.field public p:[D


# direct methods
.method public constructor <init>()V
    .locals 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 2
    iput-wide v0, p0, Lc/t/m/g/v;->d:D

    const-wide/16 v0, 0x0

    .line 3
    iput-wide v0, p0, Lc/t/m/g/v;->e:J

    const/4 v0, 0x7

    .line 14
    new-array v0, v0, [D

    iput-object v0, p0, Lc/t/m/g/v;->m:[D

    const/4 v0, 0x1

    .line 92
    iput-boolean v0, p0, Lc/t/m/g/v;->n:Z

    .line 93
    iput-boolean v0, p0, Lc/t/m/g/v;->o:Z

    const/4 v1, 0x3

    .line 185
    new-array v1, v1, [D

    iput-object v1, p0, Lc/t/m/g/v;->p:[D

    .line 186
    new-instance v1, Lc/t/m/g/b0;

    invoke-direct {v1}, Lc/t/m/g/b0;-><init>()V

    iput-object v1, p0, Lc/t/m/g/v;->b:Lc/t/m/g/b0;

    .line 187
    new-instance v1, Lc/t/m/g/y;

    invoke-direct {v1}, Lc/t/m/g/y;-><init>()V

    iput-object v1, p0, Lc/t/m/g/v;->a:Lc/t/m/g/w;

    .line 188
    new-instance v1, Lc/t/m/g/a0;

    const/16 v2, 0xf

    invoke-direct {v1, v2}, Lc/t/m/g/a0;-><init>(I)V

    iput-object v1, p0, Lc/t/m/g/v;->c:Lc/t/m/g/a0;

    .line 190
    sget v1, Lc/t/m/g/t;->a:I

    int-to-double v2, v1

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    div-double/2addr v4, v2

    iput-wide v4, p0, Lc/t/m/g/v;->l:D

    .line 191
    new-instance v2, Lc/t/m/g/a3;

    invoke-direct {v2, v1, v1}, Lc/t/m/g/a3;-><init>(II)V

    iput-object v2, p0, Lc/t/m/g/v;->f:Lc/t/m/g/a3;

    .line 192
    sget-object v1, Lc/t/m/g/t;->e:[[D

    invoke-static {v2, v1}, Lc/t/m/g/b3;->a(Lc/t/m/g/a3;[[D)V

    .line 194
    new-instance v1, Lc/t/m/g/a3;

    sget v2, Lc/t/m/g/t;->a:I

    invoke-direct {v1, v2, v0}, Lc/t/m/g/a3;-><init>(II)V

    iput-object v1, p0, Lc/t/m/g/v;->g:Lc/t/m/g/a3;

    .line 195
    new-instance v1, Lc/t/m/g/a3;

    sget v2, Lc/t/m/g/t;->a:I

    invoke-direct {v1, v2, v0}, Lc/t/m/g/a3;-><init>(II)V

    iput-object v1, p0, Lc/t/m/g/v;->k:Lc/t/m/g/a3;

    .line 196
    new-instance v1, Lc/t/m/g/a3;

    sget v2, Lc/t/m/g/t;->a:I

    invoke-direct {v1, v2, v0}, Lc/t/m/g/a3;-><init>(II)V

    iput-object v1, p0, Lc/t/m/g/v;->h:Lc/t/m/g/a3;

    .line 197
    new-instance v1, Lc/t/m/g/a3;

    sget v2, Lc/t/m/g/t;->a:I

    invoke-direct {v1, v2, v0}, Lc/t/m/g/a3;-><init>(II)V

    iput-object v1, p0, Lc/t/m/g/v;->i:Lc/t/m/g/a3;

    .line 198
    new-instance v1, Lc/t/m/g/a3;

    sget v2, Lc/t/m/g/t;->a:I

    invoke-direct {v1, v2, v0}, Lc/t/m/g/a3;-><init>(II)V

    iput-object v1, p0, Lc/t/m/g/v;->j:Lc/t/m/g/a3;

    .line 199
    iget-object v0, p0, Lc/t/m/g/v;->g:Lc/t/m/g/a3;

    iget-wide v1, p0, Lc/t/m/g/v;->l:D

    invoke-virtual {v0, v1, v2}, Lc/t/m/g/a3;->a(D)V

    .line 200
    iget-object v0, p0, Lc/t/m/g/v;->h:Lc/t/m/g/a3;

    iget-wide v1, p0, Lc/t/m/g/v;->l:D

    invoke-virtual {v0, v1, v2}, Lc/t/m/g/a3;->a(D)V

    .line 201
    iget-object v0, p0, Lc/t/m/g/v;->i:Lc/t/m/g/a3;

    iget-wide v1, p0, Lc/t/m/g/v;->l:D

    invoke-virtual {v0, v1, v2}, Lc/t/m/g/a3;->a(D)V

    .line 202
    iget-object v0, p0, Lc/t/m/g/v;->j:Lc/t/m/g/a3;

    iget-wide v1, p0, Lc/t/m/g/v;->l:D

    invoke-virtual {v0, v1, v2}, Lc/t/m/g/a3;->a(D)V

    .line 204
    invoke-virtual {p0}, Lc/t/m/g/v;->c()V

    return-void
.end method


# virtual methods
.method public a(JD)V
    .locals 1

    .line 1
    iput-wide p1, p0, Lc/t/m/g/v;->e:J

    .line 2
    iput-wide p3, p0, Lc/t/m/g/v;->d:D

    .line 3
    iget-object v0, p0, Lc/t/m/g/v;->c:Lc/t/m/g/a0;

    invoke-virtual {v0, p1, p2, p3, p4}, Lc/t/m/g/a0;->a(JD)V

    return-void
.end method

.method public final a(Lc/t/m/g/a3;)V
    .locals 6

    const-wide/16 v0, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 82
    :goto_0
    invoke-virtual {p1}, Lc/t/m/g/a3;->d()I

    move-result v4

    if-ge v3, v4, :cond_0

    .line 83
    invoke-virtual {p1, v3, v2}, Lc/t/m/g/a3;->a(II)D

    move-result-wide v4

    add-double/2addr v0, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    div-double/2addr v2, v0

    .line 85
    invoke-virtual {p1, v2, v3}, Lc/t/m/g/a3;->b(D)Lc/t/m/g/a3;

    return-void
.end method

.method public final a(Lc/t/m/g/a3;D)V
    .locals 2

    const/4 v0, 0x0

    .line 86
    invoke-virtual {p1, v0, v0}, Lc/t/m/g/a3;->a(II)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_1

    .line 87
    invoke-virtual {p1}, Lc/t/m/g/a3;->d()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p1}, Lc/t/m/g/a3;->c()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {p1, v0, v1}, Lc/t/m/g/a3;->a(II)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    return-void

    .line 88
    :cond_1
    :goto_0
    invoke-virtual {p1, p2, p3}, Lc/t/m/g/a3;->a(D)V

    return-void
.end method

.method public final a([DLc/t/m/g/a3;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 80
    :goto_0
    invoke-virtual {p2}, Lc/t/m/g/a3;->d()I

    move-result v2

    if-ge v1, v2, :cond_0

    add-int/lit8 v2, v1, 0x1

    .line 81
    invoke-virtual {p2, v1, v0}, Lc/t/m/g/a3;->a(II)D

    move-result-wide v3

    aput-wide v3, p1, v2

    move v1, v2

    goto :goto_0

    :cond_0
    return-void
.end method

.method public final a()[D
    .locals 20

    move-object/from16 v0, p0

    .line 32
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    .line 34
    iget-wide v3, v0, Lc/t/m/g/v;->e:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x1388

    const/4 v5, 0x1

    const/4 v6, 0x0

    cmp-long v7, v1, v3

    if-gtz v7, :cond_0

    iget-wide v1, v0, Lc/t/m/g/v;->d:D

    const-wide/high16 v3, 0x4004000000000000L    # 2.5

    cmpl-double v7, v1, v3

    if-lez v7, :cond_0

    iget-wide v1, v0, Lc/t/m/g/v;->d:D

    const-wide v3, 0x408f400000000000L    # 1000.0

    cmpg-double v7, v1, v3

    if-gez v7, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 35
    :goto_0
    iget-wide v2, v0, Lc/t/m/g/v;->d:D

    const-wide/16 v7, 0x0

    cmpl-double v4, v2, v7

    if-nez v4, :cond_1

    const-wide v2, 0x3ee4f8b588e368f1L    # 1.0E-5

    goto :goto_1

    :cond_1
    iget-wide v2, v0, Lc/t/m/g/v;->d:D

    .line 37
    :goto_1
    iget-object v4, v0, Lc/t/m/g/v;->f:Lc/t/m/g/a3;

    iget-wide v7, v0, Lc/t/m/g/v;->l:D

    invoke-virtual {v0, v4, v7, v8}, Lc/t/m/g/v;->a(Lc/t/m/g/a3;D)V

    .line 38
    iget-object v4, v0, Lc/t/m/g/v;->g:Lc/t/m/g/a3;

    iget-wide v7, v0, Lc/t/m/g/v;->l:D

    invoke-virtual {v0, v4, v7, v8}, Lc/t/m/g/v;->a(Lc/t/m/g/a3;D)V

    .line 39
    iget-object v4, v0, Lc/t/m/g/v;->h:Lc/t/m/g/a3;

    iget-wide v7, v0, Lc/t/m/g/v;->l:D

    invoke-virtual {v0, v4, v7, v8}, Lc/t/m/g/v;->a(Lc/t/m/g/a3;D)V

    .line 40
    iget-object v4, v0, Lc/t/m/g/v;->i:Lc/t/m/g/a3;

    iget-wide v7, v0, Lc/t/m/g/v;->l:D

    invoke-virtual {v0, v4, v7, v8}, Lc/t/m/g/v;->a(Lc/t/m/g/a3;D)V

    .line 41
    iget-object v4, v0, Lc/t/m/g/v;->j:Lc/t/m/g/a3;

    iget-wide v7, v0, Lc/t/m/g/v;->l:D

    invoke-virtual {v0, v4, v7, v8}, Lc/t/m/g/v;->a(Lc/t/m/g/a3;D)V

    .line 42
    iget-object v4, v0, Lc/t/m/g/v;->p:[D

    iget-wide v7, v0, Lc/t/m/g/v;->l:D

    invoke-static {v4, v7, v8}, Ljava/util/Arrays;->fill([DD)V

    .line 45
    iget-object v4, v0, Lc/t/m/g/v;->h:Lc/t/m/g/a3;

    invoke-virtual {v0, v4}, Lc/t/m/g/v;->a(Lc/t/m/g/a3;)V

    .line 48
    iget-object v4, v0, Lc/t/m/g/v;->k:Lc/t/m/g/a3;

    iget-object v7, v0, Lc/t/m/g/v;->f:Lc/t/m/g/a3;

    iget-object v8, v0, Lc/t/m/g/v;->g:Lc/t/m/g/a3;

    invoke-static {v4, v7, v8}, Lc/t/m/g/b3;->b(Lc/t/m/g/a3;Lc/t/m/g/a3;Lc/t/m/g/a3;)V

    .line 49
    iget-object v4, v0, Lc/t/m/g/v;->g:Lc/t/m/g/a3;

    iget-object v7, v0, Lc/t/m/g/v;->k:Lc/t/m/g/a3;

    iget-object v8, v0, Lc/t/m/g/v;->h:Lc/t/m/g/a3;

    invoke-static {v4, v7, v8}, Lc/t/m/g/b3;->a(Lc/t/m/g/a3;Lc/t/m/g/a3;Lc/t/m/g/a3;)V

    .line 51
    iget-object v4, v0, Lc/t/m/g/v;->g:Lc/t/m/g/a3;

    invoke-virtual {v0, v4}, Lc/t/m/g/v;->a(Lc/t/m/g/a3;)V

    .line 54
    iget-object v4, v0, Lc/t/m/g/v;->k:Lc/t/m/g/a3;

    iget-object v7, v0, Lc/t/m/g/v;->f:Lc/t/m/g/a3;

    iget-object v8, v0, Lc/t/m/g/v;->i:Lc/t/m/g/a3;

    invoke-static {v4, v7, v8}, Lc/t/m/g/b3;->b(Lc/t/m/g/a3;Lc/t/m/g/a3;Lc/t/m/g/a3;)V

    .line 55
    iget-object v4, v0, Lc/t/m/g/v;->i:Lc/t/m/g/a3;

    iget-object v7, v0, Lc/t/m/g/v;->k:Lc/t/m/g/a3;

    iget-object v8, v0, Lc/t/m/g/v;->h:Lc/t/m/g/a3;

    invoke-static {v4, v7, v8}, Lc/t/m/g/b3;->a(Lc/t/m/g/a3;Lc/t/m/g/a3;Lc/t/m/g/a3;)V

    .line 56
    iget-object v4, v0, Lc/t/m/g/v;->i:Lc/t/m/g/a3;

    invoke-virtual {v0, v4}, Lc/t/m/g/v;->a(Lc/t/m/g/a3;)V

    .line 58
    sget-object v4, Lc/t/m/g/u;->l:[D

    iget-object v7, v0, Lc/t/m/g/v;->g:Lc/t/m/g/a3;

    invoke-virtual {v0, v4, v7}, Lc/t/m/g/v;->a([DLc/t/m/g/a3;)V

    if-eqz v1, :cond_4

    .line 62
    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v7

    const-wide v9, 0x401921fb54442d18L    # 6.283185307179586

    .line 63
    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v9

    const/4 v1, 0x0

    :goto_2
    const/4 v4, 0x3

    if-ge v1, v4, :cond_2

    .line 65
    sget-object v4, Lc/t/m/g/t;->f:[[D

    aget-object v4, v4, v1

    aget-wide v11, v4, v5

    sub-double v11, v7, v11

    .line 66
    iget-object v13, v0, Lc/t/m/g/v;->p:[D

    aget-wide v14, v4, v6

    neg-double v5, v11

    mul-double v5, v5, v11

    const/4 v11, 0x2

    aget-wide v16, v4, v11

    const-wide/high16 v18, 0x4000000000000000L    # 2.0

    mul-double v18, v18, v16

    mul-double v18, v18, v16

    div-double v5, v5, v18

    .line 67
    invoke-static {v5, v6}, Ljava/lang/Math;->exp(D)D

    move-result-wide v4

    mul-double v14, v14, v4

    sget-object v4, Lc/t/m/g/t;->f:[[D

    aget-object v4, v4, v1

    aget-wide v5, v4, v11

    div-double/2addr v14, v5

    div-double/2addr v14, v9

    div-double/2addr v14, v2

    aput-wide v14, v13, v1

    add-int/lit8 v1, v1, 0x1

    const/4 v5, 0x1

    const/4 v6, 0x0

    goto :goto_2

    .line 70
    :cond_2
    iget-object v1, v0, Lc/t/m/g/v;->p:[D

    invoke-static {v1}, Lc/t/m/g/w4;->d([D)D

    move-result-wide v1

    const/4 v3, 0x0

    :goto_3
    if-ge v3, v4, :cond_3

    .line 72
    iget-object v5, v0, Lc/t/m/g/v;->p:[D

    aget-wide v6, v5, v3

    div-double/2addr v6, v1

    aput-wide v6, v5, v3

    .line 73
    iget-object v5, v0, Lc/t/m/g/v;->j:Lc/t/m/g/a3;

    const/4 v8, 0x0

    invoke-virtual {v5, v3, v8, v6, v7}, Lc/t/m/g/a3;->a(IID)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 75
    :cond_3
    iget-object v1, v0, Lc/t/m/g/v;->i:Lc/t/m/g/a3;

    iget-object v2, v0, Lc/t/m/g/v;->j:Lc/t/m/g/a3;

    invoke-static {v1, v1, v2}, Lc/t/m/g/b3;->a(Lc/t/m/g/a3;Lc/t/m/g/a3;Lc/t/m/g/a3;)V

    .line 76
    iget-object v1, v0, Lc/t/m/g/v;->i:Lc/t/m/g/a3;

    invoke-virtual {v0, v1}, Lc/t/m/g/v;->a(Lc/t/m/g/a3;)V

    .line 78
    :cond_4
    iget-object v1, v0, Lc/t/m/g/v;->m:[D

    iget-object v2, v0, Lc/t/m/g/v;->i:Lc/t/m/g/a3;

    invoke-virtual {v0, v1, v2}, Lc/t/m/g/v;->a([DLc/t/m/g/a3;)V

    .line 79
    iget-object v1, v0, Lc/t/m/g/v;->m:[D

    return-object v1
.end method

.method public a(J[[D)[D
    .locals 7

    .line 4
    iget-object v0, p0, Lc/t/m/g/v;->m:[D

    const-wide/16 v1, 0x0

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([DD)V

    .line 5
    sget-object v0, Lc/t/m/g/u;->l:[D

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->fill([DD)V

    .line 8
    iget-object v0, p0, Lc/t/m/g/v;->c:Lc/t/m/g/a0;

    invoke-virtual {v0}, Lc/t/m/g/a0;->b()Z

    move-result v0

    if-nez v0, :cond_2

    .line 9
    sget-boolean v0, Lc/t/m/g/t;->i:Z

    if-eqz v0, :cond_1

    .line 10
    iget-object p3, p0, Lc/t/m/g/v;->c:Lc/t/m/g/a0;

    invoke-virtual {p3}, Lc/t/m/g/a0;->a()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long p3, v0, v2

    if-eqz p3, :cond_0

    sub-long/2addr p1, v0

    const-wide/32 v0, 0xea60

    cmp-long p3, p1, v0

    if-lez p3, :cond_0

    .line 12
    iget-object p1, p0, Lc/t/m/g/v;->c:Lc/t/m/g/a0;

    invoke-virtual {p1}, Lc/t/m/g/a0;->c()V

    .line 14
    :cond_0
    iget-object p1, p0, Lc/t/m/g/v;->m:[D

    const/4 p2, 0x0

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    aput-wide v0, p1, p2

    .line 15
    sget-object p3, Lc/t/m/g/u;->l:[D

    aput-wide v0, p3, p2

    return-object p1

    .line 19
    :cond_1
    iget-object v0, p0, Lc/t/m/g/v;->c:Lc/t/m/g/a0;

    invoke-virtual {v0}, Lc/t/m/g/a0;->c()V

    .line 23
    :cond_2
    invoke-virtual {p0, p1, p2, p3}, Lc/t/m/g/v;->b(J[[D)[D

    move-result-object p3

    .line 25
    sget-object v0, Lc/t/m/g/u;->l:[D

    invoke-static {v0}, Lc/t/m/g/w4;->a([D)I

    move-result v4

    .line 26
    iget-object v1, p0, Lc/t/m/g/v;->c:Lc/t/m/g/a0;

    sget-object v0, Lc/t/m/g/u;->l:[D

    aget-wide v5, v0, v4

    move-wide v2, p1

    invoke-virtual/range {v1 .. v6}, Lc/t/m/g/a0;->a(JID)V

    return-object p3
.end method

.method public final a([D)[D
    .locals 5

    .line 27
    iget-object v0, p0, Lc/t/m/g/v;->a:Lc/t/m/g/w;

    invoke-virtual {v0, p1}, Lc/t/m/g/w;->a([D)[D

    move-result-object p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 28
    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_0

    .line 29
    iget-object v2, p0, Lc/t/m/g/v;->h:Lc/t/m/g/a3;

    aget-wide v3, p1, v1

    invoke-virtual {v2, v1, v0, v3, v4}, Lc/t/m/g/a3;->a(IID)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 31
    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/v;->a()[D

    move-result-object p1

    return-object p1
.end method

.method public b()V
    .locals 2

    const-string v0, "ArStrategy"

    const-string v1, "destroy()."

    .line 96
    invoke-static {v0, v1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 97
    iget-object v0, p0, Lc/t/m/g/v;->a:Lc/t/m/g/w;

    invoke-virtual {v0}, Lc/t/m/g/w;->a()V

    .line 98
    iget-object v0, p0, Lc/t/m/g/v;->c:Lc/t/m/g/a0;

    invoke-virtual {v0}, Lc/t/m/g/a0;->c()V

    const-wide/16 v0, 0x0

    .line 99
    iput-wide v0, p0, Lc/t/m/g/v;->e:J

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 100
    iput-wide v0, p0, Lc/t/m/g/v;->d:D

    return-void
.end method

.method public b(J[[D)[D
    .locals 12

    const-string p1, "ar"

    const-string p2, "ArStrategy"

    const/4 v0, 0x1

    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x3

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    const/4 v5, 0x0

    .line 1
    :try_start_0
    aget-object v6, p3, v2

    array-length v7, v6

    if-ge v1, v7, :cond_1

    .line 2
    aget-wide v7, v6, v1

    add-int/lit8 v9, v1, -0x1

    aget-wide v9, v6, v9

    cmpl-double v11, v7, v9

    if-eqz v11, :cond_0

    const/4 v1, 0x0

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    .line 7
    :goto_1
    invoke-static {v6}, Lc/t/m/g/w4;->b([D)D

    move-result-wide v6

    if-nez v1, :cond_5

    .line 8
    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v8

    const-wide v10, 0x3ddb7cdfd9d7bdbbL    # 1.0E-10

    cmpg-double v1, v8, v10

    if-gez v1, :cond_2

    goto :goto_2

    .line 17
    :cond_2
    iput-boolean v0, p0, Lc/t/m/g/v;->n:Z

    .line 20
    aget-object v1, p3, v2

    invoke-static {v1, v6, v7}, Lc/t/m/g/w4;->a([DD)D

    move-result-wide v1

    const-wide v6, 0x3faeb851eb851eb8L    # 0.06

    cmpg-double v8, v1, v6

    if-gez v8, :cond_3

    const-string p3, "detect still."

    .line 23
    invoke-static {p2, p3}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    invoke-virtual {p0}, Lc/t/m/g/v;->e()V

    .line 26
    iget-object p3, p0, Lc/t/m/g/v;->h:Lc/t/m/g/a3;

    const-wide/16 v1, 0x0

    invoke-virtual {p3, v1, v2}, Lc/t/m/g/a3;->a(D)V

    .line 27
    iget-object p3, p0, Lc/t/m/g/v;->h:Lc/t/m/g/a3;

    invoke-virtual {p3, v5, v5, v3, v4}, Lc/t/m/g/a3;->a(IID)V

    .line 28
    invoke-virtual {p0}, Lc/t/m/g/v;->a()[D

    move-result-object p1

    return-object p1

    .line 31
    :cond_3
    iget-object v1, p0, Lc/t/m/g/v;->b:Lc/t/m/g/b0;

    invoke-virtual {v1, p3}, Lc/t/m/g/b0;->a([[D)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string p3, "detect tilting."

    .line 33
    invoke-static {p2, p3}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    invoke-virtual {p0}, Lc/t/m/g/v;->e()V

    .line 37
    iget-object p3, p0, Lc/t/m/g/v;->m:[D

    const/4 v1, 0x6

    aput-wide v3, p3, v1

    .line 38
    sget-object p3, Lc/t/m/g/u;->l:[D

    aput-wide v3, p3, v1

    .line 39
    iget-object p1, p0, Lc/t/m/g/v;->m:[D

    return-object p1

    .line 43
    :cond_4
    iget-object v1, p0, Lc/t/m/g/v;->a:Lc/t/m/g/w;

    invoke-virtual {v1, p3}, Lc/t/m/g/w;->a([[D)[D

    move-result-object p3

    .line 44
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "#DATA,AR,"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v1, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ",FEA,"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v2, 0x4

    invoke-static {p3, v2, v5}, Lc/t/m/g/r3;->a([DIZ)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "DATA_AR"

    .line 45
    invoke-static {v2, v1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    invoke-virtual {p0, p3}, Lc/t/m/g/v;->a([D)[D

    move-result-object p1

    return-object p1

    .line 47
    :cond_5
    :goto_2
    iget-object p3, p0, Lc/t/m/g/v;->m:[D

    aput-wide v3, p3, v5

    .line 48
    sget-object p3, Lc/t/m/g/u;->l:[D

    aput-wide v3, p3, v5

    .line 49
    iget-boolean p3, p0, Lc/t/m/g/v;->n:Z

    if-eqz p3, :cond_6

    .line 50
    iput-boolean v5, p0, Lc/t/m/g/v;->n:Z

    const-string p3, "acc exp"

    .line 51
    invoke-static {p1, p3}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    :cond_6
    iget-object p1, p0, Lc/t/m/g/v;->m:[D
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p1

    :catchall_0
    move-exception p3

    const-string v1, "classify error."

    .line 86
    invoke-static {p2, v1, p3}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 87
    iget-object p2, p0, Lc/t/m/g/v;->m:[D

    aput-wide v3, p2, v5

    .line 88
    sget-object p2, Lc/t/m/g/u;->l:[D

    aput-wide v3, p2, v5

    .line 89
    iget-boolean p2, p0, Lc/t/m/g/v;->o:Z

    if-eqz p2, :cond_7

    .line 90
    invoke-static {p3}, Lc/t/m/g/n0;->a(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p2

    .line 91
    invoke-static {p1, p2}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    iput-boolean v0, p0, Lc/t/m/g/v;->o:Z

    .line 95
    :cond_7
    iget-object p1, p0, Lc/t/m/g/v;->m:[D

    return-object p1
.end method

.method public c()V
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "init start["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lc/t/m/g/v;->a:Lc/t/m/g/w;

    invoke-virtual {v1}, Lc/t/m/g/w;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", f="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lc/t/m/g/t;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", t="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lc/t/m/g/t;->c:I

    int-to-float v1, v1

    const/high16 v2, 0x43000000    # 128.0f

    div-float/2addr v2, v1

    .line 2
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "%.2f"

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",size=128,numClass="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v1, Lc/t/m/g/t;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",SVM feaLen=141,LR feaLen=141]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3
    const-string v1, "ArStrategy"

    invoke-static {v1, v0}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    iget-object v0, p0, Lc/t/m/g/v;->a:Lc/t/m/g/w;

    invoke-virtual {v0}, Lc/t/m/g/w;->c()V

    const-string v0, "init finished."

    .line 10
    invoke-static {v1, v0}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    iget-object v0, p0, Lc/t/m/g/v;->c:Lc/t/m/g/a0;

    invoke-virtual {v0}, Lc/t/m/g/a0;->c()V

    return-void
.end method

.method public d()V
    .locals 3

    const-string v0, "ArStrategy"

    const-string v1, "reset()."

    .line 1
    invoke-static {v0, v1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p0}, Lc/t/m/g/v;->e()V

    .line 4
    iget-object v0, p0, Lc/t/m/g/v;->g:Lc/t/m/g/a3;

    iget-wide v1, p0, Lc/t/m/g/v;->l:D

    invoke-virtual {v0, v1, v2}, Lc/t/m/g/a3;->a(D)V

    return-void
.end method

.method public final e()V
    .locals 2

    const-string v0, "ArStrategy"

    const-string v1, "resetAlgo()."

    .line 1
    invoke-static {v0, v1}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iget-object v0, p0, Lc/t/m/g/v;->a:Lc/t/m/g/w;

    invoke-virtual {v0}, Lc/t/m/g/w;->d()V

    return-void
.end method

.class public Lc/t/m/g/a0;
.super Ljava/lang/Object;
.source "TML"


# instance fields
.field public a:Z

.field public b:J

.field public c:D

.field public d:J

.field public e:Lc/t/m/g/p3;

.field public f:Lc/t/m/g/o3;

.field public g:Lc/t/m/g/o3;


# direct methods
.method public constructor <init>(I)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lc/t/m/g/a0;->a:Z

    const-wide/16 v0, -0x1

    .line 6
    iput-wide v0, p0, Lc/t/m/g/a0;->d:J

    .line 14
    :try_start_0
    new-instance v0, Lc/t/m/g/p3;

    invoke-direct {v0, p1}, Lc/t/m/g/p3;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/a0;->e:Lc/t/m/g/p3;

    .line 15
    new-instance v0, Lc/t/m/g/o3;

    invoke-direct {v0, p1}, Lc/t/m/g/o3;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/a0;->f:Lc/t/m/g/o3;

    .line 16
    new-instance v0, Lc/t/m/g/o3;

    invoke-direct {v0, p1}, Lc/t/m/g/o3;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/a0;->g:Lc/t/m/g/o3;

    .line 17
    invoke-virtual {p0}, Lc/t/m/g/a0;->c()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method public a()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/a0;->d:J

    return-wide v0
.end method

.method public a(JD)V
    .locals 0

    .line 2
    iput-wide p1, p0, Lc/t/m/g/a0;->b:J

    .line 3
    iput-wide p3, p0, Lc/t/m/g/a0;->c:D

    return-void
.end method

.method public a(JID)V
    .locals 21

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    .line 4
    :try_start_0
    iget-object v3, v0, Lc/t/m/g/a0;->e:Lc/t/m/g/p3;

    move/from16 v4, p3

    invoke-virtual {v3, v4}, Lc/t/m/g/p3;->a(I)V

    .line 5
    iget-object v3, v0, Lc/t/m/g/a0;->f:Lc/t/m/g/o3;

    move-wide/from16 v5, p4

    invoke-virtual {v3, v5, v6}, Lc/t/m/g/o3;->a(D)V

    .line 6
    iget-object v3, v0, Lc/t/m/g/a0;->g:Lc/t/m/g/o3;

    iget-wide v7, v0, Lc/t/m/g/a0;->b:J

    sub-long v7, v1, v7

    const-wide/16 v9, 0x9c4

    cmp-long v11, v7, v9

    if-gez v11, :cond_0

    iget-wide v7, v0, Lc/t/m/g/a0;->c:D

    goto :goto_0

    :cond_0
    const-wide/high16 v7, -0x4010000000000000L    # -1.0

    :goto_0
    invoke-virtual {v3, v7, v8}, Lc/t/m/g/o3;->a(D)V

    .line 8
    iget-object v3, v0, Lc/t/m/g/a0;->e:Lc/t/m/g/p3;

    invoke-virtual {v3}, Lc/t/m/g/p3;->b()I

    move-result v3

    const/4 v8, 0x0

    .line 9
    :goto_1
    iget-object v9, v0, Lc/t/m/g/a0;->e:Lc/t/m/g/p3;

    invoke-virtual {v9}, Lc/t/m/g/p3;->c()I

    move-result v9

    const/4 v10, 0x2

    const/4 v11, 0x1

    if-ge v8, v9, :cond_4

    .line 10
    iget-object v9, v0, Lc/t/m/g/a0;->e:Lc/t/m/g/p3;

    invoke-virtual {v9, v8}, Lc/t/m/g/p3;->c(I)I

    move-result v9

    .line 11
    iget-object v12, v0, Lc/t/m/g/a0;->f:Lc/t/m/g/o3;

    invoke-virtual {v12, v8}, Lc/t/m/g/o3;->b(I)D

    move-result-wide v12

    .line 12
    iget-object v14, v0, Lc/t/m/g/a0;->g:Lc/t/m/g/o3;

    invoke-virtual {v14, v8}, Lc/t/m/g/o3;->b(I)D

    move-result-wide v14

    const-wide v16, 0x4010cccccccccccdL    # 4.2

    const-wide v18, 0x3feccccccccccccdL    # 0.9

    cmpl-double v20, v14, v16

    if-lez v20, :cond_2

    cmpl-double v16, v12, v18

    if-lez v16, :cond_2

    if-eq v9, v11, :cond_1

    if-ne v9, v10, :cond_2

    :cond_1
    add-int/lit8 v3, v3, -0x1

    :cond_2
    const-wide/16 v16, 0x0

    cmpl-double v11, v14, v16

    if-ltz v11, :cond_3

    const-wide v16, 0x3fb999999999999aL    # 0.1

    cmpg-double v11, v14, v16

    if-gez v11, :cond_3

    cmpl-double v11, v12, v18

    if-lez v11, :cond_3

    if-ne v9, v10, :cond_3

    add-int/lit8 v3, v3, -0x1

    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 25
    :cond_4
    iget-object v8, v0, Lc/t/m/g/a0;->e:Lc/t/m/g/p3;

    invoke-virtual {v8}, Lc/t/m/g/p3;->b()I

    move-result v8

    const/4 v9, 0x3

    div-int/2addr v8, v9

    if-le v3, v8, :cond_5

    const/4 v8, 0x1

    goto :goto_2

    :cond_5
    const/4 v8, 0x0

    .line 27
    :goto_2
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v12
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v12, :cond_6

    const-string v12, "ArAvailableChecker"

    :try_start_1
    sget-object v13, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const-string v14, "checkArAvailable,%d,%d,%.4f,%d,%.2f,%d"

    .line 28
    :try_start_2
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    const/4 v6, 0x2

    const/16 v16, 0x3

    iget-wide v9, v0, Lc/t/m/g/a0;->b:J

    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/16 p3, 0x2

    const/4 v10, 0x0

    iget-wide v6, v0, Lc/t/m/g/a0;->c:D

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 p4, 0x0

    const/4 v10, 0x6

    new-array v10, v10, [Ljava/lang/Object;

    aput-object v15, v10, p4

    aput-object v4, v10, v11

    aput-object v5, v10, p3

    aput-object v9, v10, v16

    const/4 v4, 0x4

    aput-object v6, v10, v4

    const/4 v4, 0x5

    aput-object v7, v10, v4

    .line 29
    invoke-static {v13, v14, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v12, v4}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_6
    if-nez v8, :cond_7

    const-string v4, "AR"

    .line 32
    :try_start_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "available,false,"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v0, Lc/t/m/g/a0;->e:Lc/t/m/g/p3;

    invoke-virtual {v6}, Lc/t/m/g/p3;->b()I

    move-result v6

    sub-int/2addr v6, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lc/t/m/g/u4;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    iput-wide v1, v0, Lc/t/m/g/a0;->d:J

    .line 35
    :cond_7
    iget-boolean v1, v0, Lc/t/m/g/a0;->a:Z

    if-eq v1, v8, :cond_8

    .line 36
    iput-boolean v8, v0, Lc/t/m/g/a0;->a:Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    :catch_0
    :cond_8
    return-void
.end method

.method public b()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lc/t/m/g/a0;->a:Z

    return v0
.end method

.method public c()V
    .locals 2

    const/4 v0, 0x1

    .line 1
    :try_start_0
    iput-boolean v0, p0, Lc/t/m/g/a0;->a:Z

    const-wide/16 v0, 0x0

    .line 2
    iput-wide v0, p0, Lc/t/m/g/a0;->b:J

    const-wide/high16 v0, -0x4010000000000000L    # -1.0

    .line 3
    iput-wide v0, p0, Lc/t/m/g/a0;->c:D

    .line 4
    iget-object v0, p0, Lc/t/m/g/a0;->e:Lc/t/m/g/p3;

    invoke-virtual {v0}, Lc/t/m/g/p3;->a()V

    .line 5
    iget-object v0, p0, Lc/t/m/g/a0;->f:Lc/t/m/g/o3;

    invoke-virtual {v0}, Lc/t/m/g/o3;->a()V

    .line 6
    iget-object v0, p0, Lc/t/m/g/a0;->g:Lc/t/m/g/o3;

    invoke-virtual {v0}, Lc/t/m/g/o3;->a()V

    const-wide/16 v0, -0x1

    .line 7
    iput-wide v0, p0, Lc/t/m/g/a0;->d:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

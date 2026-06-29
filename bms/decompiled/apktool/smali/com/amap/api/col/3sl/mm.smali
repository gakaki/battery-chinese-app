.class public final Lcom/amap/api/col/3sl/mm;
.super Ljava/lang/Object;
.source "FpsCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3sl/mm$a;
    }
.end annotation


# static fields
.field private static volatile g:Lcom/amap/api/col/3sl/mm;

.field private static h:Ljava/lang/Object;


# instance fields
.field private a:Lcom/amap/api/col/3sl/ml;

.field private b:Lcom/amap/api/col/3sl/mn;

.field private c:J

.field private d:Lcom/amap/api/col/3sl/nr;

.field private e:Lcom/amap/api/col/3sl/mi;

.field private f:Lcom/amap/api/col/3sl/nr;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/amap/api/col/3sl/mm;->h:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Lcom/amap/api/col/3sl/nr;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/nr;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/mm;->f:Lcom/amap/api/col/3sl/nr;

    .line 60
    new-instance v0, Lcom/amap/api/col/3sl/ml;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/ml;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/mm;->a:Lcom/amap/api/col/3sl/ml;

    .line 61
    new-instance v0, Lcom/amap/api/col/3sl/mn;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/mn;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/mm;->b:Lcom/amap/api/col/3sl/mn;

    .line 62
    new-instance v0, Lcom/amap/api/col/3sl/mi;

    invoke-direct {v0}, Lcom/amap/api/col/3sl/mi;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3sl/mm;->e:Lcom/amap/api/col/3sl/mi;

    return-void
.end method

.method public static a()Lcom/amap/api/col/3sl/mm;
    .locals 2

    sget-object v0, Lcom/amap/api/col/3sl/mm;->g:Lcom/amap/api/col/3sl/mm;

    if-nez v0, :cond_1

    sget-object v0, Lcom/amap/api/col/3sl/mm;->h:Ljava/lang/Object;

    .line 50
    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/amap/api/col/3sl/mm;->g:Lcom/amap/api/col/3sl/mm;

    if-nez v1, :cond_0

    .line 52
    new-instance v1, Lcom/amap/api/col/3sl/mm;

    invoke-direct {v1}, Lcom/amap/api/col/3sl/mm;-><init>()V

    sput-object v1, Lcom/amap/api/col/3sl/mm;->g:Lcom/amap/api/col/3sl/mm;

    .line 54
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    :cond_1
    :goto_0
    sget-object v0, Lcom/amap/api/col/3sl/mm;->g:Lcom/amap/api/col/3sl/mm;

    return-object v0
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3sl/mm$a;)Lcom/amap/api/col/3sl/mo;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 70
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    .line 71
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v13

    iget-object v3, v0, Lcom/amap/api/col/3sl/mm;->d:Lcom/amap/api/col/3sl/nr;

    if-eqz v3, :cond_1

    .line 80
    iget-object v3, v1, Lcom/amap/api/col/3sl/mm$a;->a:Lcom/amap/api/col/3sl/nr;

    iget-object v4, v0, Lcom/amap/api/col/3sl/mm;->d:Lcom/amap/api/col/3sl/nr;

    invoke-virtual {v3, v4}, Lcom/amap/api/col/3sl/nr;->a(Lcom/amap/api/col/3sl/nq;)D

    move-result-wide v3

    const-wide/high16 v5, 0x4024000000000000L    # 10.0

    cmpl-double v7, v3, v5

    if-ltz v7, :cond_4

    :cond_1
    iget-object v15, v0, Lcom/amap/api/col/3sl/mm;->a:Lcom/amap/api/col/3sl/ml;

    .line 81
    iget-object v3, v1, Lcom/amap/api/col/3sl/mm$a;->a:Lcom/amap/api/col/3sl/nr;

    iget-boolean v4, v1, Lcom/amap/api/col/3sl/mm$a;->j:Z

    iget-byte v5, v1, Lcom/amap/api/col/3sl/mm$a;->g:B

    iget-object v6, v1, Lcom/amap/api/col/3sl/mm$a;->h:Ljava/lang/String;

    iget-object v7, v1, Lcom/amap/api/col/3sl/mm$a;->i:Ljava/util/List;

    move-object/from16 v16, v3

    move/from16 v17, v4

    move/from16 v18, v5

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    invoke-virtual/range {v15 .. v20}, Lcom/amap/api/col/3sl/ml;->a(Lcom/amap/api/col/3sl/nr;ZBLjava/lang/String;Ljava/util/List;)Lcom/amap/api/col/3sl/ml$a;

    move-result-object v18

    iget-object v3, v0, Lcom/amap/api/col/3sl/mm;->b:Lcom/amap/api/col/3sl/mn;

    .line 82
    iget-object v4, v1, Lcom/amap/api/col/3sl/mm$a;->a:Lcom/amap/api/col/3sl/nr;

    iget-object v5, v1, Lcom/amap/api/col/3sl/mm$a;->b:Ljava/util/List;

    iget-boolean v6, v1, Lcom/amap/api/col/3sl/mm$a;->e:Z

    iget-wide v7, v1, Lcom/amap/api/col/3sl/mm$a;->d:J

    move-wide v9, v11

    invoke-virtual/range {v3 .. v10}, Lcom/amap/api/col/3sl/mn;->a(Lcom/amap/api/col/3sl/nr;Ljava/util/List;ZJJ)Ljava/util/List;

    move-result-object v21

    if-nez v18, :cond_2

    if-eqz v21, :cond_3

    :cond_2
    iget-object v3, v0, Lcom/amap/api/col/3sl/mm;->f:Lcom/amap/api/col/3sl/nr;

    .line 89
    iget-object v4, v1, Lcom/amap/api/col/3sl/mm$a;->a:Lcom/amap/api/col/3sl/nr;

    iget-wide v5, v1, Lcom/amap/api/col/3sl/mm$a;->f:J

    move-wide v7, v11

    invoke-static/range {v3 .. v8}, Lcom/amap/api/col/3sl/nj;->a(Lcom/amap/api/col/3sl/nr;Lcom/amap/api/col/3sl/nr;JJ)V

    .line 90
    new-instance v2, Lcom/amap/api/col/3sl/mo;

    iget-object v3, v0, Lcom/amap/api/col/3sl/mm;->e:Lcom/amap/api/col/3sl/mi;

    iget-object v4, v0, Lcom/amap/api/col/3sl/mm;->f:Lcom/amap/api/col/3sl/nr;

    iget-wide v5, v1, Lcom/amap/api/col/3sl/mm$a;->c:J

    move-object/from16 v16, v3

    move-object/from16 v17, v4

    move-wide/from16 v19, v5

    invoke-virtual/range {v16 .. v21}, Lcom/amap/api/col/3sl/mi;->a(Lcom/amap/api/col/3sl/nr;Lcom/amap/api/col/3sl/ml$a;JLjava/util/List;)[B

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3}, Lcom/amap/api/col/3sl/mo;-><init>(I[B)V

    .line 93
    :cond_3
    iget-object v1, v1, Lcom/amap/api/col/3sl/mm$a;->a:Lcom/amap/api/col/3sl/nr;

    iput-object v1, v0, Lcom/amap/api/col/3sl/mm;->d:Lcom/amap/api/col/3sl/nr;

    iput-wide v13, v0, Lcom/amap/api/col/3sl/mm;->c:J

    :cond_4
    return-object v2
.end method

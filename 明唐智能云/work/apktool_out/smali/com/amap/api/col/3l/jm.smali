.class public final Lcom/amap/api/col/3l/jm;
.super Ljava/lang/Object;
.source "FpsCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/amap/api/col/3l/jm$a;
    }
.end annotation


# static fields
.field private static volatile g:Lcom/amap/api/col/3l/jm;

.field private static h:Ljava/lang/Object;


# instance fields
.field private a:Lcom/amap/api/col/3l/jl;

.field private b:Lcom/amap/api/col/3l/jn;

.field private c:J

.field private d:Lcom/amap/api/col/3l/kr;

.field private e:Lcom/amap/api/col/3l/ji;

.field private f:Lcom/amap/api/col/3l/kr;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/amap/api/col/3l/jm;->h:Ljava/lang/Object;

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Lcom/amap/api/col/3l/kr;

    invoke-direct {v0}, Lcom/amap/api/col/3l/kr;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/jm;->f:Lcom/amap/api/col/3l/kr;

    .line 60
    new-instance v0, Lcom/amap/api/col/3l/jl;

    invoke-direct {v0}, Lcom/amap/api/col/3l/jl;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/jm;->a:Lcom/amap/api/col/3l/jl;

    .line 61
    new-instance v0, Lcom/amap/api/col/3l/jn;

    invoke-direct {v0}, Lcom/amap/api/col/3l/jn;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/jm;->b:Lcom/amap/api/col/3l/jn;

    .line 62
    new-instance v0, Lcom/amap/api/col/3l/ji;

    invoke-direct {v0}, Lcom/amap/api/col/3l/ji;-><init>()V

    iput-object v0, p0, Lcom/amap/api/col/3l/jm;->e:Lcom/amap/api/col/3l/ji;

    return-void
.end method

.method public static a()Lcom/amap/api/col/3l/jm;
    .locals 2

    .line 49
    sget-object v0, Lcom/amap/api/col/3l/jm;->g:Lcom/amap/api/col/3l/jm;

    if-nez v0, :cond_1

    .line 50
    sget-object v0, Lcom/amap/api/col/3l/jm;->h:Ljava/lang/Object;

    monitor-enter v0

    .line 51
    :try_start_0
    sget-object v1, Lcom/amap/api/col/3l/jm;->g:Lcom/amap/api/col/3l/jm;

    if-nez v1, :cond_0

    .line 52
    new-instance v1, Lcom/amap/api/col/3l/jm;

    invoke-direct {v1}, Lcom/amap/api/col/3l/jm;-><init>()V

    sput-object v1, Lcom/amap/api/col/3l/jm;->g:Lcom/amap/api/col/3l/jm;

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

    .line 56
    :cond_1
    :goto_0
    sget-object v0, Lcom/amap/api/col/3l/jm;->g:Lcom/amap/api/col/3l/jm;

    return-object v0
.end method


# virtual methods
.method public final a(Lcom/amap/api/col/3l/jm$a;)Lcom/amap/api/col/3l/jo;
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

    .line 80
    iget-object v3, v0, Lcom/amap/api/col/3l/jm;->d:Lcom/amap/api/col/3l/kr;

    if-eqz v3, :cond_1

    iget-object v3, v1, Lcom/amap/api/col/3l/jm$a;->a:Lcom/amap/api/col/3l/kr;

    iget-object v4, v0, Lcom/amap/api/col/3l/jm;->d:Lcom/amap/api/col/3l/kr;

    invoke-virtual {v3, v4}, Lcom/amap/api/col/3l/kr;->a(Lcom/amap/api/col/3l/kq;)D

    move-result-wide v3

    const-wide/high16 v5, 0x4024000000000000L    # 10.0

    cmpl-double v7, v3, v5

    if-ltz v7, :cond_4

    .line 81
    :cond_1
    iget-object v15, v0, Lcom/amap/api/col/3l/jm;->a:Lcom/amap/api/col/3l/jl;

    iget-object v3, v1, Lcom/amap/api/col/3l/jm$a;->a:Lcom/amap/api/col/3l/kr;

    iget-boolean v4, v1, Lcom/amap/api/col/3l/jm$a;->j:Z

    iget-byte v5, v1, Lcom/amap/api/col/3l/jm$a;->g:B

    iget-object v6, v1, Lcom/amap/api/col/3l/jm$a;->h:Ljava/lang/String;

    iget-object v7, v1, Lcom/amap/api/col/3l/jm$a;->i:Ljava/util/List;

    move-object/from16 v16, v3

    move/from16 v17, v4

    move/from16 v18, v5

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    invoke-virtual/range {v15 .. v20}, Lcom/amap/api/col/3l/jl;->a(Lcom/amap/api/col/3l/kr;ZBLjava/lang/String;Ljava/util/List;)Lcom/amap/api/col/3l/jl$a;

    move-result-object v18

    .line 82
    iget-object v3, v0, Lcom/amap/api/col/3l/jm;->b:Lcom/amap/api/col/3l/jn;

    iget-object v4, v1, Lcom/amap/api/col/3l/jm$a;->a:Lcom/amap/api/col/3l/kr;

    iget-object v5, v1, Lcom/amap/api/col/3l/jm$a;->b:Ljava/util/List;

    iget-boolean v6, v1, Lcom/amap/api/col/3l/jm$a;->e:Z

    iget-wide v7, v1, Lcom/amap/api/col/3l/jm$a;->d:J

    move-wide v9, v11

    invoke-virtual/range {v3 .. v10}, Lcom/amap/api/col/3l/jn;->a(Lcom/amap/api/col/3l/kr;Ljava/util/List;ZJJ)Ljava/util/List;

    move-result-object v21

    if-nez v18, :cond_2

    if-eqz v21, :cond_3

    .line 89
    :cond_2
    iget-object v3, v0, Lcom/amap/api/col/3l/jm;->f:Lcom/amap/api/col/3l/kr;

    iget-object v4, v1, Lcom/amap/api/col/3l/jm$a;->a:Lcom/amap/api/col/3l/kr;

    iget-wide v5, v1, Lcom/amap/api/col/3l/jm$a;->f:J

    move-wide v7, v11

    invoke-static/range {v3 .. v8}, Lcom/amap/api/col/3l/kj;->a(Lcom/amap/api/col/3l/kr;Lcom/amap/api/col/3l/kr;JJ)V

    .line 90
    new-instance v2, Lcom/amap/api/col/3l/jo;

    const/4 v3, 0x0

    iget-object v4, v0, Lcom/amap/api/col/3l/jm;->e:Lcom/amap/api/col/3l/ji;

    iget-object v5, v0, Lcom/amap/api/col/3l/jm;->f:Lcom/amap/api/col/3l/kr;

    iget-wide v6, v1, Lcom/amap/api/col/3l/jm$a;->c:J

    move-object/from16 v16, v4

    move-object/from16 v17, v5

    move-wide/from16 v19, v6

    invoke-virtual/range {v16 .. v21}, Lcom/amap/api/col/3l/ji;->a(Lcom/amap/api/col/3l/kr;Lcom/amap/api/col/3l/jl$a;JLjava/util/List;)[B

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/amap/api/col/3l/jo;-><init>(I[B)V

    .line 93
    :cond_3
    iget-object v1, v1, Lcom/amap/api/col/3l/jm$a;->a:Lcom/amap/api/col/3l/kr;

    iput-object v1, v0, Lcom/amap/api/col/3l/jm;->d:Lcom/amap/api/col/3l/kr;

    .line 94
    iput-wide v13, v0, Lcom/amap/api/col/3l/jm;->c:J

    :cond_4
    return-object v2
.end method

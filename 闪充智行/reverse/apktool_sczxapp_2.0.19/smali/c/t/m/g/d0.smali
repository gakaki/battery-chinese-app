.class public Lc/t/m/g/d0;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static d:[B

.field public static e:Lc/t/m/g/d0;


# instance fields
.field public a:I

.field public b:Lc/t/m/g/a0;

.field public c:Lc/t/m/g/u;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    new-array v0, v0, [B

    sput-object v0, Lc/t/m/g/d0;->d:[B

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 2
    iput v0, p0, Lc/t/m/g/d0;->a:I

    .line 17
    sget-boolean v0, Lc/t/m/g/m0;->b:Z

    if-eqz v0, :cond_0

    .line 18
    new-instance v0, Lc/t/m/g/u;

    invoke-direct {v0}, Lc/t/m/g/u;-><init>()V

    iput-object v0, p0, Lc/t/m/g/d0;->c:Lc/t/m/g/u;

    :cond_0
    return-void
.end method

.method public static c()Lc/t/m/g/d0;
    .locals 2

    .line 1
    sget-object v0, Lc/t/m/g/d0;->d:[B

    monitor-enter v0

    .line 2
    :try_start_0
    sget-object v1, Lc/t/m/g/d0;->e:Lc/t/m/g/d0;

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    .line 3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public declared-synchronized a(IIF[[D[[D[[D[DI)V
    .locals 9

    move/from16 v0, p8

    const-string v1, "ar so version:"

    const-string v2, "start() 1, hardsupport: "

    monitor-enter p0

    .line 1
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ArCoreProxy"

    invoke-static {v3, v2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    sget-object v2, Lc/t/m/g/d0;->d:[B

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 3
    :try_start_1
    sput-object p0, Lc/t/m/g/d0;->e:Lc/t/m/g/d0;

    .line 4
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 5
    :try_start_2
    iput v0, p0, Lc/t/m/g/d0;->a:I

    .line 6
    sget-boolean v0, Lc/t/m/g/m0;->a:Z

    if-eqz v0, :cond_1

    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lcom/tencent/tencentmap/lbssdk/service/ar;->h()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ",debug:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-boolean v1, Lc/t/m/g/m0;->c:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ArCoreProxy"

    invoke-static {v1, v0}, Lc/t/m/g/n0;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    sget-boolean v0, Lc/t/m/g/m0;->c:Z

    if-eqz v0, :cond_0

    .line 10
    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v0

    const-string v1, "sensor_ar2"

    invoke-static {v0, v1}, Lc/t/m/g/k4;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 12
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    .line 13
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "log_arnative_"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "yyyyMMdd_HHmmss"

    invoke-static {v0}, Lc/t/m/g/c4;->b(Ljava/lang/String;)Ljava/text/SimpleDateFormat;

    move-result-object v0

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build;->MODEL:Ljava/lang/String;

    const-string v2, "[ _]"

    const-string v3, ""

    .line 14
    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/g5;->i()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 15
    sget-boolean v1, Lc/t/m/g/m0;->c:Z

    invoke-static {v0, v1}, Lcom/tencent/tencentmap/lbssdk/service/ar;->i(Ljava/lang/String;Z)V

    .line 18
    :cond_0
    new-instance v0, Lc/t/m/g/a0;

    const/16 v1, 0xf

    invoke-direct {v0, v1}, Lc/t/m/g/a0;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/d0;->b:Lc/t/m/g/a0;

    .line 19
    invoke-static/range {p1 .. p7}, Lcom/tencent/tencentmap/lbssdk/service/ar;->a(IIF[[D[[D[[D[D)V

    .line 21
    :cond_1
    sget-boolean v0, Lc/t/m/g/m0;->b:Z

    if-eqz v0, :cond_2

    .line 22
    iget v0, p0, Lc/t/m/g/d0;->a:I

    if-nez v0, :cond_2

    .line 24
    iget-object v1, p0, Lc/t/m/g/d0;->c:Lc/t/m/g/u;

    move v2, p1

    move v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-virtual/range {v1 .. v8}, Lc/t/m/g/u;->a(IIF[[D[[D[[D[D)V

    :cond_2
    const-string p1, "ArCoreProxy"

    const-string p2, "start() 2"

    .line 27
    invoke-static {p1, p2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 28
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1

    :catchall_1
    move-exception v0

    move-object p1, v0

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw p1
.end method

.method public declared-synchronized a(JF)V
    .locals 3

    const-string v0, "setGps("

    monitor-enter p0

    .line 29
    :try_start_0
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 30
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ArCoreProxy"

    invoke-static {v1, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    :cond_0
    sget-boolean v0, Lc/t/m/g/m0;->a:Z

    if-eqz v0, :cond_1

    .line 32
    invoke-static {p1, p2, p3}, Lcom/tencent/tencentmap/lbssdk/service/ar;->e(JF)V

    .line 33
    iget-object v0, p0, Lc/t/m/g/d0;->b:Lc/t/m/g/a0;

    if-eqz v0, :cond_1

    float-to-double v1, p3

    .line 34
    invoke-virtual {v0, p1, p2, v1, v2}, Lc/t/m/g/a0;->a(JD)V

    .line 37
    :cond_1
    sget-boolean v0, Lc/t/m/g/m0;->b:Z

    if-eqz v0, :cond_2

    .line 38
    iget v0, p0, Lc/t/m/g/d0;->a:I

    if-nez v0, :cond_2

    .line 39
    iget-object v0, p0, Lc/t/m/g/d0;->c:Lc/t/m/g/u;

    invoke-virtual {v0, p1, p2, p3}, Lc/t/m/g/u;->a(JF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public a(J[D[D)V
    .locals 6

    if-eqz p3, :cond_4

    if-nez p4, :cond_0

    goto :goto_1

    .line 40
    :cond_0
    iget-object v0, p0, Lc/t/m/g/d0;->b:Lc/t/m/g/a0;

    if-nez v0, :cond_1

    goto :goto_1

    .line 44
    :cond_1
    invoke-virtual {v0}, Lc/t/m/g/a0;->b()Z

    move-result v0

    if-nez v0, :cond_3

    .line 45
    sget-boolean v0, Lc/t/m/g/t;->i:Z

    if-eqz v0, :cond_2

    const-wide/16 v0, 0x0

    .line 46
    invoke-static {p3, v0, v1}, Ljava/util/Arrays;->fill([DD)V

    .line 47
    invoke-static {p4, v0, v1}, Ljava/util/Arrays;->fill([DD)V

    const/4 v0, 0x0

    const-wide/high16 v1, 0x3ff0000000000000L    # 1.0

    .line 48
    aput-wide v1, p3, v0

    .line 49
    aput-wide v1, p4, v0

    goto :goto_0

    .line 52
    :cond_2
    iget-object p3, p0, Lc/t/m/g/d0;->b:Lc/t/m/g/a0;

    invoke-virtual {p3}, Lc/t/m/g/a0;->c()V

    .line 55
    :cond_3
    :goto_0
    invoke-static {p4}, Lc/t/m/g/w4;->a([D)I

    move-result v3

    .line 56
    iget-object v0, p0, Lc/t/m/g/d0;->b:Lc/t/m/g/a0;

    aget-wide v4, p4, v3

    move-wide v1, p1

    invoke-virtual/range {v0 .. v5}, Lc/t/m/g/a0;->a(JID)V

    :cond_4
    :goto_1
    return-void
.end method

.method public declared-synchronized a(J[F[FI)V
    .locals 23

    move-object/from16 v1, p0

    move-object/from16 v0, p3

    move-object/from16 v2, p4

    monitor-enter p0

    .line 57
    :try_start_0
    sget-boolean v3, Lc/t/m/g/m0;->a:Z

    if-eqz v3, :cond_1

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v2, :cond_0

    .line 59
    aget v8, v0, v5

    aget v9, v0, v4

    aget v10, v0, v3

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v11, 0x0

    move-wide/from16 v6, p1

    move/from16 v14, p5

    invoke-static/range {v6 .. v14}, Lcom/tencent/tencentmap/lbssdk/service/ar;->f(JFFFFFFI)V

    goto :goto_0

    .line 61
    :cond_0
    aget v16, v0, v5

    aget v17, v0, v4

    aget v18, v0, v3

    aget v19, v2, v5

    aget v20, v2, v4

    aget v21, v2, v3

    move-wide/from16 v14, p1

    move/from16 v22, p5

    invoke-static/range {v14 .. v22}, Lcom/tencent/tencentmap/lbssdk/service/ar;->f(JFFFFFFI)V

    .line 64
    :cond_1
    :goto_0
    sget-boolean v3, Lc/t/m/g/m0;->b:Z

    if-eqz v3, :cond_2

    .line 65
    iget v3, v1, Lc/t/m/g/d0;->a:I

    if-nez v3, :cond_2

    if-eqz v2, :cond_2

    .line 67
    iget-object v3, v1, Lc/t/m/g/d0;->c:Lc/t/m/g/u;

    move-wide/from16 v14, p1

    invoke-virtual {v3, v14, v15, v0, v2}, Lc/t/m/g/u;->a(J[F[F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized a()[D
    .locals 2

    monitor-enter p0

    .line 79
    :try_start_0
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ArCoreProxy"

    const-string v1, "getArClassifyResultWithNoGpsFromJava()"

    .line 80
    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    :cond_0
    sget-boolean v0, Lc/t/m/g/m0;->b:Z

    if-eqz v0, :cond_1

    .line 82
    iget v0, p0, Lc/t/m/g/d0;->a:I

    if-nez v0, :cond_1

    .line 83
    sget-object v0, Lc/t/m/g/u;->l:[D
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_1
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized a(J)[D
    .locals 3

    const-string v0, "getArClassifyResultFromJava("

    const-string v1, "getArClassifyResultFromJava("

    monitor-enter p0

    .line 68
    :try_start_0
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 69
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ArCoreProxy"

    invoke-static {v2, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    :cond_0
    sget-boolean v1, Lc/t/m/g/m0;->b:Z

    if-eqz v1, :cond_1

    .line 72
    iget v1, p0, Lc/t/m/g/d0;->a:I

    if-nez v1, :cond_1

    .line 73
    iget-object v1, p0, Lc/t/m/g/d0;->c:Lc/t/m/g/u;

    invoke-virtual {v1, p1, p2}, Lc/t/m/g/u;->a(J)[D

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 77
    :goto_0
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 78
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "),resArr="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x4

    const/4 p2, 0x1

    invoke-static {v1, p1, p2}, Lc/t/m/g/r3;->a([DIZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ArCoreProxy"

    invoke-static {p2, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized b()[D
    .locals 2

    monitor-enter p0

    .line 9
    :try_start_0
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ArCoreProxy"

    const-string v1, "getArClassifyResultWithNoGpsFromNative()"

    .line 10
    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    :cond_0
    sget-boolean v0, Lc/t/m/g/m0;->a:Z

    if-eqz v0, :cond_1

    .line 13
    invoke-static {}, Lcom/tencent/tencentmap/lbssdk/service/ar;->g2()[D

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return-object v0

    :cond_1
    monitor-exit p0

    const/4 v0, 0x0

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized b(J)[D
    .locals 3

    const-string v0, "getArClassifyResultFromNative("

    const-string v1, "getArClassifyResultFromNative("

    monitor-enter p0

    .line 1
    :try_start_0
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ArCoreProxy"

    invoke-static {v2, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_0
    sget-boolean v1, Lc/t/m/g/m0;->a:Z

    if-eqz v1, :cond_1

    .line 5
    invoke-static {p1, p2}, Lcom/tencent/tencentmap/lbssdk/service/ar;->g(J)[D

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 7
    :goto_0
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "),resArr="

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x4

    const/4 p2, 0x1

    invoke-static {v1, p1, p2}, Lc/t/m/g/r3;->a([DIZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "ArCoreProxy"

    invoke-static {p2, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    monitor-exit p0

    return-object v1

    :catchall_0
    move-exception p1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public declared-synchronized d()V
    .locals 1

    monitor-enter p0

    .line 1
    :try_start_0
    sget-boolean v0, Lc/t/m/g/m0;->a:Z

    if-eqz v0, :cond_0

    .line 2
    invoke-static {}, Lcom/tencent/tencentmap/lbssdk/service/ar;->c()V

    .line 4
    :cond_0
    sget-boolean v0, Lc/t/m/g/m0;->b:Z

    if-eqz v0, :cond_1

    .line 5
    iget v0, p0, Lc/t/m/g/d0;->a:I

    if-nez v0, :cond_1

    .line 6
    iget-object v0, p0, Lc/t/m/g/d0;->c:Lc/t/m/g/u;

    invoke-virtual {v0}, Lc/t/m/g/u;->a()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public declared-synchronized e()V
    .locals 2

    monitor-enter p0

    :try_start_0
    const-string v0, "ArCoreProxy"

    const-string v1, "stop() 1"

    .line 1
    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    sget-boolean v0, Lc/t/m/g/m0;->a:Z

    if-eqz v0, :cond_0

    .line 3
    invoke-static {}, Lcom/tencent/tencentmap/lbssdk/service/ar;->b()V

    .line 4
    iget-object v0, p0, Lc/t/m/g/d0;->b:Lc/t/m/g/a0;

    if-eqz v0, :cond_0

    .line 5
    invoke-virtual {v0}, Lc/t/m/g/a0;->c()V

    .line 8
    :cond_0
    sget-boolean v0, Lc/t/m/g/m0;->b:Z

    if-eqz v0, :cond_1

    .line 9
    iget v0, p0, Lc/t/m/g/d0;->a:I

    if-nez v0, :cond_1

    .line 10
    iget-object v0, p0, Lc/t/m/g/d0;->c:Lc/t/m/g/u;

    invoke-virtual {v0}, Lc/t/m/g/u;->b()V

    .line 13
    :cond_1
    sget-object v0, Lc/t/m/g/d0;->d:[B

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x0

    .line 14
    :try_start_1
    sput-object v1, Lc/t/m/g/d0;->e:Lc/t/m/g/d0;

    .line 15
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    const-string v0, "ArCoreProxy"

    const-string v1, "stop() 2"

    .line 16
    invoke-static {v0, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit p0

    return-void

    :catchall_0
    move-exception v1

    .line 17
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v1

    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0
.end method

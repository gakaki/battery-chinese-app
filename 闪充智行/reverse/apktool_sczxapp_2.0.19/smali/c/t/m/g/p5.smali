.class public Lc/t/m/g/p5;
.super Lc/t/m/g/y1;
.source "TML"


# static fields
.field public static volatile j:Lc/t/m/g/p5;

.field public static k:Ljava/text/SimpleDateFormat;


# instance fields
.field public e:Ljava/util/Date;

.field public f:I

.field public g:I

.field public h:J

.field public i:I


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    const-string v0, "HHmmss"

    .line 1
    invoke-static {v0}, Lc/t/m/g/c4;->b(Ljava/lang/String;)Ljava/text/SimpleDateFormat;

    move-result-object v0

    sput-object v0, Lc/t/m/g/p5;->k:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Lc/t/m/g/y1;-><init>()V

    .line 20
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iput-object v0, p0, Lc/t/m/g/p5;->e:Ljava/util/Date;

    const/4 v0, 0x0

    .line 54
    iput v0, p0, Lc/t/m/g/p5;->f:I

    .line 55
    iput v0, p0, Lc/t/m/g/p5;->g:I

    const-wide/16 v1, 0x0

    .line 56
    iput-wide v1, p0, Lc/t/m/g/p5;->h:J

    .line 64
    iput v0, p0, Lc/t/m/g/p5;->i:I

    return-void
.end method

.method public static j()Lc/t/m/g/p5;
    .locals 2

    .line 1
    sget-object v0, Lc/t/m/g/p5;->j:Lc/t/m/g/p5;

    if-nez v0, :cond_1

    .line 2
    const-class v0, Lc/t/m/g/p5;

    monitor-enter v0

    .line 3
    :try_start_0
    sget-object v1, Lc/t/m/g/p5;->j:Lc/t/m/g/p5;

    if-nez v1, :cond_0

    .line 4
    new-instance v1, Lc/t/m/g/p5;

    invoke-direct {v1}, Lc/t/m/g/p5;-><init>()V

    sput-object v1, Lc/t/m/g/p5;->j:Lc/t/m/g/p5;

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
    sget-object v0, Lc/t/m/g/p5;->j:Lc/t/m/g/p5;

    return-object v0
.end method


# virtual methods
.method public a(I)V
    .locals 0

    .line 28
    iput p1, p0, Lc/t/m/g/p5;->i:I

    return-void
.end method

.method public a(II)V
    .locals 0

    .line 25
    iput p1, p0, Lc/t/m/g/p5;->f:I

    .line 26
    iput p2, p0, Lc/t/m/g/p5;->g:I

    .line 27
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lc/t/m/g/p5;->h:J

    return-void
.end method

.method public a(Ljava/lang/String;IIDDDDDDJ)V
    .locals 19

    move-object/from16 v1, p0

    const-string v0, "&0,0,0,0&0,-1,-1.00&0,0,-1.00&"

    const-string v2, ",gnss,"

    .line 1
    :try_start_0
    invoke-virtual {v1}, Lc/t/m/g/y1;->i()Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_0

    .line 4
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 5
    iget-wide v5, v1, Lc/t/m/g/p5;->h:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x3e8

    div-long/2addr v5, v7

    .line 7
    iget-object v7, v1, Lc/t/m/g/p5;->e:Ljava/util/Date;

    invoke-virtual {v7, v3, v4}, Ljava/util/Date;->setTime(J)V

    .line 8
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 9
    sget-object v8, Lc/t/m/g/p5;->k:Ljava/text/SimpleDateFormat;

    iget-object v9, v1, Lc/t/m/g/p5;->e:Ljava/util/Date;

    invoke-virtual {v8, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v8, "%d,%d,%s,%d,%.6f,%.6f,%.2f,%.2f,%.2f,%.2f,%d"

    :try_start_1
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static/range {p2 .. p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static/range {p4 .. p5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    invoke-static/range {p6 .. p7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    invoke-static/range {p8 .. p9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    invoke-static/range {p10 .. p11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    invoke-static/range {p12 .. p13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    invoke-static/range {p14 .. p15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    invoke-static/range {p16 .. p17}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    move-object/from16 p3, v3

    const/16 v3, 0xb

    new-array v3, v3, [Ljava/lang/Object;

    const/16 v17, 0x0

    aput-object v9, v3, v17

    const/4 v9, 0x1

    aput-object p3, v3, v9

    const/16 v18, 0x2

    aput-object p1, v3, v18

    const/16 p2, 0x1

    const/4 v9, 0x3

    aput-object v4, v3, v9

    const/4 v4, 0x4

    aput-object v10, v3, v4

    const/4 v4, 0x5

    aput-object v11, v3, v4

    const/4 v4, 0x6

    aput-object v12, v3, v4

    const/4 v4, 0x7

    aput-object v13, v3, v4

    const/16 v4, 0x8

    aput-object v14, v3, v4

    const/16 v4, 0x9

    aput-object v15, v3, v4

    const/16 v4, 0xa

    aput-object v16, v3, v4

    invoke-static {v2, v8, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&"

    .line 13
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v3, "%d,%d,%d"

    :try_start_2
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    iget v5, v1, Lc/t/m/g/p5;->f:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    iget v6, v1, Lc/t/m/g/p5;->g:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    new-array v8, v9, [Ljava/lang/Object;

    aput-object v4, v8, v17

    aput-object v5, v8, p2

    aput-object v6, v8, v18

    invoke-static {v2, v3, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    iget v0, v1, Lc/t/m/g/p5;->i:I

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 22
    invoke-static {}, Lc/t/m/g/v1;->a()Lc/t/m/g/v1;

    move-result-object v0

    invoke-virtual {v1}, Lc/t/m/g/y1;->h()Lc/t/m/g/z1;

    move-result-object v2

    invoke-virtual {v2}, Lc/t/m/g/z1;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lc/t/m/g/v1;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    .line 24
    invoke-static {}, Lc/t/m/g/e2;->a()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v1}, Lc/t/m/g/y1;->a()Ljava/lang/String;

    move-result-object v2

    const-string v3, "onLocationChanged error."

    invoke-static {v2, v3, v0}, Lc/t/m/g/e2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public g()Lc/t/m/g/z1;
    .locals 1

    .line 1
    new-instance v0, Lc/t/m/g/o5;

    invoke-direct {v0}, Lc/t/m/g/o5;-><init>()V

    return-object v0
.end method

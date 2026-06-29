.class public Lc/t/m/g/h;
.super Lc/t/m/g/i3;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/h$a;
    }
.end annotation


# static fields
.field public static h:Ljava/lang/String;


# instance fields
.field public e:Ljava/lang/StringBuilder;

.field public f:Ljava/util/concurrent/atomic/AtomicInteger;

.field public g:I


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lc/t/m/g/d4;->b:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "?type=sdk&key=5e1fe70424035ee83066ac22b24f31dc"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lc/t/m/g/h;->h:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lc/t/m/g/i3;-><init>()V

    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lc/t/m/g/h;->e:Ljava/lang/StringBuilder;

    .line 15
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, p0, Lc/t/m/g/h;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 17
    iput v1, p0, Lc/t/m/g/h;->g:I

    return-void
.end method

.method public static synthetic b(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    sput-object p0, Lc/t/m/g/h;->h:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic g()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/h;->h:Ljava/lang/String;

    return-object v0
.end method


# virtual methods
.method public a(Landroid/os/Looper;)I
    .locals 3

    .line 17
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object p1

    const/16 v0, 0x3e9

    const-wide/16 v1, 0x1388

    invoke-static {p1, v0, v1, v2}, Lc/t/m/g/n4;->a(Landroid/os/Handler;IJ)Z

    .line 18
    iget-object p1, p0, Lc/t/m/g/h;->e:Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 19
    iget-object p1, p0, Lc/t/m/g/h;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return v0
.end method

.method public a()Ljava/lang/String;
    .locals 1

    const-string v0, "GpsNaviPro"

    return-object v0
.end method

.method public a(I)V
    .locals 0

    .line 20
    iput p1, p0, Lc/t/m/g/h;->g:I

    return-void
.end method

.method public a(ILandroid/location/Location;)V
    .locals 28

    move-object/from16 v1, p0

    const-string v0, "loc_"

    .line 21
    iget-object v2, v1, Lc/t/m/g/l3;->b:[B

    monitor-enter v2

    .line 22
    :try_start_0
    iget-object v3, v1, Lc/t/m/g/h;->e:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0x1400

    const/4 v5, 0x0

    if-le v3, v4, :cond_0

    .line 23
    iget-object v3, v1, Lc/t/m/g/h;->e:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 24
    iget-object v3, v1, Lc/t/m/g/h;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v3, v5}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 26
    :cond_0
    iget-object v3, v1, Lc/t/m/g/h;->e:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0xa

    if-lez v3, :cond_1

    .line 27
    iget-object v3, v1, Lc/t/m/g/h;->e:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 29
    :cond_1
    sget-object v3, Lc/t/m/g/l;->m:Lc/t/m/g/a;

    invoke-virtual {v3}, Lc/t/m/g/a;->b()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_2

    const-string v0, "null"

    goto :goto_0

    .line 31
    :cond_2
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v0, Lc/t/m/g/l;->m:Lc/t/m/g/a;

    invoke-virtual {v0}, Lc/t/m/g/a;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 32
    :goto_0
    invoke-static {}, Lc/t/m/g/g5;->b()Ljava/lang/String;

    move-result-object v3

    .line 33
    invoke-static {v3}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "0123456789ABCDEF"

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 34
    :cond_3
    invoke-static {}, Lc/t/m/g/g5;->k()Ljava/lang/String;

    move-result-object v3

    .line 36
    :cond_4
    sget-object v6, Lc/t/m/g/l;->m:Lc/t/m/g/a;

    invoke-virtual {v6}, Lc/t/m/g/a;->a()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v6, :cond_5

    const-string v6, "null"

    goto :goto_1

    .line 38
    :cond_5
    :try_start_2
    sget-object v6, Lc/t/m/g/l;->m:Lc/t/m/g/a;

    invoke-virtual {v6}, Lc/t/m/g/a;->a()Ljava/lang/String;

    move-result-object v6

    .line 40
    :goto_1
    sget-object v7, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    const-string v8, "%s,%d,%d,%.6f,%.6f,%.3f,%.3f,%.3f,%.3f,%d,%d,%d,%d,%d,%d,%d,%s,%s,%s"

    const/16 v9, 0xc

    .line 42
    :try_start_3
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    .line 43
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    .line 44
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v12

    invoke-static {v12, v13}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v12

    .line 45
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    .line 46
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getAltitude()D

    move-result-wide v14

    invoke-static {v14, v15}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v14

    .line 47
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getAccuracy()F

    move-result v15

    invoke-static {v15}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v15

    .line 48
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getBearing()F

    move-result v16

    invoke-static/range {v16 .. v16}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    .line 49
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getSpeed()F

    move-result v17

    invoke-static/range {v17 .. v17}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v17

    .line 50
    invoke-virtual/range {p2 .. p2}, Landroid/location/Location;->getTime()J

    move-result-wide v18

    const-wide/16 v20, 0x3e8

    div-long v18, v18, v20

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    const/16 v19, 0x2

    .line 51
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    .line 52
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    .line 53
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v22

    .line 54
    invoke-static/range {v19 .. v19}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const/16 v24, 0xa

    const/4 v4, 0x1

    .line 55
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v25

    const/16 v26, 0x0

    iget v5, v1, Lc/t/m/g/h;->g:I

    .line 56
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/16 v27, 0xc

    const/16 v9, 0x13

    new-array v9, v9, [Ljava/lang/Object;

    aput-object v3, v9, v26

    aput-object v10, v9, v4

    aput-object v11, v9, v19

    const/4 v3, 0x3

    aput-object v12, v9, v3

    const/4 v3, 0x4

    aput-object v13, v9, v3

    const/4 v3, 0x5

    aput-object v14, v9, v3

    const/4 v3, 0x6

    aput-object v15, v9, v3

    const/4 v3, 0x7

    aput-object v16, v9, v3

    const/16 v3, 0x8

    aput-object v17, v9, v3

    const/16 v3, 0x9

    aput-object v18, v9, v3

    aput-object v20, v9, v24

    const/16 v3, 0xb

    aput-object v21, v9, v3

    aput-object v22, v9, v27

    const/16 v3, 0xd

    aput-object v23, v9, v3

    const/16 v3, 0xe

    aput-object v25, v9, v3

    const/16 v3, 0xf

    aput-object v5, v9, v3

    const-string v3, "null"

    const/16 v5, 0x10

    aput-object v3, v9, v5

    const/16 v3, 0x11

    aput-object v0, v9, v3

    const/16 v0, 0x12

    aput-object v6, v9, v0

    .line 57
    invoke-static {v7, v8, v9}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 78
    iget-object v3, v1, Lc/t/m/g/h;->e:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    iget-object v0, v1, Lc/t/m/g/h;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, v4}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndAdd(I)I

    .line 80
    monitor-exit v2

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public a(Landroid/os/Message;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1
    iget p1, p1, Landroid/os/Message;->what:I

    const/16 v0, 0x3e9

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 3
    :cond_0
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object p1

    invoke-static {p1, v0}, Lc/t/m/g/n4;->a(Landroid/os/Handler;I)V

    .line 4
    invoke-virtual {p0}, Lc/t/m/g/i3;->d()Landroid/os/Handler;

    move-result-object p1

    const-wide/16 v1, 0x1388

    invoke-static {p1, v0, v1, v2}, Lc/t/m/g/n4;->a(Landroid/os/Handler;IJ)Z

    .line 6
    iget-object p1, p0, Lc/t/m/g/h;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    .line 7
    iget-object v0, p0, Lc/t/m/g/l3;->b:[B

    monitor-enter v0

    .line 8
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/h;->e:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 9
    iget-object v2, p0, Lc/t/m/g/h;->e:Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 10
    iget-object v2, p0, Lc/t/m/g/h;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    .line 11
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_1

    .line 13
    new-instance v0, Lc/t/m/g/h$a;

    invoke-direct {v0, v1, p1}, Lc/t/m/g/h$a;-><init>(Ljava/lang/String;I)V

    .line 15
    invoke-static {v0}, Lc/t/m/g/h5;->a(Lc/t/m/g/r4;)V

    :cond_1
    :goto_0
    return-void

    :catchall_0
    move-exception p1

    .line 16
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public c()V
    .locals 2

    .line 1
    iget-object v0, p0, Lc/t/m/g/h;->e:Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 2
    iget-object v0, p0, Lc/t/m/g/h;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    return-void
.end method

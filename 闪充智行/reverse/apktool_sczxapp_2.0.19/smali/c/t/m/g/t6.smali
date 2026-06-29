.class public Lc/t/m/g/t6;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/t6$b;,
        Lc/t/m/g/t6$a;,
        Lc/t/m/g/t6$c;
    }
.end annotation


# instance fields
.field public final a:Lc/t/m/g/v5;

.field public b:I

.field public final c:Landroid/location/LocationManager;

.field public final d:Lc/t/m/g/t6$a;

.field public final e:Landroid/os/HandlerThread;

.field public f:Lc/t/m/g/t6$b;

.field public g:Landroid/os/Looper;

.field public h:Lcom/tencent/map/geolocation/TencentLocationRequest;

.field public final i:[B

.field public j:Z

.field public k:Z

.field public l:Z

.field public m:I

.field public n:Ljava/lang/String;

.field public o:I

.field public p:I

.field public q:Lc/t/m/g/t6$c;


# direct methods
.method public constructor <init>(Lc/t/m/g/v5;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lc/t/m/g/t6;->b:I

    .line 12
    new-array v1, v0, [B

    iput-object v1, p0, Lc/t/m/g/t6;->i:[B

    .line 13
    iput-boolean v0, p0, Lc/t/m/g/t6;->j:Z

    .line 14
    iput-boolean v0, p0, Lc/t/m/g/t6;->k:Z

    .line 15
    iput-boolean v0, p0, Lc/t/m/g/t6;->l:Z

    .line 28
    iput-object p1, p0, Lc/t/m/g/t6;->a:Lc/t/m/g/v5;

    .line 29
    invoke-virtual {p1}, Lc/t/m/g/v5;->e()Landroid/location/LocationManager;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/t6;->c:Landroid/location/LocationManager;

    .line 30
    new-instance p1, Lc/t/m/g/t6$a;

    invoke-direct {p1, p0}, Lc/t/m/g/t6$a;-><init>(Lc/t/m/g/t6;)V

    iput-object p1, p0, Lc/t/m/g/t6;->d:Lc/t/m/g/t6$a;

    .line 31
    new-instance p1, Landroid/os/HandlerThread;

    const-string v0, "loc_nlp_thread"

    invoke-direct {p1, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lc/t/m/g/t6;->e:Landroid/os/HandlerThread;

    .line 32
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 33
    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/t6;->g:Landroid/os/Looper;

    .line 34
    new-instance p1, Lc/t/m/g/t6$b;

    iget-object v0, p0, Lc/t/m/g/t6;->g:Landroid/os/Looper;

    invoke-direct {p1, p0, v0}, Lc/t/m/g/t6$b;-><init>(Lc/t/m/g/t6;Landroid/os/Looper;)V

    iput-object p1, p0, Lc/t/m/g/t6;->f:Lc/t/m/g/t6$b;

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/t6;I)I
    .locals 0

    .line 4
    iput p1, p0, Lc/t/m/g/t6;->b:I

    return p1
.end method

.method public static synthetic a(Lc/t/m/g/t6;Landroid/location/Location;)V
    .locals 0

    .line 3
    invoke-virtual {p0, p1}, Lc/t/m/g/t6;->b(Landroid/location/Location;)V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/t6;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lc/t/m/g/t6;->k:Z

    return p0
.end method

.method public static synthetic a(Lc/t/m/g/t6;Z)Z
    .locals 0

    .line 2
    iput-boolean p1, p0, Lc/t/m/g/t6;->k:Z

    return p1
.end method

.method public static synthetic b(Lc/t/m/g/t6;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lc/t/m/g/t6;->j:Z

    return p0
.end method

.method public static synthetic b(Lc/t/m/g/t6;Z)Z
    .locals 0

    .line 2
    iput-boolean p1, p0, Lc/t/m/g/t6;->j:Z

    return p1
.end method

.method public static synthetic c(Lc/t/m/g/t6;)Landroid/location/LocationManager;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/t6;->c:Landroid/location/LocationManager;

    return-object p0
.end method

.method public static synthetic d(Lc/t/m/g/t6;)Lc/t/m/g/t6$a;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/t6;->d:Lc/t/m/g/t6$a;

    return-object p0
.end method

.method public static synthetic e(Lc/t/m/g/t6;)Landroid/os/Looper;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/t6;->g:Landroid/os/Looper;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/location/Location;)Landroid/location/Location;
    .locals 12

    if-nez p1, :cond_0

    .line 19
    sget-object p1, Lc/t/m/g/m6;->a:Landroid/location/Location;

    return-object p1

    .line 22
    :cond_0
    invoke-static {p1}, Lc/t/m/g/m8;->a(Landroid/location/Location;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 23
    sget-object p1, Lc/t/m/g/m6;->a:Landroid/location/Location;

    return-object p1

    .line 26
    :cond_1
    iget-boolean v0, p0, Lc/t/m/g/t6;->l:Z

    if-eqz v0, :cond_3

    .line 27
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "TxNetworkProvider"

    const-string v1, "notifyListeners: local deflect"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    :cond_2
    new-instance v0, Lc/t/m/g/h2;

    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    invoke-direct {v0, v1, v2, v3, v4}, Lc/t/m/g/h2;-><init>(DD)V

    .line 29
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    invoke-static {v0, v1, v2, v3, v4}, Lc/t/m/g/a4;->a(Lc/t/m/g/h2;DD)V

    .line 30
    invoke-virtual {v0}, Lc/t/m/g/h2;->a()D

    move-result-wide v7

    invoke-virtual {v0}, Lc/t/m/g/h2;->b()D

    move-result-wide v9

    const/4 v11, 0x0

    move-object v5, p0

    move-object v6, p1

    invoke-virtual/range {v5 .. v11}, Lc/t/m/g/t6;->a(Landroid/location/Location;DDI)V

    move-object v1, v6

    return-object v1

    :cond_3
    move-object v1, p1

    .line 32
    invoke-virtual {v1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    invoke-virtual {v1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v4

    const/4 v6, 0x0

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Lc/t/m/g/t6;->a(Landroid/location/Location;DDI)V

    return-object v1
.end method

.method public final a([BI)Ljava/lang/String;
    .locals 3

    .line 134
    invoke-static {}, Lc/t/m/g/o7;->f()Z

    move-result v0

    .line 137
    :try_start_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "hh"

    const-string v2, "obfuscate fun_o"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v1, 0x1

    if-nez v0, :cond_2

    if-eqz p1, :cond_2

    .line 138
    invoke-static {p1, v1}, Lcom/tencent/map/geolocation/util/SoUtils;->fun_o([BI)I

    move-result p1

    if-gez p1, :cond_1

    goto :goto_0

    .line 141
    :cond_1
    invoke-static {v1, p2, v1}, Lc/t/m/g/m6;->a(III)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    .line 142
    invoke-static {v1, p2, p1}, Lc/t/m/g/m6;->a(III)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public a(I)V
    .locals 0

    .line 8
    iput p1, p0, Lc/t/m/g/t6;->o:I

    return-void
.end method

.method public final a(Landroid/location/Location;DDI)V
    .locals 2

    .line 33
    invoke-virtual {p1}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_0

    .line 35
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    :cond_0
    const-string v1, "lat"

    .line 37
    invoke-virtual {v0, v1, p2, p3}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string p2, "lng"

    .line 38
    invoke-virtual {v0, p2, p4, p5}, Landroid/os/Bundle;->putDouble(Ljava/lang/String;D)V

    const-string p2, "rssi"

    .line 39
    invoke-virtual {v0, p2, p6}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 40
    invoke-virtual {p1, v0}, Landroid/location/Location;->setExtras(Landroid/os/Bundle;)V

    return-void
.end method

.method public a(Lc/t/m/g/t6$c;)V
    .locals 0

    .line 5
    iput-object p1, p0, Lc/t/m/g/t6;->q:Lc/t/m/g/t6$c;

    return-void
.end method

.method public a(Lcom/tencent/map/geolocation/TencentLocationRequest;)V
    .locals 0

    .line 9
    iput-object p1, p0, Lc/t/m/g/t6;->h:Lcom/tencent/map/geolocation/TencentLocationRequest;

    .line 10
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getRequestLevel()I

    move-result p1

    iput p1, p0, Lc/t/m/g/t6;->m:I

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .locals 0

    .line 7
    iput-object p1, p0, Lc/t/m/g/t6;->n:Ljava/lang/String;

    return-void
.end method

.method public final a(Ljava/lang/String;Lc/t/m/g/g7;ILc/t/m/g/f7;)V
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p4

    const-string v3, "coarse"

    const-string v4, ""

    const-string v5, "TxNetworkProvider"

    const-string v6, "response: "

    const-string v7, "cost:"

    const-string v8, "url: "

    const-string v9, "nlp location extras:"

    .line 41
    :try_start_0
    new-instance v12, Landroid/location/Location;

    iget-object v13, v2, Lc/t/m/g/f7;->a:Landroid/location/Location;

    invoke-direct {v12, v13}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    .line 42
    invoke-virtual {v12}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    if-eqz v13, :cond_0

    :try_start_1
    const-string v14, "lat"

    .line 45
    invoke-virtual {v13, v14}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v14
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const-wide/16 v16, 0x0

    :try_start_2
    const-string v10, "lng"

    .line 46
    invoke-virtual {v13, v10}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v10
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object/from16 v18, v4

    move-wide v10, v14

    move-wide/from16 v6, v16

    goto/16 :goto_4

    :catchall_1
    move-exception v0

    const-wide/16 v16, 0x0

    move-object/from16 v18, v4

    goto/16 :goto_3

    :cond_0
    const-wide/16 v16, 0x0

    move-wide/from16 v10, v16

    move-wide v14, v10

    .line 48
    :goto_0
    :try_start_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v13

    if-eqz v13, :cond_1

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v14, v15}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v9, ","

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v5, v9}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    cmpl-double v9, v14, v16

    if-nez v9, :cond_3

    cmpl-double v9, v10, v16

    if-nez v9, :cond_3

    .line 50
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "defl error"

    invoke-static {v5, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    :cond_2
    iget-object v0, v1, Lc/t/m/g/t6;->q:Lc/t/m/g/t6$c;

    if-eqz v0, :cond_10

    .line 53
    sget-object v6, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    iget v7, v1, Lc/t/m/g/t6;->p:I

    invoke-interface {v0, v6, v7}, Lc/t/m/g/t6$c;->a(Lc/t/m/g/v7;I)V

    return-void

    .line 58
    :cond_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-static {v5, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    :cond_4
    sget-boolean v9, Lc/t/m/g/m6;->e:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    const-string v13, "GBK"

    if-eqz v9, :cond_6

    .line 64
    :try_start_4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v9

    if-eqz v9, :cond_5

    const-string v9, "current is iot"

    invoke-static {v5, v9}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    :cond_5
    invoke-virtual {v0, v13}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/n8;->a([B)[B

    move-result-object v0

    move/from16 v9, p3

    .line 66
    invoke-virtual {v1, v0, v9}, Lc/t/m/g/t6;->a([BI)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v18, v4

    const/4 v4, 0x1

    goto :goto_1

    :cond_6
    move/from16 v9, p3

    .line 69
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v16

    if-eqz v16, :cond_7

    const-string v9, "current is not iot"

    invoke-static {v5, v9}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 70
    :cond_7
    invoke-virtual {v0, v13}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/n8;->a([B)[B

    move-result-object v0

    .line 72
    invoke-static {}, Lc/t/m/g/v5;->c()Lc/t/m/g/v5;

    move-result-object v9

    invoke-virtual {v9}, Lc/t/m/g/v5;->g()Lc/t/m/g/h3;

    move-result-object v9

    .line 74
    invoke-static {}, Lc/t/m/g/v5;->c()Lc/t/m/g/v5;

    move-result-object v13

    invoke-virtual {v13}, Lc/t/m/g/v5;->d()[B

    move-result-object v13
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    move-object/from16 v18, v4

    const/4 v4, 0x0

    .line 76
    :try_start_5
    invoke-interface {v9, v0, v13, v4}, Lc/t/m/g/h3;->a([B[BZ)[B

    move-result-object v0

    .line 77
    invoke-static/range {p3 .. p3}, Lc/t/m/g/m6;->a(I)Ljava/lang/String;

    move-result-object v9

    .line 80
    :goto_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v13

    if-eqz v13, :cond_8

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    :cond_8
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v16

    .line 82
    iget-object v8, v1, Lc/t/m/g/t6;->a:Lc/t/m/g/v5;

    const/4 v13, 0x1

    invoke-virtual {v8, v9, v0, v13, v4}, Lc/t/m/g/v5;->a(Ljava/lang/String;[BZZ)Landroid/os/Bundle;

    move-result-object v0

    const-string v4, "result"

    .line 83
    invoke-virtual {v0, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 84
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sub-long v8, v8, v16

    .line 85
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_9

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ",result:"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    if-nez v0, :cond_a

    move-object/from16 v0, v18

    .line 88
    :cond_a
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_b

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    :cond_b
    new-instance v4, Lc/t/m/g/v7$b;

    invoke-direct {v4}, Lc/t/m/g/v7$b;-><init>()V

    .line 91
    invoke-virtual {v4, v0}, Lc/t/m/g/v7$b;->a(Ljava/lang/String;)Lc/t/m/g/v7$b;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/v7$b;->a()Lc/t/m/g/v7;

    move-result-object v0

    .line 97
    new-instance v4, Lc/t/m/g/v7$b;

    invoke-direct {v4}, Lc/t/m/g/v7$b;-><init>()V

    .line 98
    invoke-virtual {v4, v0}, Lc/t/m/g/v7$b;->a(Lc/t/m/g/v7;)Lc/t/m/g/v7$b;

    move-result-object v0

    .line 99
    invoke-virtual {v0, v3}, Lc/t/m/g/v7$b;->b(Ljava/lang/String;)Lc/t/m/g/v7$b;

    move-result-object v0

    iget v4, v1, Lc/t/m/g/t6;->m:I

    .line 100
    invoke-virtual {v0, v4}, Lc/t/m/g/v7$b;->a(I)Lc/t/m/g/v7$b;

    move-result-object v0

    .line 101
    invoke-virtual {v12}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v0, v4}, Lc/t/m/g/v7$b;->a(Landroid/os/Bundle;)Lc/t/m/g/v7$b;

    move-result-object v0

    new-instance v4, Landroid/location/Location;

    iget-object v6, v2, Lc/t/m/g/f7;->a:Landroid/location/Location;

    invoke-direct {v4, v6}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    .line 102
    invoke-virtual {v0, v4}, Lc/t/m/g/v7$b;->a(Landroid/location/Location;)Lc/t/m/g/v7$b;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/v7$b;->a()Lc/t/m/g/v7;

    move-result-object v0

    .line 103
    invoke-virtual {v12, v14, v15}, Landroid/location/Location;->setLatitude(D)V

    .line 104
    invoke-virtual {v12, v10, v11}, Landroid/location/Location;->setLongitude(D)V

    .line 105
    invoke-virtual {v0}, Lc/t/m/g/v7;->c()V

    .line 106
    invoke-virtual {v0, v12}, Lc/t/m/g/v7;->b(Landroid/location/Location;)V

    .line 107
    iget-object v4, v1, Lc/t/m/g/t6;->q:Lc/t/m/g/t6$c;

    if-eqz v4, :cond_10

    .line 109
    iget v6, v1, Lc/t/m/g/t6;->p:I

    invoke-interface {v4, v0, v6}, Lc/t/m/g/t6$c;->a(Lc/t/m/g/v7;I)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    return-void

    :catchall_2
    move-exception v0

    goto :goto_2

    :catchall_3
    move-exception v0

    move-object/from16 v18, v4

    :goto_2
    move-wide v6, v10

    move-wide v10, v14

    goto :goto_4

    :catchall_4
    move-exception v0

    move-object/from16 v18, v4

    const-wide/16 v16, 0x0

    :goto_3
    move-wide/from16 v6, v16

    move-wide v10, v6

    .line 113
    :goto_4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_c

    move-object/from16 v4, v18

    invoke-static {v5, v4, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 116
    :cond_c
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "net error , just update coordinate"

    invoke-static {v5, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 118
    :cond_d
    new-instance v0, Landroid/location/Location;

    iget-object v4, v2, Lc/t/m/g/f7;->a:Landroid/location/Location;

    invoke-direct {v0, v4}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    .line 119
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_e

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "origin loc 1: "

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 121
    :cond_e
    new-instance v4, Lc/t/m/g/v7$b;

    invoke-direct {v4}, Lc/t/m/g/v7$b;-><init>()V

    .line 122
    invoke-virtual {v4, v3}, Lc/t/m/g/v7$b;->b(Ljava/lang/String;)Lc/t/m/g/v7$b;

    move-result-object v3

    iget v4, v1, Lc/t/m/g/t6;->m:I

    .line 123
    invoke-virtual {v3, v4}, Lc/t/m/g/v7$b;->a(I)Lc/t/m/g/v7$b;

    move-result-object v3

    .line 124
    invoke-virtual {v0}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v3, v4}, Lc/t/m/g/v7$b;->a(Landroid/os/Bundle;)Lc/t/m/g/v7$b;

    move-result-object v3

    new-instance v4, Landroid/location/Location;

    iget-object v2, v2, Lc/t/m/g/f7;->a:Landroid/location/Location;

    invoke-direct {v4, v2}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    .line 125
    invoke-virtual {v3, v4}, Lc/t/m/g/v7$b;->a(Landroid/location/Location;)Lc/t/m/g/v7$b;

    move-result-object v2

    invoke-virtual {v2}, Lc/t/m/g/v7$b;->a()Lc/t/m/g/v7;

    move-result-object v2

    .line 126
    invoke-virtual {v0, v10, v11}, Landroid/location/Location;->setLatitude(D)V

    .line 127
    invoke-virtual {v0, v6, v7}, Landroid/location/Location;->setLongitude(D)V

    .line 128
    invoke-virtual {v2}, Lc/t/m/g/v7;->c()V

    .line 129
    invoke-virtual {v2, v0}, Lc/t/m/g/v7;->b(Landroid/location/Location;)V

    .line 130
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_f

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "origin loc 2: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 131
    :cond_f
    iget-object v0, v1, Lc/t/m/g/t6;->q:Lc/t/m/g/t6$c;

    if-eqz v0, :cond_10

    .line 133
    iget v3, v1, Lc/t/m/g/t6;->p:I

    invoke-interface {v0, v2, v3}, Lc/t/m/g/t6$c;->a(Lc/t/m/g/v7;I)V

    :cond_10
    return-void
.end method

.method public a(Z)V
    .locals 0

    .line 6
    iput-boolean p1, p0, Lc/t/m/g/t6;->l:Z

    return-void
.end method

.method public a()Z
    .locals 5

    .line 11
    iget v0, p0, Lc/t/m/g/t6;->b:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 14
    :cond_0
    iget-object v0, p0, Lc/t/m/g/t6;->i:[B

    monitor-enter v0

    .line 15
    :try_start_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "TxNetworkProvider"

    const-string v3, "send msg to MSG_ID_Stop"

    invoke-static {v2, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 16
    :cond_1
    iget-object v2, p0, Lc/t/m/g/t6;->f:Lc/t/m/g/t6$b;

    const/16 v3, 0x3ea

    const/4 v4, 0x0

    invoke-static {v2, v3, v1, v1, v4}, Lc/t/m/g/n4;->b(Landroid/os/Handler;IIILjava/lang/Object;)Z

    const/4 v1, 0x1

    .line 17
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v1

    .line 18
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public b(I)V
    .locals 0

    .line 3
    iput p1, p0, Lc/t/m/g/t6;->p:I

    return-void
.end method

.method public final b(Landroid/location/Location;)V
    .locals 8

    .line 17
    new-instance v0, Lc/t/m/g/f7;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-object v7, Lc/t/m/g/f7$a;->a:Lc/t/m/g/f7$a;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v4, 0x0

    move-object v1, p1

    invoke-direct/range {v0 .. v7}, Lc/t/m/g/f7;-><init>(Landroid/location/Location;JIIILc/t/m/g/f7$a;)V

    .line 19
    new-instance v1, Lc/t/m/g/g7;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v3, v0

    move-object v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct/range {v0 .. v5}, Lc/t/m/g/g7;-><init>(Lc/t/m/g/k7;Lc/t/m/g/e7;Lc/t/m/g/f7;Ljava/util/List;Ljava/util/List;)V

    move-object v1, v0

    move-object v0, v3

    .line 20
    iget v2, p0, Lc/t/m/g/t6;->m:I

    iget-object v3, p0, Lc/t/m/g/t6;->n:Ljava/lang/String;

    iget-object v4, p0, Lc/t/m/g/t6;->a:Lc/t/m/g/v5;

    const/4 v7, 0x0

    const/4 v5, 0x1

    invoke-virtual/range {v1 .. v7}, Lc/t/m/g/g7;->a(ILjava/lang/String;Lc/t/m/g/v5;ZZZ)Ljava/lang/String;

    move-result-object p1

    .line 22
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    const-string v3, "TxNetworkProvider"

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "nlp json = "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_2

    .line 23
    invoke-static {p1}, Lc/t/m/g/m8;->a(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 33
    :cond_1
    iget v2, p0, Lc/t/m/g/t6;->o:I

    invoke-virtual {p0, p1, v1, v2, v0}, Lc/t/m/g/t6;->a(Ljava/lang/String;Lc/t/m/g/g7;ILc/t/m/g/f7;)V

    return-void

    .line 26
    :cond_2
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "handleMessage: bad json "

    invoke-static {v3, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    :cond_3
    iget-object p1, p0, Lc/t/m/g/t6;->q:Lc/t/m/g/t6$c;

    if-eqz p1, :cond_4

    .line 29
    sget-object v0, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    iget v1, p0, Lc/t/m/g/t6;->p:I

    invoke-interface {p1, v0, v1}, Lc/t/m/g/t6$c;->a(Lc/t/m/g/v7;I)V

    :cond_4
    return-void
.end method

.method public b()Z
    .locals 6

    .line 4
    iget v0, p0, Lc/t/m/g/t6;->b:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    return v1

    .line 7
    :cond_0
    iget-object v0, p0, Lc/t/m/g/t6;->i:[B

    monitor-enter v0

    .line 8
    :try_start_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "TxNetworkProvider"

    const-string v4, "send msg to MSG_ID_START "

    invoke-static {v3, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 9
    :cond_1
    invoke-virtual {p0}, Lc/t/m/g/t6;->c()Z

    move-result v3

    if-nez v3, :cond_2

    .line 11
    iget-object v3, p0, Lc/t/m/g/t6;->f:Lc/t/m/g/t6$b;

    const/16 v4, 0x3e9

    const/4 v5, 0x0

    invoke-static {v3, v4, v1, v1, v5}, Lc/t/m/g/n4;->b(Landroid/os/Handler;IIILjava/lang/Object;)Z

    .line 13
    iget-object v1, p0, Lc/t/m/g/t6;->f:Lc/t/m/g/t6$b;

    const/16 v3, 0x3eb

    const-wide/16 v4, 0xbb8

    invoke-static {v1, v3, v4, v5}, Lc/t/m/g/n4;->a(Landroid/os/Handler;IJ)Z

    .line 15
    :cond_2
    monitor-exit v0

    return v2

    :catchall_0
    move-exception v1

    .line 16
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public c()Z
    .locals 12

    const-string v0, "TxNetworkProvider"

    const/4 v1, 0x0

    .line 2
    :try_start_0
    iget-boolean v2, p0, Lc/t/m/g/t6;->l:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_0

    iget-object v2, p0, Lc/t/m/g/t6;->h:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-static {v2, v3}, Lc/t/m/g/p6;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;Z)Landroid/location/Location;

    move-result-object v2

    goto :goto_0

    :cond_0
    iget-object v2, p0, Lc/t/m/g/t6;->h:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-static {v2, v1}, Lc/t/m/g/p6;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;Z)Landroid/location/Location;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    const/high16 v4, 0x41a00000    # 20.0f

    const-wide/16 v5, 0x4e20

    const-string v7, "nlp use gpsCache:"

    if-eqz v2, :cond_2

    .line 3
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v2}, Landroid/location/Location;->getTime()J

    move-result-wide v10

    sub-long/2addr v8, v10

    cmp-long v10, v8, v5

    if-gez v10, :cond_2

    .line 4
    new-instance v5, Landroid/location/Location;

    invoke-direct {v5, v2}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    .line 5
    invoke-virtual {v5, v4}, Landroid/location/Location;->setAccuracy(F)V

    .line 6
    invoke-virtual {p0, v5}, Lc/t/m/g/t6;->b(Landroid/location/Location;)V

    .line 7
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return v3

    .line 10
    :cond_2
    iget-object v2, p0, Lc/t/m/g/t6;->a:Lc/t/m/g/v5;

    invoke-static {v2}, Lc/t/m/g/o6;->a(Lc/t/m/g/v5;)V

    .line 11
    iget-boolean v2, p0, Lc/t/m/g/t6;->l:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lc/t/m/g/t6;->h:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-static {v2, v3}, Lc/t/m/g/p6;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;Z)Landroid/location/Location;

    move-result-object v2

    goto :goto_1

    :cond_3
    iget-object v2, p0, Lc/t/m/g/t6;->h:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-static {v2, v1}, Lc/t/m/g/p6;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;Z)Landroid/location/Location;

    move-result-object v2

    :goto_1
    if-eqz v2, :cond_5

    .line 12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-virtual {v2}, Landroid/location/Location;->getTime()J

    move-result-wide v10

    sub-long/2addr v8, v10

    cmp-long v10, v8, v5

    if-gez v10, :cond_5

    .line 13
    new-instance v5, Landroid/location/Location;

    invoke-direct {v5, v2}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    .line 14
    invoke-virtual {v5, v4}, Landroid/location/Location;->setAccuracy(F)V

    .line 15
    invoke-virtual {p0, v5}, Lc/t/m/g/t6;->b(Landroid/location/Location;)V

    .line 16
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    return v3

    :catchall_0
    nop

    .line 21
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_5

    const-string v2, "nlp use gpsCache error"

    invoke-static {v0, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return v1
.end method

.class public Lc/t/m/g/p6;
.super Ljava/lang/Object;
.source "TML"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lc/t/m/g/p6$e;,
        Lc/t/m/g/p6$f;,
        Lc/t/m/g/p6$c;,
        Lc/t/m/g/p6$d;
    }
.end annotation


# static fields
.field public static h0:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final i0:Lcom/tencent/map/geolocation/TencentLocationListener;


# instance fields
.field public A:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/map/geolocation/TencentLocationListener;",
            ">;"
        }
    .end annotation
.end field

.field public B:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/tencent/map/geolocation/TencentLocationListener;",
            ">;"
        }
    .end annotation
.end field

.field public C:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lc/t/m/g/p6$e;",
            ">;"
        }
    .end annotation
.end field

.field public D:J

.field public volatile E:J

.field public F:I

.field public volatile G:I

.field public H:J

.field public final I:Ljava/lang/Object;

.field public final J:Lcom/tencent/map/geolocation/TencentLocationRequest;

.field public final K:Lcom/tencent/map/geolocation/TencentLocationRequest;

.field public L:J

.field public M:Lc/t/m/g/v7;

.field public N:D

.field public O:D

.field public P:Lc/t/m/g/v7;

.field public Q:I

.field public R:J

.field public volatile S:Lc/t/m/g/p6$d;

.field public T:Ljava/lang/String;

.field public U:Lc/t/m/g/b;

.field public V:I

.field public W:J

.field public X:Z

.field public Y:Z

.field public Z:I

.field public a:I

.field public a0:Ljava/lang/String;

.field public b:I

.field public b0:J

.field public c:Lc/t/m/g/p6$c;

.field public c0:J

.field public d:Lc/t/m/g/p6$f;

.field public final d0:[B

.field public e:Landroid/os/Handler;

.field public final e0:Lc/t/m/g/k2;

.field public f:Z

.field public f0:Ljava/lang/String;

.field public g:Lc/t/m/g/l6;

.field public volatile g0:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lc/t/m/g/e7;",
            ">;"
        }
    .end annotation
.end field

.field public h:Lc/t/m/g/r6;

.field public i:Z

.field public j:Lc/t/m/g/o6;

.field public k:Lc/t/m/g/t6;

.field public l:Lc/t/m/g/a7;

.field public m:Lc/t/m/g/n6;

.field public n:Lc/t/m/g/j6;

.field public o:Lc/t/m/g/q6;

.field public p:Lc/t/m/g/w6;

.field public q:Lc/t/m/g/u6;

.field public volatile r:I

.field public s:Z

.field public t:Lc/t/m/g/y6;

.field public u:Lc/t/m/g/e7;

.field public v:Lc/t/m/g/k7;

.field public w:Lc/t/m/g/k7;

.field public x:Lc/t/m/g/f7;

.field public final y:Lc/t/m/g/v5;

.field public z:Lc/t/m/g/w5;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Lc/t/m/g/p6;->h0:Landroid/util/SparseArray;

    const/4 v1, 0x0

    const-string v2, "OK"

    .line 7
    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 8
    sget-object v0, Lc/t/m/g/p6;->h0:Landroid/util/SparseArray;

    const/4 v1, 0x1

    const-string v2, "ERROR_NETWORK"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 9
    sget-object v0, Lc/t/m/g/p6;->h0:Landroid/util/SparseArray;

    const/4 v1, 0x2

    const-string v2, "ERROR_NOCELL&WIFI_LOCATIONSWITCHOFF"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 10
    sget-object v0, Lc/t/m/g/p6;->h0:Landroid/util/SparseArray;

    const/4 v1, 0x4

    const-string v2, "DEFLECT_FAILED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 11
    sget-object v0, Lc/t/m/g/p6;->h0:Landroid/util/SparseArray;

    const/16 v1, 0x194

    const-string v2, "ERROR_SERVER_NOT_LOCATION"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 19
    new-instance v0, Lc/t/m/g/p6$a;

    invoke-direct {v0}, Lc/t/m/g/p6$a;-><init>()V

    sput-object v0, Lc/t/m/g/p6;->i0:Lcom/tencent/map/geolocation/TencentLocationListener;

    return-void
.end method

.method public constructor <init>(Lc/t/m/g/v5;)V
    .locals 8

    const-string v0, "TencentLocationSDK"

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, -0x1

    .line 2
    iput v1, p0, Lc/t/m/g/p6;->a:I

    const/4 v1, 0x1

    .line 27
    iput v1, p0, Lc/t/m/g/p6;->b:I

    const-wide/16 v2, 0x0

    .line 62
    iput-wide v2, p0, Lc/t/m/g/p6;->D:J

    .line 63
    iput-wide v2, p0, Lc/t/m/g/p6;->E:J

    const/4 v4, 0x0

    .line 64
    iput v4, p0, Lc/t/m/g/p6;->F:I

    .line 72
    iput v4, p0, Lc/t/m/g/p6;->G:I

    .line 75
    new-instance v5, Ljava/lang/Object;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v5, p0, Lc/t/m/g/p6;->I:Ljava/lang/Object;

    .line 76
    invoke-static {}, Lcom/tencent/map/geolocation/TencentLocationRequest;->create()Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v5

    iput-object v5, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    .line 77
    invoke-static {}, Lcom/tencent/map/geolocation/TencentLocationRequest;->create()Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v5

    iput-object v5, p0, Lc/t/m/g/p6;->K:Lcom/tencent/map/geolocation/TencentLocationRequest;

    .line 78
    iput-wide v2, p0, Lc/t/m/g/p6;->L:J

    const/16 v5, 0x194

    .line 92
    iput v5, p0, Lc/t/m/g/p6;->Q:I

    .line 99
    sget-object v5, Lc/t/m/g/p6$d;->d:Lc/t/m/g/p6$d;

    iput-object v5, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    const/4 v5, 0x0

    .line 102
    iput-object v5, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    .line 103
    iput v4, p0, Lc/t/m/g/p6;->V:I

    .line 104
    iput-wide v2, p0, Lc/t/m/g/p6;->W:J

    .line 108
    iput-boolean v4, p0, Lc/t/m/g/p6;->X:Z

    .line 110
    iput-boolean v4, p0, Lc/t/m/g/p6;->Y:Z

    .line 112
    iput v4, p0, Lc/t/m/g/p6;->Z:I

    .line 114
    iput-object v5, p0, Lc/t/m/g/p6;->a0:Ljava/lang/String;

    .line 116
    iput-wide v2, p0, Lc/t/m/g/p6;->b0:J

    .line 117
    iput-wide v2, p0, Lc/t/m/g/p6;->c0:J

    .line 394
    new-array v2, v4, [B

    iput-object v2, p0, Lc/t/m/g/p6;->d0:[B

    .line 1133
    new-instance v2, Lc/t/m/g/p6$b;

    invoke-direct {v2, p0}, Lc/t/m/g/p6$b;-><init>(Lc/t/m/g/p6;)V

    iput-object v2, p0, Lc/t/m/g/p6;->e0:Lc/t/m/g/k2;

    .line 1273
    const-string v2, ""

    iput-object v2, p0, Lc/t/m/g/p6;->f0:Ljava/lang/String;

    .line 1274
    iput v4, p0, Lc/t/m/g/p6;->r:I

    .line 1275
    iput-object p1, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    .line 1277
    invoke-static {}, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->isLoadLibraryEnabled()Z

    move-result v3

    if-eqz v3, :cond_2

    :try_start_0
    const-string v3, "tencentloc"

    .line 1279
    invoke-static {v3}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 1285
    iput-boolean v1, p0, Lc/t/m/g/p6;->s:Z

    :try_start_1
    const-string v3, "jnirtk"

    .line 1287
    invoke-static {v3}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 1288
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "load jnirtk library success"

    invoke-static {v0, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    .line 1290
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_0

    const-string v6, "load jnirtk library failed"

    invoke-static {v0, v6, v3}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1291
    :cond_0
    iput-boolean v4, p0, Lc/t/m/g/p6;->s:Z

    goto :goto_0

    :catchall_1
    move-exception p1

    .line 1292
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "load library"

    invoke-static {v0, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_1
    const/4 p1, 0x3

    .line 1293
    iput p1, p0, Lc/t/m/g/p6;->r:I

    return-void

    .line 1307
    :cond_2
    :goto_0
    iget-boolean v0, p0, Lc/t/m/g/p6;->s:Z

    const-string v3, "TxLocationManagerImpl"

    if-eqz v0, :cond_4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v6, 0x18

    if-lt v0, v6, :cond_3

    invoke-static {}, Lc/t/m/g/w0;->b()Z

    move-result v0

    if-nez v0, :cond_4

    .line 1308
    :cond_3
    iput-boolean v4, p0, Lc/t/m/g/p6;->s:Z

    .line 1309
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "SDK level "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", isArm64 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/w0;->b()Z

    move-result v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, ", not support rtk"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 1312
    :cond_4
    iget-object v0, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v0}, Lc/t/m/g/v5;->a()Lc/t/m/g/w5;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    .line 1314
    :try_start_2
    invoke-static {}, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->getExtraKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    .line 1315
    iget-object v0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-static {}, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->getExtraKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lc/t/m/g/w5;->d(Ljava/lang/String;)V

    goto :goto_1

    .line 1316
    :cond_5
    invoke-static {}, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->getKey()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    .line 1317
    iget-object v0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-static {}, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->getKey()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lc/t/m/g/w5;->d(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    .line 1320
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_6

    const-string v6, "setKey"

    const-string v7, "setKey error"

    invoke-static {v6, v7, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_6
    :goto_1
    const-string v0, "7.6.1.3.official_1-250818"

    .line 1322
    invoke-static {v0}, Lc/t/m/g/v4;->a(Ljava/lang/String;)V

    .line 1323
    iget-object v0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v0}, Lc/t/m/g/w5;->j()Ljava/lang/String;

    move-result-object v0

    .line 1324
    invoke-virtual {p0, v0}, Lc/t/m/g/p6;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lc/t/m/g/p6;->T:Ljava/lang/String;

    .line 1325
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_7

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "mAppId: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lc/t/m/g/p6;->T:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 1326
    :cond_7
    iget-object v6, p0, Lc/t/m/g/p6;->T:Ljava/lang/String;

    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    const/4 v7, 0x2

    if-eqz v6, :cond_9

    .line 1327
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_8

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "requestLocationUpdates: illegal key ["

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 1328
    :cond_8
    iput v7, p0, Lc/t/m/g/p6;->r:I

    return-void

    .line 1331
    :cond_9
    iget-object v0, p0, Lc/t/m/g/p6;->T:Ljava/lang/String;

    invoke-static {v0}, Lc/t/m/g/u5;->a(Ljava/lang/String;)V

    .line 1332
    sget-object v0, Lc/t/m/g/l;->m:Lc/t/m/g/a;

    iget-object v3, p0, Lc/t/m/g/p6;->T:Ljava/lang/String;

    invoke-virtual {v0, v3}, Lc/t/m/g/a;->b(Ljava/lang/String;)Lc/t/m/g/a;

    .line 1333
    iget-object v0, p0, Lc/t/m/g/p6;->T:Ljava/lang/String;

    sput-object v0, Lc/t/m/g/m6;->b:Ljava/lang/String;

    .line 1336
    :try_start_3
    invoke-static {}, Lc/t/m/g/l8;->a()Ljava/util/HashMap;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/q0;->a(Ljava/util/HashMap;)V

    .line 1337
    invoke-static {}, Lc/t/m/g/x3;->a()Landroid/content/Context;

    move-result-object v0

    const-string v3, "txsdk_official"

    const-string v6, "7.6.1.3.official_1"

    invoke-static {v0, v3, v6}, Lc/t/m/g/q0;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 1339
    iget-object v0, p0, Lc/t/m/g/p6;->T:Ljava/lang/String;

    invoke-static {v0}, Lc/t/m/g/q0;->a(Ljava/lang/String;)V

    .line 1340
    invoke-static {}, Lc/t/m/g/q0;->i()Lc/t/m/g/q0;

    move-result-object v0

    const-string v3, "SET_CC_USE_HTTPS"

    const-string v6, "true"

    invoke-virtual {v0, v3, v6}, Lc/t/m/g/q0;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 1342
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_a

    const-string v3, "TXCC"

    invoke-static {v3, v2, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1347
    :cond_a
    :goto_2
    invoke-static {}, Lc/t/m/g/i2;->a()Lc/t/m/g/i2;

    move-result-object v0

    iget-object v2, p0, Lc/t/m/g/p6;->e0:Lc/t/m/g/k2;

    invoke-virtual {v0, v2}, Lc/t/m/g/i2;->a(Lc/t/m/g/k2;)V

    .line 1348
    new-instance v0, Lc/t/m/g/y6;

    const/16 v2, 0xa

    const/4 v3, 0x4

    invoke-direct {v0, v2, v3}, Lc/t/m/g/y6;-><init>(II)V

    iput-object v0, p0, Lc/t/m/g/p6;->t:Lc/t/m/g/y6;

    .line 1349
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/p6;->B:Ljava/util/List;

    .line 1350
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    .line 1351
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/p6;->C:Ljava/util/List;

    .line 1353
    new-instance v0, Lc/t/m/g/q6;

    iget-object v2, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-direct {v0, v2}, Lc/t/m/g/q6;-><init>(Lc/t/m/g/v5;)V

    iput-object v0, p0, Lc/t/m/g/p6;->o:Lc/t/m/g/q6;

    .line 1354
    new-instance v0, Lc/t/m/g/w6;

    invoke-direct {v0}, Lc/t/m/g/w6;-><init>()V

    iput-object v0, p0, Lc/t/m/g/p6;->p:Lc/t/m/g/w6;

    .line 1355
    new-instance v0, Lc/t/m/g/u6;

    iget-object v2, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-direct {v0, v2}, Lc/t/m/g/u6;-><init>(Lc/t/m/g/v5;)V

    iput-object v0, p0, Lc/t/m/g/p6;->q:Lc/t/m/g/u6;

    .line 1357
    iget-object v0, p1, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-static {v0}, Lc/t/m/g/n6;->a(Landroid/content/Context;)Lc/t/m/g/n6;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/p6;->m:Lc/t/m/g/n6;

    .line 1360
    :try_start_4
    new-instance v0, Lc/t/m/g/j6;

    iget-object v2, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    iget-object v2, v2, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-direct {v0, v2}, Lc/t/m/g/j6;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lc/t/m/g/p6;->n:Lc/t/m/g/j6;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    goto :goto_3

    .line 1362
    :catch_1
    iput-object v5, p0, Lc/t/m/g/p6;->n:Lc/t/m/g/j6;

    .line 1365
    :goto_3
    iput-boolean v1, p0, Lc/t/m/g/p6;->i:Z

    .line 1367
    iput-object v5, p0, Lc/t/m/g/p6;->g:Lc/t/m/g/l6;

    .line 1369
    invoke-virtual {p0}, Lc/t/m/g/p6;->g()Lc/t/m/g/a7;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    .line 1370
    invoke-virtual {p0}, Lc/t/m/g/p6;->e()Lc/t/m/g/r6;

    move-result-object v2

    iput-object v2, p0, Lc/t/m/g/p6;->h:Lc/t/m/g/r6;

    .line 1371
    invoke-virtual {p0}, Lc/t/m/g/p6;->d()Lc/t/m/g/o6;

    move-result-object v3

    iput-object v3, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    .line 1372
    invoke-virtual {p0}, Lc/t/m/g/p6;->f()Lc/t/m/g/t6;

    move-result-object v5

    iput-object v5, p0, Lc/t/m/g/p6;->k:Lc/t/m/g/t6;

    new-array v6, v7, [Ljava/lang/Object;

    aput-object v3, v6, v4

    aput-object v5, v6, v1

    .line 1373
    invoke-static {v0, v2, v6}, Lc/t/m/g/i8;->a(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lc/t/m/g/p6;->f:Z

    .line 1392
    iget-boolean v0, p0, Lc/t/m/g/p6;->f:Z

    if-eqz v0, :cond_b

    .line 1393
    iput v1, p0, Lc/t/m/g/p6;->r:I

    return-void

    .line 1397
    :cond_b
    invoke-static {}, Lc/t/m/g/v1;->a()Lc/t/m/g/v1;

    move-result-object v0

    new-instance v1, Lc/t/m/g/u5;

    iget-object v2, p1, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-direct {v1, v2}, Lc/t/m/g/u5;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lc/t/m/g/v1;->a(Lc/t/m/g/x1;)V

    .line 1398
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lc/t/m/g/p6;->g0:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 1400
    iget-object v0, p0, Lc/t/m/g/p6;->T:Ljava/lang/String;

    invoke-static {v0}, Lc/t/m/g/v4;->b(Ljava/lang/String;)V

    .line 1401
    invoke-static {}, Lc/t/m/g/v1;->a()Lc/t/m/g/v1;

    move-result-object v0

    new-instance v1, Lc/t/m/g/u5;

    iget-object p1, p1, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-direct {v1, p1}, Lc/t/m/g/u5;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Lc/t/m/g/v1;->a(Lc/t/m/g/x1;)V

    return-void
.end method

.method public static synthetic A(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->K:Lcom/tencent/map/geolocation/TencentLocationRequest;

    return-object p0
.end method

.method public static synthetic B(Lc/t/m/g/p6;)Ljava/util/List;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->C:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic C(Lc/t/m/g/p6;)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/p6;->o()V

    return-void
.end method

.method public static synthetic D(Lc/t/m/g/p6;)Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->I:Ljava/lang/Object;

    return-object p0
.end method

.method public static synthetic E(Lc/t/m/g/p6;)Ljava/util/List;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic a(Lc/t/m/g/p6;I)I
    .locals 0

    .line 9
    iput p1, p0, Lc/t/m/g/p6;->G:I

    return p1
.end method

.method public static synthetic a(Lc/t/m/g/p6;J)J
    .locals 0

    .line 4
    iput-wide p1, p0, Lc/t/m/g/p6;->H:J

    return-wide p1
.end method

.method public static a(Lcom/tencent/map/geolocation/TencentLocationRequest;Z)Landroid/location/Location;
    .locals 1

    if-eqz p0, :cond_1

    .line 657
    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isAllowGPS()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isAllowCache()Z

    move-result p0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_0

    .line 658
    sget-object p0, Lc/t/m/g/o6;->N:Landroid/location/Location;

    return-object p0

    :cond_0
    sget-object p0, Lc/t/m/g/o6;->M:Landroid/location/Location;

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static synthetic a()Landroid/util/SparseArray;
    .locals 1

    .line 13
    sget-object v0, Lc/t/m/g/p6;->h0:Landroid/util/SparseArray;

    return-object v0
.end method

.method public static synthetic a(Lc/t/m/g/p6;Lc/t/m/g/k7;)Lc/t/m/g/k7;
    .locals 0

    .line 7
    iput-object p1, p0, Lc/t/m/g/p6;->w:Lc/t/m/g/k7;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/p6;)Lc/t/m/g/p6$d;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    return-object p0
.end method

.method public static synthetic a(Lc/t/m/g/p6;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 6
    iput-object p1, p0, Lc/t/m/g/p6;->a0:Ljava/lang/String;

    return-object p1
.end method

.method public static synthetic a(Lc/t/m/g/p6;Lc/t/m/g/e7;)V
    .locals 0

    .line 14
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->b(Lc/t/m/g/e7;)V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/p6;Lc/t/m/g/f7;)V
    .locals 0

    .line 8
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->b(Lc/t/m/g/f7;)V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/p6;Lc/t/m/g/v7;)V
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->a(Lc/t/m/g/v7;)V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/p6;Lc/t/m/g/v7;II)V
    .locals 0

    .line 3
    invoke-virtual {p0, p1, p2, p3}, Lc/t/m/g/p6;->a(Lc/t/m/g/v7;II)V

    return-void
.end method

.method public static synthetic a(Lc/t/m/g/p6;II)Z
    .locals 0

    .line 11
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/p6;->a(II)Z

    move-result p0

    return p0
.end method

.method public static synthetic a(Lc/t/m/g/p6;ILc/t/m/g/v7;)Z
    .locals 0

    .line 10
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/p6;->a(ILc/t/m/g/v7;)Z

    move-result p0

    return p0
.end method

.method public static synthetic a(Lc/t/m/g/p6;Lc/t/m/g/v7;Lcom/tencent/map/geolocation/TencentLocationRequest;)Z
    .locals 0

    .line 12
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/p6;->a(Lc/t/m/g/v7;Lcom/tencent/map/geolocation/TencentLocationRequest;)Z

    move-result p0

    return p0
.end method

.method public static synthetic a(Lc/t/m/g/p6;Z)Z
    .locals 0

    .line 5
    iput-boolean p1, p0, Lc/t/m/g/p6;->Y:Z

    return p1
.end method

.method public static synthetic b(Lc/t/m/g/p6;I)I
    .locals 0

    .line 5
    iput p1, p0, Lc/t/m/g/p6;->a:I

    return p1
.end method

.method public static synthetic b(Lc/t/m/g/p6;J)J
    .locals 0

    .line 2
    iput-wide p1, p0, Lc/t/m/g/p6;->R:J

    return-wide p1
.end method

.method public static synthetic b(Lc/t/m/g/p6;Lc/t/m/g/k7;)Lc/t/m/g/k7;
    .locals 0

    .line 4
    iput-object p1, p0, Lc/t/m/g/p6;->v:Lc/t/m/g/k7;

    return-object p1
.end method

.method public static synthetic b(Lc/t/m/g/p6;Lc/t/m/g/v7;)Lc/t/m/g/v7;
    .locals 0

    .line 3
    iput-object p1, p0, Lc/t/m/g/p6;->P:Lc/t/m/g/v7;

    return-object p1
.end method

.method public static synthetic b(Lc/t/m/g/p6;)Lcom/tencent/map/geolocation/TencentLocationRequest;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    return-object p0
.end method

.method public static synthetic b(Lc/t/m/g/p6;II)V
    .locals 0

    .line 6
    invoke-virtual {p0, p1, p2}, Lc/t/m/g/p6;->b(II)V

    return-void
.end method

.method public static synthetic c(Lc/t/m/g/p6;I)I
    .locals 0

    .line 2
    iput p1, p0, Lc/t/m/g/p6;->Z:I

    return p1
.end method

.method public static synthetic c(Lc/t/m/g/p6;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/p6;->E:J

    return-wide v0
.end method

.method public static synthetic c(Lc/t/m/g/p6;J)J
    .locals 0

    .line 4
    iput-wide p1, p0, Lc/t/m/g/p6;->L:J

    return-wide p1
.end method

.method public static synthetic c(Lc/t/m/g/p6;Lc/t/m/g/k7;)V
    .locals 0

    .line 3
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->b(Lc/t/m/g/k7;)V

    return-void
.end method

.method public static synthetic d(Lc/t/m/g/p6;)Lc/t/m/g/v7;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    return-object p0
.end method

.method public static synthetic d(Lc/t/m/g/p6;I)V
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->a(I)V

    return-void
.end method

.method public static synthetic e(Lc/t/m/g/p6;)I
    .locals 0

    .line 1
    iget p0, p0, Lc/t/m/g/p6;->Q:I

    return p0
.end method

.method public static synthetic f(Lc/t/m/g/p6;)Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/p6;->b()Z

    move-result p0

    return p0
.end method

.method public static synthetic g(Lc/t/m/g/p6;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/p6;->H:J

    return-wide v0
.end method

.method public static synthetic h(Lc/t/m/g/p6;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lc/t/m/g/p6;->Y:Z

    return p0
.end method

.method public static synthetic i(Lc/t/m/g/p6;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lc/t/m/g/p6;->X:Z

    return p0
.end method

.method public static synthetic j(Lc/t/m/g/p6;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/p6;->R:J

    return-wide v0
.end method

.method public static synthetic k(Lc/t/m/g/p6;)I
    .locals 0

    .line 1
    iget p0, p0, Lc/t/m/g/p6;->b:I

    return p0
.end method

.method public static synthetic l(Lc/t/m/g/p6;)Lc/t/m/g/g7;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/p6;->j()Lc/t/m/g/g7;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic m(Lc/t/m/g/p6;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->T:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic n(Lc/t/m/g/p6;)Lc/t/m/g/v5;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    return-object p0
.end method

.method public static synthetic o(Lc/t/m/g/p6;)Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->a0:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic p(Lc/t/m/g/p6;)Lc/t/m/g/u6;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->q:Lc/t/m/g/u6;

    return-object p0
.end method

.method public static synthetic q(Lc/t/m/g/p6;)Lc/t/m/g/b;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    return-object p0
.end method

.method public static synthetic r(Lc/t/m/g/p6;)I
    .locals 0

    .line 1
    iget p0, p0, Lc/t/m/g/p6;->G:I

    return p0
.end method

.method public static synthetic s(Lc/t/m/g/p6;)Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Lc/t/m/g/p6;->l()Z

    move-result p0

    return p0
.end method

.method public static synthetic t(Lc/t/m/g/p6;)Lc/t/m/g/w5;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    return-object p0
.end method

.method public static synthetic u(Lc/t/m/g/p6;)I
    .locals 0

    .line 1
    iget p0, p0, Lc/t/m/g/p6;->Z:I

    return p0
.end method

.method public static synthetic v(Lc/t/m/g/p6;)Ljava/util/List;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->B:Ljava/util/List;

    return-object p0
.end method

.method public static synthetic w(Lc/t/m/g/p6;)Lc/t/m/g/t6;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->k:Lc/t/m/g/t6;

    return-object p0
.end method

.method public static synthetic x(Lc/t/m/g/p6;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lc/t/m/g/p6;->L:J

    return-wide v0
.end method

.method public static synthetic y(Lc/t/m/g/p6;)Lc/t/m/g/j6;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->n:Lc/t/m/g/j6;

    return-object p0
.end method

.method public static synthetic z(Lc/t/m/g/p6;)Lc/t/m/g/p6$c;
    .locals 0

    .line 1
    iget-object p0, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    return-object p0
.end method


# virtual methods
.method public a(ILcom/tencent/map/geolocation/TencentLocationListener;)I
    .locals 1

    .line 130
    iget-object v0, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-static {v0}, Lc/t/m/g/i6;->a(Lc/t/m/g/v5;)Lc/t/m/g/i6;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lc/t/m/g/i6;->a(ILcom/tencent/map/geolocation/TencentLocationListener;)I

    move-result p1

    return p1
.end method

.method public a(Lcom/tencent/map/geolocation/TencentLocationRequest;Lcom/tencent/map/geolocation/TencentLocationListener;Landroid/os/Looper;)I
    .locals 9

    const-string v0, "TxLocManagerImpl#requestLocationUpdates"

    .line 15
    iget v1, p0, Lc/t/m/g/p6;->r:I

    if-eqz v1, :cond_2

    .line 16
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "requestLocationUpdates mSoAndKeyStatus: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lc/t/m/g/p6;->r:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result p1

    if-eqz p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "init error,"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p2, p0, Lc/t/m/g/p6;->r:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    .line 18
    :cond_1
    iget p1, p0, Lc/t/m/g/p6;->r:I

    return p1

    .line 21
    :cond_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "requestLocationUpdates reset(): "

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :cond_3
    invoke-virtual {p0}, Lc/t/m/g/p6;->n()V

    const/16 v1, 0x194

    .line 23
    iput v1, p0, Lc/t/m/g/p6;->Q:I

    const/4 v1, 0x0

    .line 24
    iput-object v1, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    .line 25
    iget-object v1, p0, Lc/t/m/g/p6;->I:Ljava/lang/Object;

    monitor-enter v1

    if-eqz p2, :cond_4

    .line 26
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    if-eqz v2, :cond_4

    sget-object v3, Lc/t/m/g/p6;->i0:Lcom/tencent/map/geolocation/TencentLocationListener;

    if-eq p2, v3, :cond_4

    .line 27
    invoke-interface {v2, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 29
    :cond_4
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "NetLocationImprove"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lc/t/m/g/m6;->c:Z

    .line 32
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "requestLocationUpdates isImproveNetLoc: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v2, Lc/t/m/g/m6;->c:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 35
    :cond_5
    sget-object v1, Lc/t/m/g/p6;->i0:Lcom/tencent/map/geolocation/TencentLocationListener;

    const/4 v2, 0x1

    if-ne p2, v1, :cond_9

    .line 36
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_6

    const-string v4, "requestLocationUpdates current is single request"

    invoke-static {v0, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    :cond_6
    iget-object v4, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    sget-object v5, Lc/t/m/g/p6$d;->d:Lc/t/m/g/p6$d;

    if-eq v4, v5, :cond_7

    iget-object v4, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    sget-object v5, Lc/t/m/g/p6$d;->c:Lc/t/m/g/p6$d;

    if-ne v4, v5, :cond_b

    .line 39
    :cond_7
    sget-object v4, Lc/t/m/g/p6$d;->c:Lc/t/m/g/p6$d;

    iput-object v4, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    .line 40
    sget-boolean v4, Lc/t/m/g/m6;->c:Z

    if-nez v4, :cond_8

    .line 41
    sput-boolean v2, Lc/t/m/g/p8;->d:Z

    goto :goto_0

    .line 43
    :cond_8
    sput-boolean v3, Lc/t/m/g/p8;->d:Z

    goto :goto_0

    .line 47
    :cond_9
    sget-object v4, Lc/t/m/g/p6$d;->a:Lc/t/m/g/p6$d;

    iput-object v4, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    .line 48
    sput-boolean v3, Lc/t/m/g/p8;->d:Z

    .line 50
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v4

    if-eqz v4, :cond_a

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "requestContinue,"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ",7.6.1.3.official_1_250818,"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/g5;->g()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/g5;->k()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    .line 51
    :cond_a
    iget-object v4, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-static {v0, v4}, Lc/t/m/g/b8;->a(Ljava/lang/String;Lc/t/m/g/v5;)V

    .line 53
    :cond_b
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_c

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "IS_SINGLE_REQUEST_LIMIT: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v5, Lc/t/m/g/p8;->d:Z

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 55
    :cond_c
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    if-eqz v4, :cond_d

    const-string v5, "LOCATION_URL_IOT"

    .line 56
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_d

    const-string v5, "LOCATION_URL_IOT"

    .line 57
    invoke-virtual {v4, v5}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "true"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d

    .line 58
    sput-boolean v2, Lc/t/m/g/m6;->e:Z

    .line 59
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_e

    const-string v4, "use LOCATION_URL_IOT"

    invoke-static {v0, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    .line 61
    :cond_d
    sput-boolean v3, Lc/t/m/g/m6;->e:Z

    .line 62
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_e

    const-string v4, "use LOCATION_URL"

    invoke-static {v0, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    :cond_e
    :goto_1
    iget-object v4, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-static {v4, p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->copy(Lcom/tencent/map/geolocation/TencentLocationRequest;Lcom/tencent/map/geolocation/TencentLocationRequest;)V

    .line 66
    iget-object v4, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v4}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isIndoorLocationMode()Z

    move-result v4

    if-eqz v4, :cond_f

    .line 67
    iput v2, p0, Lc/t/m/g/p6;->G:I

    .line 69
    :cond_f
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getGnssSource()I

    move-result v4

    iput v4, p0, Lc/t/m/g/p6;->F:I

    .line 70
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getGnssSource()I

    move-result v4

    invoke-static {v4}, Lc/t/m/g/v6;->a(I)V

    .line 71
    iget-object v4, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    if-eqz v4, :cond_12

    .line 72
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Lc/t/m/g/w5;->d(J)V

    .line 73
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_10

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "startLocTime begin set: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v5, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v5}, Lc/t/m/g/w5;->u()J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    :cond_10
    iget-object v4, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v4}, Lc/t/m/g/w5;->d()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v5}, Lc/t/m/g/w5;->e()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_11

    .line 75
    iget-object v4, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v4}, Lc/t/m/g/v5;->p()V

    .line 77
    :cond_11
    iget-object v4, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getQQ()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lc/t/m/g/w5;->h(Ljava/lang/String;)V

    .line 78
    iget-object v4, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getSmallAppKey()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lc/t/m/g/w5;->j(Ljava/lang/String;)V

    .line 79
    iget-object v4, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide v5

    iget-object v7, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v7}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isIndoorLocationMode()Z

    move-result v7

    invoke-virtual {p0}, Lc/t/m/g/p6;->m()Z

    move-result v8

    invoke-virtual {v4, v5, v6, v7, v8}, Lc/t/m/g/w5;->a(JZZ)V

    .line 80
    iget-object v4, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    iget-object v5, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    invoke-virtual {v4, v5}, Lc/t/m/g/w5;->a(Lc/t/m/g/p6$d;)V

    .line 82
    :cond_12
    iget-object v4, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v4}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide v4

    iput-wide v4, p0, Lc/t/m/g/p6;->E:J

    .line 83
    invoke-virtual {p0, p3}, Lc/t/m/g/p6;->b(Landroid/os/Looper;)V

    .line 84
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object p3

    iget-wide v4, p3, Lc/t/m/g/o8;->b:J

    const/16 p3, 0x3e9

    invoke-virtual {p0, p3, v4, v5}, Lc/t/m/g/p6;->a(IJ)V

    .line 85
    iget-object p3, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-static {p3}, Lc/t/m/g/o6;->a(Lc/t/m/g/v5;)V

    .line 86
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p3

    if-eqz p3, :cond_13

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v4, "requestLocationUpdates request:"

    invoke-direct {p3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v4}, Lcom/tencent/map/geolocation/TencentLocationRequest;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    :cond_13
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p3

    if-eqz p3, :cond_14

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v4, "requestLocationUpdates cost:"

    invoke-direct {p3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iget-object v6, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v6}, Lc/t/m/g/w5;->u()J

    move-result-wide v6

    sub-long/2addr v4, v6

    invoke-virtual {p3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-static {v0, p3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    if-ne p2, v1, :cond_15

    .line 89
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result p2

    if-eqz p2, :cond_16

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "sigLocRequest:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->toBriefString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Statistics"

    invoke-static {p2, p1}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 91
    :cond_15
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result p2

    if-eqz p2, :cond_16

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "conLocRequest:"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->toBriefString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Statistics"

    invoke-static {p2, p1}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 93
    :cond_16
    :goto_2
    invoke-static {}, Lc/t/m/g/f8;->f()Z

    move-result p1

    if-eqz p1, :cond_17

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "startLocTime:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    iget-object v1, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v1}, Lc/t/m/g/w5;->u()J

    move-result-wide v4

    sub-long/2addr p2, v4

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "Statistics"

    invoke-static {p2, p1}, Lc/t/m/g/f8;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    :cond_17
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v4, p0, Lc/t/m/g/p6;->W:J

    sub-long/2addr p1, v4

    const-wide/32 v4, 0x927c0

    cmp-long p3, p1, v4

    if-lez p3, :cond_18

    goto :goto_3

    :cond_18
    const/4 v2, 0x0

    :goto_3
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    .line 97
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_19

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "mOrderStatus(last one): "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p0, Lc/t/m/g/p6;->V:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ", exceed 10 mins: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "GpsNaviPro"

    invoke-static {p3, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    :cond_19
    iget-wide p2, p0, Lc/t/m/g/p6;->W:J

    const-wide/16 v4, 0x0

    cmp-long v1, p2, v4

    if-eqz v1, :cond_1a

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v2, :cond_1a

    .line 100
    iput v3, p0, Lc/t/m/g/p6;->V:I

    .line 102
    :cond_1a
    iget p1, p0, Lc/t/m/g/p6;->V:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "orderStatus"

    invoke-virtual {p0, p2, p1}, Lc/t/m/g/p6;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    iget-object p1, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getLocMode()I

    move-result p1

    const/16 p2, 0xa

    const/16 p3, 0x2edd

    if-ne p1, p2, :cond_1c

    iget-object p1, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isGpsFirst()Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 105
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_1b

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "send msg MSG_ID_TIME_OUT_CALLBACK(11997), GpsFirstTimeOut, send delayed "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {p2}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getGpsFirstTimeOut()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 106
    :cond_1b
    iget-object p1, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getGpsFirstTimeOut()I

    move-result p1

    int-to-long p1, p1

    invoke-virtual {p0, p3, p1, p2}, Lc/t/m/g/p6;->a(IJ)V

    goto :goto_4

    .line 107
    :cond_1c
    iget-object p1, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getLocMode()I

    move-result p1

    const/16 p2, 0xc

    if-ne p1, p2, :cond_1e

    .line 108
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_1d

    const-string p1, "ONLY_GPS_TIME_OUT MSG_ID_TIME_OUT_CALLBACK(11997) send delayed"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    const-wide/16 p1, 0x1f40

    .line 109
    invoke-virtual {p0, p3, p1, p2}, Lc/t/m/g/p6;->a(IJ)V

    .line 111
    :cond_1e
    :goto_4
    iget-object p1, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isEnableAntiMock()Z

    move-result p1

    .line 112
    invoke-static {p1}, Lc/t/m/g/e6;->a(Z)V

    return v3

    :catchall_0
    move-exception p1

    .line 113
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final a(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const-string v0, "extraKey is "

    .line 525
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    const-string v2, "TxLocationManagerImpl"

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "calcAppIdFromKey, key: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 526
    :cond_0
    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, ""

    const-string v5, "hh"

    const/4 v6, 0x0

    if-eqz v3, :cond_7

    .line 529
    :try_start_0
    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 530
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "fun_w"

    invoke-static {v5, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 531
    :cond_1
    aget-object v1, p1, v6

    invoke-virtual {p0, v1}, Lc/t/m/g/p6;->b(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz p1, :cond_2

    .line 532
    array-length v5, p1

    if-le v5, v3, :cond_2

    aget-object v5, p1, v6

    if-eqz v5, :cond_2

    aget-object v7, p1, v3

    if-eqz v7, :cond_2

    .line 534
    invoke-static {v5, v7}, Lcom/tencent/map/geolocation/util/SoUtils;->fun_w(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_2

    const/4 v5, 0x1

    goto :goto_0

    :cond_2
    const/4 v5, 0x0

    :goto_0
    if-eqz v5, :cond_4

    if-nez v1, :cond_3

    goto :goto_1

    .line 541
    :cond_3
    sput-boolean v3, Lc/t/m/g/m6;->f:Z

    goto :goto_2

    .line 542
    :cond_4
    :goto_1
    iput-boolean v6, p0, Lc/t/m/g/p6;->s:Z

    .line 544
    sput-boolean v6, Lc/t/m/g/m6;->f:Z

    .line 548
    :goto_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v0, Lc/t/m/g/m6;->f:Z

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    if-eqz v5, :cond_6

    .line 549
    aget-object p1, p1, v6

    return-object p1

    :cond_6
    return-object v4

    .line 551
    :cond_7
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "fun_v"

    invoke-static {v5, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 552
    :cond_8
    invoke-static {p1}, Lcom/tencent/map/geolocation/util/SoUtils;->fun_v(Ljava/lang/String;)I

    move-result p1

    .line 554
    iput-boolean v6, p0, Lc/t/m/g/p6;->s:Z

    if-ltz p1, :cond_9

    .line 556
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :cond_9
    return-object v4

    :catch_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public final a(I)V
    .locals 4

    .line 290
    iget-object v0, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    iget-object v0, v0, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-static {v0}, Lc/t/m/g/g8;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 291
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "netstatus,"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    :cond_0
    const/4 v1, -0x1

    const-string v2, "TxLocationManagerImpl"

    if-eq p1, v1, :cond_4

    const-string v1, "onNetworkEvent: "

    if-eqz p1, :cond_3

    const/4 v3, 0x1

    if-eq p1, v3, :cond_1

    goto :goto_0

    .line 300
    :cond_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_2

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " connected"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/16 p1, 0x1f3f

    const-wide/16 v0, 0x3e8

    .line 301
    invoke-virtual {p0, p1, v0, v1}, Lc/t/m/g/p6;->a(IJ)V

    return-void

    .line 302
    :cond_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " disconnected"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 303
    :cond_4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "onNetworkEvent: networks not found"

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public final a(IJ)V
    .locals 2

    .line 284
    iget-object v0, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    if-nez v0, :cond_1

    .line 285
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "mHandler is null delayed"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    :cond_0
    new-instance v0, Lc/t/m/g/p6$c;

    iget-object v1, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v1}, Lc/t/m/g/v5;->k()Landroid/os/HandlerThread;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lc/t/m/g/p6$c;-><init>(Lc/t/m/g/p6;Landroid/os/Looper;)V

    iput-object v0, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    .line 289
    :cond_1
    iget-object v0, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    invoke-virtual {v0, p1, p2, p3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method public a(J)V
    .locals 9

    .line 570
    iget-object v0, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    sget-object v1, Lc/t/m/g/p6$d;->a:Lc/t/m/g/p6$d;

    if-ne v0, v1, :cond_8

    const-wide/16 v0, 0x0

    const-string v2, "TxLocManagerImpl#changeCallbackInterval"

    cmp-long v3, p1, v0

    if-gtz v3, :cond_0

    .line 572
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "callback interval <= 0, return"

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 576
    :cond_0
    iget-wide v0, p0, Lc/t/m/g/p6;->E:J

    cmp-long v3, p1, v0

    if-nez v3, :cond_1

    .line 577
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "callback interval is not change, return"

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 581
    :cond_1
    iget-object v0, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v0, p1, p2}, Lcom/tencent/map/geolocation/TencentLocationRequest;->setInterval(J)Lcom/tencent/map/geolocation/TencentLocationRequest;

    .line 582
    iput-wide p1, p0, Lc/t/m/g/p6;->E:J

    .line 584
    invoke-virtual {p0}, Lc/t/m/g/p6;->u()Z

    move-result v0

    .line 585
    sget-object v1, Lc/t/m/g/p6$d;->b:Lc/t/m/g/p6$d;

    iget-object v3, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v1, v3, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 586
    :goto_0
    iget-object v3, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    .line 589
    iget-object v6, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    invoke-static {v6}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 590
    iget-object v6, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    invoke-virtual {v6, v5}, Lc/t/m/g/o6;->d(Z)V

    .line 593
    :cond_3
    iget-object v6, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    invoke-static {v6}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    iget-object v6, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isAllowGPS()Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-static {v3}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    .line 594
    iget-object v6, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    invoke-virtual {v6, p1, p2}, Lc/t/m/g/o6;->a(J)V

    .line 595
    iget-object p1, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    iget p2, p0, Lc/t/m/g/p6;->b:I

    if-ne p2, v5, :cond_4

    const/4 v4, 0x1

    :cond_4
    invoke-virtual {p1, v4}, Lc/t/m/g/o6;->c(Z)V

    .line 596
    iget-object p1, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    iget p2, p0, Lc/t/m/g/p6;->F:I

    invoke-virtual {p1, p2}, Lc/t/m/g/o6;->b(I)V

    .line 597
    iget-object p1, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    iget-object p2, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    iget-object v4, p0, Lc/t/m/g/p6;->e:Landroid/os/Handler;

    invoke-virtual {p1, v3, p2, v4, v1}, Lc/t/m/g/o6;->a(Landroid/os/Handler;Landroid/os/Handler;Landroid/os/Handler;Z)V

    .line 601
    :cond_5
    iget-object p1, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {p1}, Lc/t/m/g/w5;->w()J

    move-result-wide p1

    .line 602
    iget-object v4, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    iget-object v5, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v5}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide v5

    iget-object v7, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v7}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isIndoorLocationMode()Z

    move-result v7

    invoke-virtual {p0}, Lc/t/m/g/p6;->m()Z

    move-result v8

    invoke-virtual {v4, v5, v6, v7, v8}, Lc/t/m/g/w5;->a(JZZ)V

    .line 603
    iget-object v4, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v4}, Lc/t/m/g/w5;->w()J

    move-result-wide v4

    cmp-long v6, p1, v4

    if-nez v6, :cond_6

    .line 604
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "wifi scan interval is not change, return"

    invoke-static {v2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 608
    :cond_6
    iget-object p1, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    invoke-static {p1}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 609
    iget-object p1, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    invoke-virtual {p1}, Lc/t/m/g/a7;->b()V

    :cond_7
    if-eqz v0, :cond_8

    .line 612
    iget-object p1, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    invoke-static {p1}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    invoke-static {v3}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    .line 613
    iget-object p1, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    iget-object p2, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {p2}, Lc/t/m/g/w5;->w()J

    move-result-wide v4

    invoke-virtual {p1, v4, v5}, Lc/t/m/g/a7;->b(J)V

    .line 614
    iget-object p1, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    iget-object p2, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    iget-object v0, p0, Lc/t/m/g/p6;->e:Landroid/os/Handler;

    invoke-virtual {p1, v3, p2, v0, v1}, Lc/t/m/g/a7;->a(Landroid/os/Handler;Landroid/os/Handler;Landroid/os/Handler;Z)V

    :cond_8
    return-void
.end method

.method public final a(Landroid/os/Looper;)V
    .locals 2

    .line 114
    iget-object v0, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    invoke-static {v0}, Lc/t/m/g/i8;->a(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    if-eq v0, p1, :cond_1

    .line 115
    :cond_0
    new-instance v0, Lc/t/m/g/p6$f;

    invoke-direct {v0, p0, p1}, Lc/t/m/g/p6$f;-><init>(Lc/t/m/g/p6;Landroid/os/Looper;)V

    iput-object v0, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    .line 117
    :cond_1
    iget-object p1, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 118
    iget-object p1, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    invoke-static {p1, v0}, Lc/t/m/g/p6$f;->a(Lc/t/m/g/p6$f;Lc/t/m/g/v7;)Lc/t/m/g/v7;

    .line 119
    iget-object p1, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    const-wide/16 v0, 0x0

    invoke-static {p1, v0, v1}, Lc/t/m/g/p6$f;->a(Lc/t/m/g/p6$f;J)J

    .line 121
    iget-object p1, p0, Lc/t/m/g/p6;->e:Landroid/os/Handler;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-eq p1, v0, :cond_2

    goto :goto_0

    :cond_2
    return-void

    .line 122
    :cond_3
    :goto_0
    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lc/t/m/g/p6;->e:Landroid/os/Handler;

    return-void
.end method

.method public final a(Lc/t/m/g/e7;)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 349
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    const-string v3, "TxLocManagerImpl#onCellChanged"

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "onCellChanged,"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    :cond_0
    iget-object v2, v0, Lc/t/m/g/p6;->u:Lc/t/m/g/e7;

    .line 352
    iget-object v4, v0, Lc/t/m/g/p6;->g0:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v4, :cond_3

    if-eqz v2, :cond_3

    .line 353
    iget-object v4, v0, Lc/t/m/g/p6;->g0:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 354
    iget-object v4, v0, Lc/t/m/g/p6;->g0:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v4, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 356
    :cond_1
    iget-object v4, v0, Lc/t/m/g/p6;->g0:Ljava/util/concurrent/CopyOnWriteArrayList;

    iget-object v7, v0, Lc/t/m/g/p6;->g0:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v7}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v7

    sub-int/2addr v7, v5

    invoke-virtual {v4, v7}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lc/t/m/g/e7;

    if-eqz v4, :cond_2

    .line 357
    iget-object v4, v4, Lc/t/m/g/e7;->u:Ljava/util/Set;

    iget-object v7, v2, Lc/t/m/g/e7;->u:Ljava/util/Set;

    invoke-interface {v4, v7}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v4

    if-nez v4, :cond_2

    .line 358
    iget-object v4, v0, Lc/t/m/g/p6;->g0:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v4, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 360
    :cond_2
    :goto_0
    iget-object v2, v0, Lc/t/m/g/p6;->g0:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v2

    const/16 v4, 0x8

    if-le v2, v4, :cond_3

    .line 361
    iget-object v2, v0, Lc/t/m/g/p6;->g0:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2, v6}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(I)Ljava/lang/Object;

    .line 365
    :cond_3
    iput-object v1, v0, Lc/t/m/g/p6;->u:Lc/t/m/g/e7;

    .line 366
    iget-object v2, v0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide v7

    const-wide/16 v9, 0x4e20

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    .line 367
    sget-object v2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 368
    iget-object v4, v0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-static {v4}, Lc/t/m/g/p8;->c(Lc/t/m/g/v5;)Z

    move-result v4

    .line 369
    iget-boolean v9, v0, Lc/t/m/g/p6;->X:Z

    if-nez v9, :cond_6

    if-nez v4, :cond_5

    .line 371
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v9

    if-eqz v9, :cond_4

    const-string v9, "onCellChanged,clear last wifi info"

    invoke-static {v3, v9}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    const/4 v9, 0x0

    .line 372
    iput-object v9, v0, Lc/t/m/g/p6;->v:Lc/t/m/g/k7;

    goto :goto_1

    .line 374
    :cond_5
    iget-object v2, v0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v2}, Lc/t/m/g/v5;->j()Landroid/net/wifi/WifiManager;

    move-result-object v2

    invoke-static {v2, v6}, Lc/t/m/g/p8;->a(Landroid/net/wifi/WifiManager;Z)Ljava/util/List;

    move-result-object v2

    .line 375
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v9

    if-eqz v9, :cond_6

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "onCellChanged,Wi-Fi List size = "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    :cond_6
    :goto_1
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v9

    const-wide/16 v10, 0x0

    const-wide/16 v12, -0x1

    const-string v14, ","

    if-eqz v9, :cond_a

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v15, "cell prepare,"

    invoke-direct {v9, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v15, v0, Lc/t/m/g/p6;->X:Z

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v15

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v15, 0x1

    const/16 v16, 0x0

    iget-wide v5, v0, Lc/t/m/g/p6;->H:J

    cmp-long v17, v5, v12

    if-nez v17, :cond_7

    const/4 v5, 0x1

    goto :goto_2

    :cond_7
    const/4 v5, 0x0

    :goto_2
    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v0, Lc/t/m/g/p6;->H:J

    cmp-long v17, v5, v10

    if-lez v17, :cond_8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    move-wide/from16 v17, v10

    iget-wide v10, v0, Lc/t/m/g/p6;->H:J

    sub-long/2addr v5, v10

    cmp-long v10, v5, v7

    if-lez v10, :cond_9

    const/4 v5, 0x1

    goto :goto_3

    :cond_8
    move-wide/from16 v17, v10

    :cond_9
    const/4 v5, 0x0

    :goto_3
    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    goto :goto_4

    :cond_a
    move-wide/from16 v17, v10

    const/4 v15, 0x1

    const/16 v16, 0x0

    .line 379
    :goto_4
    iget-boolean v5, v0, Lc/t/m/g/p6;->X:Z

    const-string v6, "CELL"

    if-nez v5, :cond_c

    if-eqz v4, :cond_c

    .line 381
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-eqz v5, :cond_c

    iget-wide v9, v0, Lc/t/m/g/p6;->H:J

    cmp-long v5, v9, v12

    if-eqz v5, :cond_c

    cmp-long v5, v9, v17

    if-lez v5, :cond_b

    .line 383
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    iget-wide v11, v0, Lc/t/m/g/p6;->H:J

    sub-long/2addr v9, v11

    cmp-long v5, v9, v7

    if-lez v5, :cond_b

    goto :goto_5

    .line 390
    :cond_b
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5

    if-eqz v5, :cond_11

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "cell change but not prepare json, because isScannable:"

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", wifi size:"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 391
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", mLastWF:"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v7, v0, Lc/t/m/g/p6;->H:J

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", current:"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 392
    invoke-static {v3, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    .line 393
    :cond_c
    :goto_5
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v2

    if-eqz v2, :cond_d

    const-string v2, "cell req"

    invoke-static {v6, v2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 394
    :cond_d
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_f

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "mHandler is null? "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    if-nez v4, :cond_e

    const/4 v4, 0x1

    goto :goto_6

    :cond_e
    const/4 v4, 0x0

    :goto_6
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    :cond_f
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_10

    const-string v2, "rany- onCellChanged: --> prepare json"

    invoke-static {v3, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    const/16 v2, 0xf9f

    .line 396
    invoke-virtual {v0, v2}, Lc/t/m/g/p6;->b(I)V

    .line 397
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v2

    iget v3, v2, Lc/t/m/g/o8;->M:I

    add-int/2addr v3, v15

    iput v3, v2, Lc/t/m/g/o8;->M:I

    :cond_11
    :goto_7
    if-eqz v1, :cond_14

    .line 404
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, v1, Lc/t/m/g/e7;->d:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v3, v1, Lc/t/m/g/e7;->f:J

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 405
    iget-object v3, v0, Lc/t/m/g/p6;->f0:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_14

    .line 406
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "cell:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v4, v1, Lc/t/m/g/e7;->b:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lc/t/m/g/e7;->c:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lc/t/m/g/e7;->d:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v1, Lc/t/m/g/e7;->f:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v1, Lc/t/m/g/e7;->e:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 408
    iget v4, v1, Lc/t/m/g/e7;->l:I

    const v5, 0x7fffffff

    if-eq v4, v5, :cond_12

    iget v4, v1, Lc/t/m/g/e7;->m:I

    if-eq v4, v5, :cond_12

    .line 409
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    iget v5, v1, Lc/t/m/g/e7;->l:I

    int-to-float v5, v5

    const/high16 v7, 0x46610000    # 14400.0f

    div-float/2addr v5, v7

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget v1, v1, Lc/t/m/g/e7;->m:I

    int-to-float v1, v1

    div-float/2addr v1, v7

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v16

    aput-object v1, v7, v15

    const-string v1, "%.6f,%.6f"

    invoke-static {v3, v1, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    .line 411
    :cond_12
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "-1,-1"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 413
    :goto_8
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v3

    if-eqz v3, :cond_13

    invoke-static {v6, v1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    :cond_13
    iput-object v2, v0, Lc/t/m/g/p6;->f0:Ljava/lang/String;

    :cond_14
    return-void
.end method

.method public final a(Lc/t/m/g/f7;)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 415
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    const-string v3, "TxLocManagerImpl#onGpsChanged"

    if-eqz v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "onGpsChanged, "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    :cond_0
    iget-object v2, v1, Lc/t/m/g/f7;->a:Landroid/location/Location;

    sget-object v4, Lc/t/m/g/m6;->a:Landroid/location/Location;

    if-ne v2, v4, :cond_1

    goto/16 :goto_4

    .line 419
    :cond_1
    iput-object v1, v0, Lc/t/m/g/p6;->x:Lc/t/m/g/f7;

    .line 420
    iget-object v2, v0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v2}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getRequestLevel()I

    move-result v2

    .line 422
    iget-object v4, v0, Lc/t/m/g/p6;->P:Lc/t/m/g/v7;

    .line 425
    new-instance v5, Landroid/location/Location;

    iget-object v6, v1, Lc/t/m/g/f7;->a:Landroid/location/Location;

    invoke-direct {v5, v6}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    .line 426
    invoke-virtual {v5}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v6

    const-wide/16 v7, 0x0

    if-eqz v6, :cond_2

    const-string v9, "lat"

    .line 431
    invoke-virtual {v6, v9}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v9

    const-string v11, "lng"

    .line 432
    invoke-virtual {v6, v11}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v11

    goto :goto_0

    :cond_2
    move-wide v9, v7

    move-wide v11, v9

    .line 434
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    const-string v13, ","

    if-eqz v6, :cond_3

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v14, "onGpsChanged,  location extras:"

    invoke-direct {v6, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v11, v12}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    cmpl-double v6, v9, v7

    if-nez v6, :cond_4

    cmpl-double v6, v11, v7

    if-nez v6, :cond_4

    .line 436
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v1, "g"

    const-string v2, "defl error"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 440
    :cond_4
    invoke-virtual {v0}, Lc/t/m/g/p6;->b()Z

    move-result v6

    const/16 v14, 0xf9f

    const/16 v16, 0x1

    if-eqz v6, :cond_9

    .line 441
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_5

    const-string v6, "onGpsChanged, onGpsChanged: --> prepare json"

    invoke-static {v3, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 442
    :cond_5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_7

    new-instance v6, Ljava/lang/StringBuilder;

    move-wide/from16 v17, v7

    const-string v7, "rany- onGpsChanged, mHandler is null? "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    if-nez v7, :cond_6

    const/4 v7, 0x1

    goto :goto_1

    :cond_6
    const/4 v7, 0x0

    :goto_1
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    move-wide/from16 v17, v7

    .line 443
    :goto_2
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v6

    if-eqz v6, :cond_8

    const-string v6, "gps prepare,in first"

    invoke-static {v6}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    .line 444
    :cond_8
    invoke-virtual {v0, v14}, Lc/t/m/g/p6;->b(I)V

    .line 445
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v6

    iget v7, v6, Lc/t/m/g/o8;->N:I

    add-int/lit8 v7, v7, 0x1

    iput v7, v6, Lc/t/m/g/o8;->N:I

    goto :goto_3

    :cond_9
    move-wide/from16 v17, v7

    .line 448
    :goto_3
    invoke-virtual {v0}, Lc/t/m/g/p6;->b()Z

    move-result v6

    if-nez v6, :cond_c

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v14, v0, Lc/t/m/g/p6;->b0:J

    sub-long/2addr v6, v14

    const-wide/16 v14, 0x2710

    cmp-long v19, v6, v14

    if-lez v19, :cond_c

    if-eqz v4, :cond_c

    .line 449
    iget-wide v6, v1, Lc/t/m/g/f7;->b:J

    invoke-virtual {v4}, Lc/t/m/g/v7;->getTime()J

    move-result-wide v14

    sub-long/2addr v6, v14

    const-wide/32 v14, 0xea60

    cmp-long v19, v6, v14

    if-lez v19, :cond_c

    .line 450
    iget-object v6, v1, Lc/t/m/g/f7;->a:Landroid/location/Location;

    invoke-virtual {v6}, Landroid/location/Location;->getLatitude()D

    move-result-wide v19

    iget-object v6, v1, Lc/t/m/g/f7;->a:Landroid/location/Location;

    invoke-virtual {v6}, Landroid/location/Location;->getLongitude()D

    move-result-wide v21

    invoke-virtual {v4}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v23

    invoke-virtual {v4}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v25

    invoke-static/range {v19 .. v26}, Lc/t/m/g/m8;->a(DDDD)D

    move-result-wide v6

    const-wide v14, 0x408f400000000000L    # 1000.0

    cmpl-double v19, v6, v14

    if-lez v19, :cond_c

    .line 452
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, v0, Lc/t/m/g/p6;->b0:J

    .line 453
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_a

    const-string v6, "onGpsChanged, initiative: --> prepare json"

    invoke-static {v3, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    :cond_a
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v6

    if-eqz v6, :cond_b

    const-string v6, "GPS"

    const-string v7, "rany- gps req"

    invoke-static {v6, v7}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    const/16 v8, 0xf9f

    .line 455
    invoke-virtual {v0, v8}, Lc/t/m/g/p6;->b(I)V

    .line 456
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v6

    iget v7, v6, Lc/t/m/g/o8;->N:I

    add-int/lit8 v7, v7, 0x1

    iput v7, v6, Lc/t/m/g/o8;->N:I

    .line 462
    :cond_c
    new-instance v6, Lc/t/m/g/v7$b;

    invoke-direct {v6}, Lc/t/m/g/v7$b;-><init>()V

    .line 463
    invoke-virtual {v6, v4}, Lc/t/m/g/v7$b;->a(Lc/t/m/g/v7;)Lc/t/m/g/v7$b;

    move-result-object v4

    const-string v6, "gps"

    .line 464
    invoke-virtual {v4, v6}, Lc/t/m/g/v7$b;->b(Ljava/lang/String;)Lc/t/m/g/v7$b;

    move-result-object v4

    .line 465
    invoke-virtual {v4, v2}, Lc/t/m/g/v7$b;->a(I)Lc/t/m/g/v7$b;

    move-result-object v2

    .line 466
    invoke-virtual {v5}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-virtual {v2, v4}, Lc/t/m/g/v7$b;->a(Landroid/os/Bundle;)Lc/t/m/g/v7$b;

    move-result-object v2

    new-instance v4, Landroid/location/Location;

    iget-object v6, v1, Lc/t/m/g/f7;->a:Landroid/location/Location;

    invoke-direct {v4, v6}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    .line 467
    invoke-virtual {v2, v4}, Lc/t/m/g/v7$b;->a(Landroid/location/Location;)Lc/t/m/g/v7$b;

    move-result-object v2

    invoke-virtual {v2}, Lc/t/m/g/v7$b;->a()Lc/t/m/g/v7;

    move-result-object v2

    .line 468
    invoke-virtual {v5, v9, v10}, Landroid/location/Location;->setLatitude(D)V

    .line 469
    invoke-virtual {v5, v11, v12}, Landroid/location/Location;->setLongitude(D)V

    .line 470
    invoke-virtual {v2, v5}, Lc/t/m/g/v7;->b(Landroid/location/Location;)V

    .line 471
    invoke-virtual {v2}, Lc/t/m/g/v7;->c()V

    .line 473
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_d

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onGpsChanged, location:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 474
    :cond_d
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_e

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onGpsChanged, updateLastLocation: mIndoorLocationStatus: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v0, Lc/t/m/g/p6;->G:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", beforeFirstFix: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lc/t/m/g/p6;->b()Z

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 475
    :cond_e
    iget v4, v0, Lc/t/m/g/p6;->G:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_11

    const/4 v4, 0x0

    .line 477
    invoke-virtual {v0, v4, v2}, Lc/t/m/g/p6;->a(ILc/t/m/g/v7;)Z

    .line 478
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_f

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "onGpsChanged, updateLastLocation:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 479
    :cond_f
    iget-object v2, v0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    sget-object v4, Lc/t/m/g/p6$d;->c:Lc/t/m/g/p6$d;

    if-ne v2, v4, :cond_11

    .line 480
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_10

    const-string v2, "gps send msg MSG_ID_TIME_OUT_CALLBACK(11997)"

    invoke-static {v3, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_10
    const/16 v2, 0x2edd

    const-wide/16 v3, 0xbb8

    .line 481
    invoke-virtual {v0, v2, v3, v4}, Lc/t/m/g/p6;->a(IJ)V

    :cond_11
    const/16 v2, 0x2ee2

    const/4 v3, 0x3

    .line 485
    invoke-virtual {v0, v2, v3}, Lc/t/m/g/p6;->b(II)V

    .line 486
    iget-object v2, v1, Lc/t/m/g/f7;->a:Landroid/location/Location;

    if-eqz v2, :cond_12

    .line 487
    invoke-virtual {v2}, Landroid/location/Location;->getSpeed()F

    move-result v2

    float-to-double v2, v2

    .line 488
    iget-object v1, v1, Lc/t/m/g/f7;->a:Landroid/location/Location;

    invoke-virtual {v1}, Landroid/location/Location;->getBearing()F

    move-result v1

    float-to-double v4, v1

    .line 489
    iget-object v1, v0, Lc/t/m/g/p6;->h:Lc/t/m/g/r6;

    if-eqz v1, :cond_12

    const-wide/high16 v6, 0x4014000000000000L    # 5.0

    cmpl-double v8, v2, v6

    if-lez v8, :cond_12

    cmpl-double v2, v4, v17

    if-lez v2, :cond_12

    const/4 v4, 0x0

    .line 492
    invoke-virtual {v1, v4}, Lc/t/m/g/r6;->a(Z)V

    :cond_12
    :goto_4
    return-void
.end method

.method public final a(Lc/t/m/g/k7;)V
    .locals 14

    const-string v0, "TxLocManagerImpl#onWifiChanged"

    if-eqz p1, :cond_0

    .line 304
    :try_start_0
    sget-object v1, Lc/t/m/g/k7;->i:Lc/t/m/g/k7;

    if-eq p1, v1, :cond_0

    .line 305
    iget-object v1, p0, Lc/t/m/g/p6;->u:Lc/t/m/g/e7;

    invoke-virtual {p1, v1}, Lc/t/m/g/k7;->a(Lc/t/m/g/e7;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    nop

    .line 308
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "add cellInfo to wifiInfo error"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    :cond_0
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onWifiChanged,"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 311
    :cond_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "onWifiChanged mHandler is null? "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    if-nez v4, :cond_2

    const/4 v4, 0x1

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 313
    :cond_3
    iget-object v1, p0, Lc/t/m/g/p6;->w:Lc/t/m/g/k7;

    if-eqz v1, :cond_4

    .line 314
    invoke-virtual {v1, p1}, Lc/t/m/g/k7;->a(Lc/t/m/g/k7;)Z

    move-result v1

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    if-eqz v1, :cond_5

    .line 317
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Lc/t/m/g/p6;->H:J

    :cond_5
    if-nez p1, :cond_6

    .line 320
    sget-object v4, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    goto :goto_3

    :cond_6
    invoke-virtual {p1}, Lc/t/m/g/k7;->b()Ljava/util/List;

    move-result-object v4

    .line 321
    :goto_3
    new-instance v5, Ljava/lang/StringBuilder;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "len:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ",sim:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_7

    const-string v7, "1"

    goto :goto_4

    :cond_7
    const-string v7, "0"

    :goto_4
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v6, 0x0

    .line 323
    :goto_5
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    const/4 v8, 0x3

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    const-string v9, ""

    if-ge v6, v7, :cond_9

    .line 324
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/net/wifi/ScanResult;

    if-nez v7, :cond_8

    goto :goto_6

    :cond_8
    const/16 v8, 0x2c

    .line 326
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v8, v7, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    const-string v10, ":"

    invoke-virtual {v8, v10, v9}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v8, 0x5f

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v7, v7, Landroid/net/wifi/ScanResult;->level:I

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :goto_6
    add-int/lit8 v6, v6, 0x1

    goto :goto_5

    .line 328
    :cond_9
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v4

    const-string v6, "WIFI"

    if-eqz v4, :cond_a

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v6, v4}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 330
    :cond_a
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v4

    const-wide/16 v10, -0x1

    if-eqz v4, :cond_f

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "wifi prepare,"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, p0, Lc/t/m/g/p6;->G:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lc/t/m/g/p6;->v:Lc/t/m/g/k7;

    if-nez v7, :cond_b

    const/4 v7, 0x1

    goto :goto_7

    :cond_b
    const/4 v7, 0x0

    :goto_7
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lc/t/m/g/k7;->i:Lc/t/m/g/k7;

    if-ne p1, v7, :cond_c

    const/4 v7, 0x1

    goto :goto_8

    :cond_c
    const/4 v7, 0x0

    :goto_8
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v12, p0, Lc/t/m/g/p6;->H:J

    cmp-long v7, v12, v10

    if-nez v7, :cond_d

    const/4 v7, 0x1

    goto :goto_9

    :cond_d
    const/4 v7, 0x0

    :goto_9
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_e

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lc/t/m/g/k7;->b()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_a

    :cond_e
    const-string v5, "null"

    :goto_a
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    .line 331
    :cond_f
    iget-object v4, p0, Lc/t/m/g/p6;->v:Lc/t/m/g/k7;

    if-eqz v4, :cond_10

    iget v4, p0, Lc/t/m/g/p6;->G:I

    const/4 v5, 0x2

    if-eq v4, v5, :cond_10

    sget-object v4, Lc/t/m/g/k7;->i:Lc/t/m/g/k7;

    if-eq p1, v4, :cond_10

    iget-wide v4, p0, Lc/t/m/g/p6;->H:J

    cmp-long v7, v4, v10

    if-eqz v7, :cond_10

    .line 335
    invoke-virtual {p1}, Lc/t/m/g/k7;->b()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-lt v4, v8, :cond_10

    if-nez v1, :cond_15

    .line 338
    :cond_10
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_11

    const-string v1, "onWifiChanged: --> prepare json"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 339
    :cond_11
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v1, "rany- wifi req"

    invoke-static {v6, v1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    :cond_12
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_14

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "mHandler is null? "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    if-nez v4, :cond_13

    const/4 v3, 0x1

    :cond_13
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    const/16 v0, 0xf9f

    .line 342
    invoke-virtual {p0, v0}, Lc/t/m/g/p6;->b(I)V

    .line 343
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v0

    iget v1, v0, Lc/t/m/g/o8;->L:I

    add-int/2addr v1, v2

    iput v1, v0, Lc/t/m/g/o8;->L:I

    :cond_15
    if-eqz p1, :cond_16

    .line 347
    sget-object v0, Lc/t/m/g/k7;->i:Lc/t/m/g/k7;

    if-eq p1, v0, :cond_16

    .line 348
    iput-object p1, p0, Lc/t/m/g/p6;->v:Lc/t/m/g/k7;

    :cond_16
    return-void
.end method

.method public final a(Lc/t/m/g/v7;)V
    .locals 4

    .line 123
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "fillExtra"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p1, :cond_2

    .line 125
    iget-object v0, p0, Lc/t/m/g/p6;->m:Lc/t/m/g/n6;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isAllowDirection()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 126
    invoke-virtual {p1}, Lc/t/m/g/v7;->getExtra()Landroid/os/Bundle;

    move-result-object v0

    iget-object v1, p0, Lc/t/m/g/p6;->m:Lc/t/m/g/n6;

    invoke-virtual {v1}, Lc/t/m/g/n6;->a()D

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    const-string v2, "direction"

    const-class v3, Ljava/lang/Double;

    invoke-static {v0, v2, v1, v3}, Lc/t/m/g/u3;->a(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Class;)V

    .line 129
    :cond_1
    :try_start_0
    invoke-virtual {p1}, Lc/t/m/g/v7;->getExtra()Landroid/os/Bundle;

    move-result-object p1

    iget-object v0, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method

.method public final declared-synchronized a(Lc/t/m/g/v7;II)V
    .locals 6

    const-string v0, "set nation code: "

    const-string v1, "msg_id:"

    const-string v2, "error:"

    const-string v3, "location:"

    monitor-enter p0

    :try_start_0
    const-string v4, "TxLocManagerImpl#processLocationChanged"

    if-eqz p1, :cond_a

    .line 493
    iget-object v5, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v5, :cond_0

    goto/16 :goto_2

    .line 498
    :cond_0
    :try_start_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v5

    if-eqz v5, :cond_1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 499
    :cond_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 500
    :cond_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 501
    :cond_3
    iget-object v1, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 502
    iget v2, p0, Lc/t/m/g/p6;->Z:I

    if-eqz v2, :cond_4

    if-nez p2, :cond_4

    .line 503
    invoke-virtual {p1, v2}, Lc/t/m/g/v7;->a(I)V

    .line 504
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lc/t/m/g/v7;->getNationCode()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    if-nez p2, :cond_6

    if-eqz v1, :cond_6

    const-string v0, "ReGeoCodingnKey"

    .line 505
    invoke-virtual {v1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lc/t/m/g/p6;->v()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "ReGeoCodingnKey"

    const-string v2, "default"

    .line 506
    invoke-virtual {v1, v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "default"

    .line 507
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 508
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_5

    const-string v1, "sendmessage to request nationcode"

    invoke-static {v4, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    :cond_5
    sput-object v0, Lc/t/m/g/m6;->d:Ljava/lang/String;

    .line 510
    iget-object v0, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    const/16 v1, 0x176f

    invoke-static {v0, v1, p2, p3, p1}, Lc/t/m/g/n4;->b(Landroid/os/Handler;IIILjava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-void

    .line 514
    :cond_6
    :goto_0
    :try_start_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "sendmessage to callback user"

    invoke-static {v4, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 515
    :cond_7
    iget-object v0, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    invoke-virtual {v0, p3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p3

    .line 516
    iput p2, p3, Landroid/os/Message;->arg1:I

    .line 517
    iput-object p1, p3, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 518
    invoke-virtual {p3}, Landroid/os/Message;->sendToTarget()V

    .line 519
    iget-object p1, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    invoke-virtual {p1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->isAlive()Z

    move-result p1

    if-nez p1, :cond_9

    .line 520
    :cond_8
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_9

    :try_start_3
    const-string p1, "U"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :try_start_4
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ",user thread is invalid"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 523
    :try_start_5
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "U"

    invoke-static {p2, p1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :cond_9
    :goto_1
    monitor-exit p0

    return-void

    .line 524
    :cond_a
    :goto_2
    :try_start_6
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p1

    if-eqz p1, :cond_b

    const-string p1, "G"

    const-string p2, "user handler is null or loc is null"

    invoke-static {p1, p2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    :cond_b
    monitor-exit p0

    return-void

    :catchall_1
    move-exception p1

    :try_start_7
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    throw p1
.end method

.method public a(Lcom/tencent/map/geolocation/TencentLocationListener;)V
    .locals 2

    .line 131
    iget-object v0, p0, Lc/t/m/g/p6;->I:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_0

    .line 132
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    if-eqz v1, :cond_0

    .line 133
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "TxLocationManagerImpl"

    const-string v1, "addLocationListener direct"

    invoke-static {p1, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 136
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const-string v0, "orderStatus"

    .line 615
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 617
    :try_start_0
    invoke-static {p2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lc/t/m/g/p6;->V:I

    .line 618
    invoke-static {}, Lc/t/m/g/p5;->j()Lc/t/m/g/p5;

    move-result-object p1

    iget p2, p0, Lc/t/m/g/p6;->V:I

    invoke-virtual {p1, p2}, Lc/t/m/g/p5;->a(I)V

    .line 620
    iget-object p1, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    if-eqz p1, :cond_4

    .line 621
    new-instance p2, Ljava/lang/Integer;

    iget v0, p0, Lc/t/m/g/p6;->V:I

    invoke-direct {p2, v0}, Ljava/lang/Integer;-><init>(I)V

    const/4 v0, 0x4

    const-wide/16 v1, 0x0

    invoke-virtual {p1, v0, v1, v2, p2}, Lc/t/m/g/b;->a(IJLjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 624
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "parse order status value error: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/NumberFormatException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "TxLocationManagerImpl"

    invoke-static {p2, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    const-string v0, "RunningState"

    .line 626
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "foreground"

    .line 627
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 628
    sget-object p1, Lc/t/m/g/q3$a;->b:Lc/t/m/g/q3$a;

    invoke-static {p1}, Lc/t/m/g/q3;->a(Lc/t/m/g/q3$a;)V

    return-void

    :cond_1
    const-string p1, "background"

    .line 629
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 630
    sget-object p1, Lc/t/m/g/q3$a;->c:Lc/t/m/g/q3$a;

    invoke-static {p1}, Lc/t/m/g/q3;->a(Lc/t/m/g/q3$a;)V

    return-void

    :cond_2
    const-string v0, "enableLocalLog"

    .line 632
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 633
    invoke-static {p2}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result p1

    .line 634
    sput-boolean p1, Lc/t/m/g/f8;->a:Z

    if-eqz p1, :cond_3

    goto :goto_0

    .line 640
    :cond_3
    invoke-static {}, Lc/t/m/g/f8;->a()V

    :goto_0
    if-eqz p1, :cond_4

    .line 643
    sget-boolean p1, Lc/t/m/g/f8;->d:Z

    if-nez p1, :cond_4

    .line 644
    iget-object p1, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    iget-object p1, p1, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-static {p1}, Lc/t/m/g/f8;->a(Landroid/content/Context;)V

    :cond_4
    :goto_1
    return-void

    .line 647
    :cond_5
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "the key: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " is not supported"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final a(Z)V
    .locals 3

    .line 137
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    const-string v1, "TxLocManagerImpl#shutdownProviders"

    if-eqz v0, :cond_0

    const-string v0, "shutdownProviders"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    .line 138
    sput-boolean v0, Lc/t/m/g/a8;->a:Z

    .line 139
    iget-object v2, p0, Lc/t/m/g/p6;->o:Lc/t/m/g/q6;

    invoke-static {v2}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 140
    iget-object v2, p0, Lc/t/m/g/p6;->o:Lc/t/m/g/q6;

    invoke-virtual {v2}, Lc/t/m/g/q6;->a()V

    .line 142
    :cond_1
    iget-object v2, p0, Lc/t/m/g/p6;->p:Lc/t/m/g/w6;

    invoke-static {v2}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 143
    iget-object v2, p0, Lc/t/m/g/p6;->p:Lc/t/m/g/w6;

    invoke-virtual {v2}, Lc/t/m/g/i3;->e()V

    .line 145
    :cond_2
    iget-object v2, p0, Lc/t/m/g/p6;->q:Lc/t/m/g/u6;

    invoke-static {v2}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 146
    iget-object v2, p0, Lc/t/m/g/p6;->q:Lc/t/m/g/u6;

    invoke-virtual {v2}, Lc/t/m/g/u6;->c()V

    .line 148
    :cond_3
    iget-object v2, p0, Lc/t/m/g/p6;->t:Lc/t/m/g/y6;

    invoke-static {v2}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 149
    iget-object v2, p0, Lc/t/m/g/p6;->t:Lc/t/m/g/y6;

    invoke-virtual {v2}, Lc/t/m/g/y6;->b()V

    .line 151
    :cond_4
    iget-object v2, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    invoke-static {v2}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 152
    iget-object v2, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    invoke-virtual {v2}, Lc/t/m/g/a7;->b()V

    .line 154
    :cond_5
    iget-boolean v2, p0, Lc/t/m/g/p6;->i:Z

    if-eqz v2, :cond_6

    .line 155
    iget-object v2, p0, Lc/t/m/g/p6;->h:Lc/t/m/g/r6;

    invoke-static {v2}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 156
    iget-object v2, p0, Lc/t/m/g/p6;->h:Lc/t/m/g/r6;

    invoke-virtual {v2}, Lc/t/m/g/r6;->b()V

    goto :goto_0

    .line 159
    :cond_6
    iget-object v2, p0, Lc/t/m/g/p6;->g:Lc/t/m/g/l6;

    invoke-static {v2}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_7

    .line 160
    iget-object v2, p0, Lc/t/m/g/p6;->g:Lc/t/m/g/l6;

    invoke-virtual {v2}, Lc/t/m/g/l6;->f()V

    .line 163
    :cond_7
    :goto_0
    iget-object v2, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    invoke-static {v2}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    if-nez p1, :cond_8

    .line 164
    iget p1, p0, Lc/t/m/g/p6;->F:I

    const/16 v2, 0x14

    if-ne p1, v2, :cond_9

    :cond_8
    const/4 v0, 0x1

    .line 165
    :cond_9
    iget-object p1, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    invoke-virtual {p1, v0}, Lc/t/m/g/o6;->d(Z)V

    .line 167
    :cond_a
    iget-object p1, p0, Lc/t/m/g/p6;->k:Lc/t/m/g/t6;

    invoke-static {p1}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    .line 168
    iget-object p1, p0, Lc/t/m/g/p6;->k:Lc/t/m/g/t6;

    invoke-virtual {p1}, Lc/t/m/g/t6;->a()Z

    .line 170
    :cond_b
    iget-object p1, p0, Lc/t/m/g/p6;->m:Lc/t/m/g/n6;

    invoke-static {p1}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    iget-object p1, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isAllowDirection()Z

    move-result p1

    if-eqz p1, :cond_c

    .line 171
    iget-object p1, p0, Lc/t/m/g/p6;->m:Lc/t/m/g/n6;

    invoke-virtual {p1}, Lc/t/m/g/n6;->b()V

    .line 173
    :cond_c
    iget-object p1, p0, Lc/t/m/g/p6;->n:Lc/t/m/g/j6;

    invoke-static {p1}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d

    .line 174
    iget-object p1, p0, Lc/t/m/g/p6;->n:Lc/t/m/g/j6;

    invoke-virtual {p1}, Lc/t/m/g/j6;->b()V

    .line 179
    :cond_d
    iget-object p1, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    if-eqz p1, :cond_e

    .line 180
    invoke-virtual {p1}, Lc/t/m/g/b;->f()V

    const/4 p1, 0x0

    .line 181
    iput-object p1, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    .line 183
    :cond_e
    invoke-static {}, Lc/t/m/g/l5;->k()Lc/t/m/g/l5;

    move-result-object p1

    invoke-virtual {p1}, Lc/t/m/g/k3;->c()V

    .line 184
    invoke-static {}, Lc/t/m/g/r5;->k()Lc/t/m/g/r5;

    move-result-object p1

    invoke-virtual {p1}, Lc/t/m/g/k3;->c()V

    .line 185
    invoke-static {}, Lc/t/m/g/p5;->j()Lc/t/m/g/p5;

    move-result-object p1

    invoke-virtual {p1}, Lc/t/m/g/k3;->c()V

    .line 186
    invoke-static {}, Lc/t/m/g/t5;->j()Lc/t/m/g/t5;

    move-result-object p1

    invoke-virtual {p1}, Lc/t/m/g/k3;->c()V

    .line 187
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_f

    const-string p1, "----------finish, shutdownProviders"

    invoke-static {v1, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 189
    :cond_f
    :try_start_0
    invoke-static {}, Lc/t/m/g/q0;->i()Lc/t/m/g/q0;

    move-result-object p1

    invoke-virtual {p1}, Lc/t/m/g/k3;->c()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 191
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "TXCC"

    const-string v1, ""

    invoke-static {v0, v1, p1}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_10
    return-void
.end method

.method public final a(II)Z
    .locals 5

    .line 559
    iget-object v0, p0, Lc/t/m/g/p6;->B:Ljava/util/List;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lc/t/m/g/p6;->Q:I

    if-nez v0, :cond_2

    iget-object v0, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    .line 560
    invoke-virtual {v0}, Lc/t/m/g/w5;->u()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    iget-object v0, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    .line 561
    invoke-virtual {v0}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v0

    const-string v1, "gps"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    invoke-virtual {v2}, Lc/t/m/g/v7;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    int-to-long v2, p1

    cmp-long p1, v0, v2

    if-lez p1, :cond_1

    :cond_0
    iget-object p1, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    .line 562
    invoke-virtual {p1}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object p1

    const-string v0, "network"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object p1, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    invoke-virtual {p1}, Lc/t/m/g/v7;->getTime()J

    move-result-wide v2

    sub-long/2addr v0, v2

    int-to-long p1, p2

    cmp-long v2, v0, p1

    if-gtz v2, :cond_2

    :cond_1
    const/4 p1, 0x1

    return p1

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public final a(ILc/t/m/g/v7;)Z
    .locals 12

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "loc is update to: "

    const-string v2, "error loc is update to: "

    const/4 v3, 0x0

    if-nez p2, :cond_0

    return v3

    .line 192
    :cond_0
    iget v4, p0, Lc/t/m/g/p6;->b:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_2

    sget-object v4, Lc/t/m/g/v7;->q:Lc/t/m/g/v7;

    if-eq p2, v4, :cond_1

    invoke-virtual {p2}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v6

    invoke-virtual {p2}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v8

    invoke-static {v6, v7, v8, v9}, Lc/t/m/g/w3;->a(DD)Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    .line 195
    :goto_0
    invoke-static {p2, v4}, Lc/t/m/g/v7;->b(Lc/t/m/g/v7;I)Lc/t/m/g/v7;

    .line 199
    :try_start_0
    invoke-virtual {p2}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v6

    const-string v7, "gps"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_8

    if-ne v4, v5, :cond_3

    .line 200
    iget-object v6, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-static {v6, v5}, Lc/t/m/g/p6;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;Z)Landroid/location/Location;

    move-result-object v6

    goto :goto_1

    :cond_3
    iget-object v6, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-static {v6, v3}, Lc/t/m/g/p6;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;Z)Landroid/location/Location;

    move-result-object v6

    :goto_1
    if-eqz v6, :cond_8

    .line 201
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-virtual {v6}, Landroid/location/Location;->getTime()J

    move-result-wide v9

    sub-long/2addr v7, v9

    const-wide/16 v9, 0x4e20

    cmp-long v11, v7, v9

    if-gez v11, :cond_8

    .line 202
    new-instance v7, Landroid/location/Location;

    invoke-direct {v7, v6}, Landroid/location/Location;-><init>(Landroid/location/Location;)V

    if-ne v4, v5, :cond_4

    .line 204
    invoke-virtual {v7}, Landroid/location/Location;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    if-eqz v4, :cond_4

    const-string v6, "lat"

    .line 206
    invoke-virtual {v4, v6}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Landroid/location/Location;->setLatitude(D)V

    const-string v6, "lng"

    .line 207
    invoke-virtual {v4, v6}, Landroid/os/Bundle;->getDouble(Ljava/lang/String;)D

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Landroid/location/Location;->setLongitude(D)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :cond_4
    const-string v4, " GpsCach: "

    const-string v6, "cache"

    if-eqz p1, :cond_6

    .line 212
    :try_start_1
    invoke-virtual {p2, v6, v7}, Lc/t/m/g/v7;->a(Ljava/lang/String;Landroid/location/Location;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 214
    :try_start_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_5
    const/4 p1, 0x0

    goto :goto_3

    :catchall_0
    nop

    const/4 p1, 0x0

    goto :goto_2

    .line 217
    :cond_6
    :try_start_3
    iget-object v2, p0, Lc/t/m/g/p6;->x:Lc/t/m/g/f7;

    if-nez v2, :cond_8

    invoke-virtual {p2}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v2

    const-string v8, "network"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    invoke-virtual {p2}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object v2

    const-string v8, "coarse"

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    .line 218
    :cond_7
    invoke-virtual {p2, v6, v7}, Lc/t/m/g/v7;->a(Ljava/lang/String;Landroid/location/Location;)V

    .line 219
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_8

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    nop

    .line 225
    :goto_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "updateLastLocation use gpsCache error"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    :cond_8
    :goto_3
    invoke-virtual {p0}, Lc/t/m/g/p6;->b()Z

    move-result v1

    const/4 v2, 0x0

    const v4, 0x459c4000    # 5000.0f

    if-eqz v1, :cond_a

    .line 229
    invoke-virtual {p2}, Lc/t/m/g/v7;->getAccuracy()F

    move-result v1

    cmpg-float v1, v1, v4

    if-gez v1, :cond_9

    invoke-virtual {p2}, Lc/t/m/g/v7;->getAccuracy()F

    move-result v1

    cmpl-float v1, v1, v2

    if-lez v1, :cond_9

    .line 230
    iget-object v1, p0, Lc/t/m/g/p6;->t:Lc/t/m/g/y6;

    invoke-virtual {v1, p2}, Lc/t/m/g/y6;->a(Lcom/tencent/map/geolocation/TencentLocation;)V

    .line 232
    :cond_9
    invoke-virtual {p2}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v1

    iput-wide v1, p0, Lc/t/m/g/p6;->N:D

    .line 233
    invoke-virtual {p2}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v1

    iput-wide v1, p0, Lc/t/m/g/p6;->O:D

    .line 234
    iget-object v1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    invoke-static {v1}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    iget-object v1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_d

    .line 235
    invoke-virtual {p0}, Lc/t/m/g/p6;->q()V

    goto/16 :goto_4

    :cond_a
    if-nez p1, :cond_d

    .line 237
    invoke-virtual {p2}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmpl-double v1, v6, v8

    if-eqz v1, :cond_d

    invoke-virtual {p2}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v6

    cmpl-double v1, v6, v8

    if-eqz v1, :cond_d

    .line 238
    invoke-virtual {p2}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v6

    iget-wide v8, p0, Lc/t/m/g/p6;->N:D

    sub-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    const-wide v8, 0x3e45798ee2308c3aL    # 1.0E-8

    cmpl-double v1, v6, v8

    if-ltz v1, :cond_d

    .line 239
    invoke-virtual {p2}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v6

    iget-wide v10, p0, Lc/t/m/g/p6;->O:D

    sub-double/2addr v6, v10

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpl-double v1, v6, v8

    if-ltz v1, :cond_d

    .line 242
    iget-object v1, p0, Lc/t/m/g/p6;->t:Lc/t/m/g/y6;

    iget-object v6, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    iget-object v7, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    invoke-virtual {v7}, Lc/t/m/g/o6;->g()Z

    move-result v7

    invoke-virtual {v1, p2, v6, v7}, Lc/t/m/g/y6;->a(Lcom/tencent/map/geolocation/TencentLocation;Lc/t/m/g/v5;Z)Z

    move-result v1

    if-nez v1, :cond_c

    .line 243
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_b

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "discard "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    return v3

    .line 261
    :cond_c
    invoke-virtual {p2}, Lc/t/m/g/v7;->getLatitude()D

    move-result-wide v6

    iput-wide v6, p0, Lc/t/m/g/p6;->N:D

    .line 262
    invoke-virtual {p2}, Lc/t/m/g/v7;->getLongitude()D

    move-result-wide v6

    iput-wide v6, p0, Lc/t/m/g/p6;->O:D

    .line 264
    invoke-virtual {p2}, Lc/t/m/g/v7;->getAccuracy()F

    move-result v1

    cmpg-float v1, v1, v4

    if-gez v1, :cond_d

    invoke-virtual {p2}, Lc/t/m/g/v7;->getAccuracy()F

    move-result v1

    cmpl-float v1, v1, v2

    if-lez v1, :cond_d

    .line 265
    iget-object v1, p0, Lc/t/m/g/p6;->t:Lc/t/m/g/y6;

    invoke-virtual {v1, p2}, Lc/t/m/g/y6;->a(Lc/t/m/g/v7;)V

    .line 266
    iget-object v1, p0, Lc/t/m/g/p6;->t:Lc/t/m/g/y6;

    invoke-virtual {v1, p2}, Lc/t/m/g/y6;->a(Lcom/tencent/map/geolocation/TencentLocation;)V

    .line 270
    :cond_d
    :goto_4
    iget v1, p0, Lc/t/m/g/p6;->Q:I

    if-eqz v1, :cond_e

    if-nez p1, :cond_e

    const/4 v1, 0x1

    goto :goto_5

    :cond_e
    const/4 v1, 0x0

    .line 273
    :goto_5
    iput p1, p0, Lc/t/m/g/p6;->Q:I

    .line 274
    iput-object p2, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    .line 276
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_f

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "mLastLocation location:"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    invoke-virtual {p2}, Lc/t/m/g/v7;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    :cond_f
    iget-object p1, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide p1

    const-wide/16 v6, 0x0

    const/16 v2, 0x2ede

    cmp-long v4, p1, v6

    if-nez v4, :cond_12

    iget-object p1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    invoke-static {p1}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    iget-object p1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_12

    .line 279
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_11

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "interval 0, direct callback, mHandler is null? "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    if-nez p2, :cond_10

    const/4 v3, 0x1

    :cond_10
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 280
    :cond_11
    invoke-virtual {p0, v2}, Lc/t/m/g/p6;->b(I)V

    goto :goto_6

    :cond_12
    if-eqz v1, :cond_15

    .line 281
    iget-object p1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    invoke-static {p1}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    iget-object p1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_15

    .line 282
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_14

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "error_ok, direct callback, mHandler is null? "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    if-nez p2, :cond_13

    const/4 v3, 0x1

    :cond_13
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 283
    :cond_14
    invoke-virtual {p0, v2}, Lc/t/m/g/p6;->b(I)V

    :cond_15
    :goto_6
    return v5
.end method

.method public final a(Lc/t/m/g/k7;Lc/t/m/g/e7;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 654
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Lc/t/m/g/k7;->c()Lc/t/m/g/e7;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 655
    invoke-virtual {p1}, Lc/t/m/g/k7;->c()Lc/t/m/g/e7;

    move-result-object p1

    .line 656
    invoke-virtual {p2}, Lc/t/m/g/e7;->c()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Lc/t/m/g/e7;->c()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :catchall_0
    :cond_1
    :goto_0
    return v0
.end method

.method public final a(Lc/t/m/g/v7;Lcom/tencent/map/geolocation/TencentLocationRequest;)Z
    .locals 3

    const/4 v0, 0x1

    if-nez p2, :cond_0

    return v0

    .line 557
    :cond_0
    invoke-virtual {p2}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getLocMode()I

    move-result v1

    const/16 v2, 0xa

    if-ne v1, v2, :cond_1

    invoke-virtual {p2}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isGpsFirst()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 558
    invoke-virtual {p1}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object p1

    const-string p2, "gps"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    const/4 p1, 0x0

    return p1

    :cond_1
    return v0
.end method

.method public final a(Lcom/tencent/map/geolocation/TencentLocationRequest;)Z
    .locals 9

    const/4 v0, 0x1

    if-nez p1, :cond_0

    return v0

    .line 563
    :cond_0
    iget-object v1, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    .line 566
    :cond_1
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isGpsFirst()Z

    move-result v1

    const-wide/16 v3, 0x1388

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getLocMode()I

    move-result v1

    const/16 v5, 0xa

    if-eq v1, v5, :cond_3

    :cond_2
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getLocMode()I

    move-result v1

    const/16 v5, 0xc

    if-ne v1, v5, :cond_5

    .line 567
    :cond_3
    iget-object p1, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    invoke-virtual {p1}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object p1

    const-string v1, "gps"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-object p1, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    invoke-virtual {p1}, Lc/t/m/g/v7;->getTime()J

    move-result-wide v7

    sub-long/2addr v5, v7

    cmp-long p1, v5, v3

    if-gtz p1, :cond_4

    return v0

    :cond_4
    return v2

    .line 568
    :cond_5
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getLocMode()I

    move-result p1

    const/16 v1, 0xb

    if-ne p1, v1, :cond_7

    .line 569
    iget-object p1, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    invoke-virtual {p1}, Lc/t/m/g/v7;->getProvider()Ljava/lang/String;

    move-result-object p1

    const-string v1, "network"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    iget-object p1, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    invoke-virtual {p1}, Lc/t/m/g/v7;->getTime()J

    move-result-wide v7

    sub-long/2addr v5, v7

    cmp-long p1, v5, v3

    if-gtz p1, :cond_6

    return v0

    :cond_6
    return v2

    :cond_7
    return v0
.end method

.method public final a(Ljava/lang/String;Lc/t/m/g/k7;)Z
    .locals 4

    const-string v0, "mac"

    const-string v1, "{}"

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    if-nez p2, :cond_0

    goto :goto_0

    .line 648
    :cond_0
    :try_start_0
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {p2}, Lc/t/m/g/k7;->d()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    iget-object v1, v1, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-static {v1}, Lc/t/m/g/a7;->a(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p2}, Lc/t/m/g/k7;->h()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 649
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 650
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 651
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p2}, Lc/t/m/g/k7;->d()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 652
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 653
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    return p1

    :catchall_0
    :cond_1
    :goto_0
    return v2
.end method

.method public b(Lcom/tencent/map/geolocation/TencentLocationRequest;Lcom/tencent/map/geolocation/TencentLocationListener;Landroid/os/Looper;)I
    .locals 6

    .line 7
    iget v0, p0, Lc/t/m/g/p6;->r:I

    if-eqz v0, :cond_0

    .line 8
    iget p1, p0, Lc/t/m/g/p6;->r:I

    return p1

    :cond_0
    if-eqz p2, :cond_1

    .line 10
    iget-object v0, p0, Lc/t/m/g/p6;->B:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 11
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    if-eqz p2, :cond_2

    .line 13
    iget-object v0, p0, Lc/t/m/g/p6;->C:Ljava/util/List;

    if-eqz v0, :cond_2

    .line 14
    new-instance v1, Lc/t/m/g/p6$e;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, p0, p2, v2, v3}, Lc/t/m/g/p6$e;-><init>(Lc/t/m/g/p6;Lcom/tencent/map/geolocation/TencentLocationListener;J)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 16
    :cond_2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    const-string v0, "TxLocManagerImpl#requestSingleLocationFresh"

    if-eqz p2, :cond_3

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "mSingleListenerList size: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lc/t/m/g/p6;->B:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    :cond_3
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result p2

    if-eqz p2, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "requestSingle,"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",7.6.1.3.official_1_250818,"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/g5;->g()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lc/t/m/g/p6;->B:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Lc/t/m/g/g5;->k()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    .line 18
    :cond_4
    iget-object p2, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-static {v0, p2}, Lc/t/m/g/b8;->a(Ljava/lang/String;Lc/t/m/g/v5;)V

    if-eqz p1, :cond_6

    .line 21
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_5

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "request: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :cond_5
    iget-object p2, p0, Lc/t/m/g/p6;->K:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-static {p2, p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->copy(Lcom/tencent/map/geolocation/TencentLocationRequest;Lcom/tencent/map/geolocation/TencentLocationRequest;)V

    goto :goto_0

    .line 24
    :cond_6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p2

    if-eqz p2, :cond_7

    const-string p2, "request is null"

    invoke-static {v0, p2}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    :cond_7
    :goto_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Lc/t/m/g/p6;->D:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x7d0

    const/4 p2, 0x0

    cmp-long v5, v1, v3

    if-gez v5, :cond_9

    iget-object v1, p0, Lc/t/m/g/p6;->B:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_9

    .line 27
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "since last single less than 2s , return directly"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    return p2

    .line 31
    :cond_9
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lc/t/m/g/p6;->D:J

    const v1, 0x15f90

    const/16 v2, 0x7530

    .line 32
    invoke-virtual {p0, v1, v2}, Lc/t/m/g/p6;->a(II)Z

    move-result v1

    .line 33
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;)Z

    move-result v2

    if-eqz v1, :cond_c

    if-eqz v2, :cond_c

    .line 36
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_a

    const-string p1, "single message MSG_ID_USER_SINGLE_LOCATION_CHANGED(3103) 1"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    :cond_a
    iget-object p1, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    iget p3, p0, Lc/t/m/g/p6;->Q:I

    const/16 v1, 0xc1f

    invoke-virtual {p0, p1, p3, v1}, Lc/t/m/g/p6;->a(Lc/t/m/g/v7;II)V

    .line 38
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_b

    const-string p1, " cache hit"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_b
    return p2

    .line 42
    :cond_c
    iget-object v1, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    sget-object v2, Lc/t/m/g/p6$d;->a:Lc/t/m/g/p6$d;

    if-ne v1, v2, :cond_e

    .line 44
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_d

    const-string p1, " continues callback is running,send single prepare"

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    const/16 p1, 0xf9d

    .line 45
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->b(I)V

    return p2

    .line 49
    :cond_e
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v1, " no continues callback, start all provider"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    const-wide/16 v0, 0x0

    if-eqz p1, :cond_10

    .line 54
    invoke-virtual {p1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getSmallAppKey()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/tencent/map/geolocation/TencentLocationRequest;->setSmallAppKey(Ljava/lang/String;)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->setInterval(J)Lcom/tencent/map/geolocation/TencentLocationRequest;

    goto :goto_1

    .line 56
    :cond_10
    invoke-static {}, Lcom/tencent/map/geolocation/TencentLocationRequest;->create()Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->setInterval(J)Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object p1

    .line 57
    invoke-virtual {p1, p2}, Lcom/tencent/map/geolocation/TencentLocationRequest;->setAllowGPS(Z)Lcom/tencent/map/geolocation/TencentLocationRequest;

    .line 59
    :goto_1
    sget-object p2, Lc/t/m/g/p6;->i0:Lcom/tencent/map/geolocation/TencentLocationListener;

    invoke-virtual {p0, p1, p2, p3}, Lc/t/m/g/p6;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;Lcom/tencent/map/geolocation/TencentLocationListener;Landroid/os/Looper;)I

    move-result p1

    return p1
.end method

.method public final b(I)V
    .locals 2

    .line 85
    iget-object v0, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    if-nez v0, :cond_1

    .line 86
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "mHandler is null"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    :cond_0
    new-instance v0, Lc/t/m/g/p6$c;

    iget-object v1, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v1}, Lc/t/m/g/v5;->k()Landroid/os/HandlerThread;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lc/t/m/g/p6$c;-><init>(Lc/t/m/g/p6;Landroid/os/Looper;)V

    iput-object v0, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    .line 89
    :cond_1
    iget-object v0, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    return-void
.end method

.method public final b(II)V
    .locals 4

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "unknown"

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_0

    .line 112
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_9

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onStatusChanged error:unknown type! type:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ",status"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_4

    :pswitch_0
    if-eqz p2, :cond_1

    if-eq p2, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "cell enabled"

    goto :goto_0

    :cond_1
    const-string v1, "cell disabled"

    .line 113
    :goto_0
    sget-boolean p1, Lc/t/m/g/a8;->a:Z

    const-string v2, "cell"

    if-eqz p1, :cond_a

    goto :goto_3

    :pswitch_1
    const-string p1, "gps"

    if-eqz p2, :cond_5

    if-eq p2, v2, :cond_4

    const/4 v2, 0x3

    if-eq p2, v2, :cond_3

    const/4 v2, 0x4

    if-eq p2, v2, :cond_2

    goto :goto_1

    :cond_2
    const-string v1, "gps unavailable"

    goto :goto_1

    :cond_3
    const-string v1, "gps available"

    goto :goto_1

    :cond_4
    const-string v1, "gps enabled"

    goto :goto_1

    :cond_5
    const-string v1, "gps disabled"

    :goto_1
    move-object v2, p1

    goto :goto_5

    :pswitch_2
    const/4 p1, 0x5

    if-eqz p2, :cond_8

    if-eq p2, v2, :cond_7

    if-eq p2, p1, :cond_6

    goto :goto_2

    :cond_6
    const-string v1, "location service switch is off"

    goto :goto_2

    :cond_7
    const-string v1, "wifi enabled"

    goto :goto_2

    :cond_8
    const-string v1, "wifi disabled"

    :goto_2
    const-string v2, "wifi"

    if-eq p2, p1, :cond_a

    .line 135
    sget-boolean p1, Lc/t/m/g/p8;->a:Z

    if-eqz p1, :cond_a

    :goto_3
    const/4 p2, 0x2

    .line 113
    const-string v1, "location permission denied"

    goto :goto_5

    :cond_9
    :goto_4
    const/4 v1, 0x0

    move-object v2, v1

    .line 146
    :cond_a
    :goto_5
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result p1

    if-eqz p1, :cond_b

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "s:"

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    :cond_b
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_c

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "onStatusChanged: "

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 148
    :cond_c
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result p1

    if-eqz p1, :cond_d

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "status,"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    .line 150
    :cond_d
    iget-object p1, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    if-eqz p1, :cond_f

    const/16 v0, 0xc1e

    .line 151
    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 152
    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_e

    .line 154
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 156
    :cond_e
    invoke-virtual {v0}, Landroid/os/Bundle;->clear()V

    const-string v3, "name"

    .line 157
    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "status"

    .line 158
    invoke-virtual {v0, v2, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p2, "desc"

    .line 159
    invoke-virtual {v0, p2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 160
    invoke-virtual {p1, v0}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    .line 161
    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_f
    return-void

    :pswitch_data_0
    .packed-switch 0x2ee1
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public b(ILcom/tencent/map/geolocation/TencentLocationListener;)V
    .locals 1

    .line 73
    iget-object v0, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-static {v0}, Lc/t/m/g/i6;->a(Lc/t/m/g/v5;)Lc/t/m/g/i6;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lc/t/m/g/i6;->b(ILcom/tencent/map/geolocation/TencentLocationListener;)V

    return-void
.end method

.method public final b(Landroid/os/Looper;)V
    .locals 3

    const-string v0, "TxLocManagerImpl#restartProviders"

    .line 60
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "restartProviders in"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 65
    :cond_0
    iget-object v1, p0, Lc/t/m/g/p6;->d0:[B

    monitor-enter v1

    .line 66
    :try_start_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "restartProviders in got lock"

    invoke-static {v0, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 67
    :cond_1
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->a(Landroid/os/Looper;)V

    const/4 p1, 0x0

    .line 68
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->a(Z)V

    .line 70
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 71
    invoke-virtual {p0}, Lc/t/m/g/p6;->r()V

    .line 72
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final b(Lc/t/m/g/e7;)V
    .locals 9

    .line 90
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "onCellInfoEvent"

    const-string v1, "TxLocManagerImpl#onCellInfoEvent"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    :cond_0
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->a(Lc/t/m/g/e7;)V

    .line 92
    iget-object v0, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    if-eqz v0, :cond_1

    .line 94
    new-instance v1, Lc/t/m/g/d;

    iget v2, p1, Lc/t/m/g/e7;->b:I

    iget v3, p1, Lc/t/m/g/e7;->c:I

    iget v4, p1, Lc/t/m/g/e7;->d:I

    iget-wide v5, p1, Lc/t/m/g/e7;->f:J

    iget v7, p1, Lc/t/m/g/e7;->e:I

    iget-object p1, p1, Lc/t/m/g/e7;->a:Lc/t/m/g/e7$a;

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v8

    invoke-direct/range {v1 .. v8}, Lc/t/m/g/d;-><init>(IIIJII)V

    .line 95
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 96
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 97
    invoke-virtual {v0, v1, p1}, Lc/t/m/g/b;->a(Lc/t/m/g/d;Ljava/util/List;)V

    :cond_1
    return-void
.end method

.method public final b(Lc/t/m/g/f7;)V
    .locals 2

    .line 104
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "onGpsInfoEvent"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 105
    :cond_0
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->a(Lc/t/m/g/f7;)V

    .line 106
    iget-object v0, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    if-eqz v0, :cond_1

    .line 108
    iget-object v1, p1, Lc/t/m/g/f7;->a:Landroid/location/Location;

    invoke-virtual {v0, v1}, Lc/t/m/g/b;->a(Landroid/location/Location;)V

    .line 109
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lc/t/m/g/p6;->W:J

    .line 111
    :cond_1
    invoke-static {}, Lc/t/m/g/t5;->j()Lc/t/m/g/t5;

    move-result-object v0

    iget-object p1, p1, Lc/t/m/g/f7;->a:Landroid/location/Location;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Lc/t/m/g/t5;->a(ILandroid/location/Location;)V

    return-void
.end method

.method public final b(Lc/t/m/g/k7;)V
    .locals 3

    .line 98
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    const-string v1, "TxLocationManagerImpl"

    if-eqz v0, :cond_0

    const-string v0, "onWifiInfoEvent"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "onWifiInfoEvent mHandler is null? "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    if-nez v2, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 100
    :cond_2
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->a(Lc/t/m/g/k7;)V

    .line 101
    iget-object v0, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    if-eqz v0, :cond_3

    .line 103
    invoke-virtual {p1}, Lc/t/m/g/k7;->b()Ljava/util/List;

    move-result-object p1

    invoke-virtual {v0, p1}, Lc/t/m/g/b;->a(Ljava/util/List;)V

    :cond_3
    return-void
.end method

.method public b(Lcom/tencent/map/geolocation/TencentLocationListener;)V
    .locals 2

    .line 74
    iget-object v0, p0, Lc/t/m/g/p6;->I:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_1

    .line 75
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    if-eqz v1, :cond_1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 76
    iget-object v1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 77
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "TxLocationManagerImpl"

    const-string v1, "removeLocationListener direct"

    invoke-static {p1, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    :cond_0
    iget-object p1, p0, Lc/t/m/g/p6;->B:Ljava/util/List;

    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    if-eqz p1, :cond_1

    .line 79
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 80
    invoke-virtual {p0, p1}, Lc/t/m/g/p6;->c(Lcom/tencent/map/geolocation/TencentLocationListener;)V

    .line 83
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final b()Z
    .locals 2

    .line 84
    iget v0, p0, Lc/t/m/g/p6;->Q:I

    const/16 v1, 0x194

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final b(Ljava/lang/String;)Z
    .locals 1

    if-eqz p1, :cond_1

    .line 162
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x1

    return p1

    .line 163
    :cond_1
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "TxLocationManagerImpl"

    const-string v0, "key is empty"

    invoke-static {p1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 p1, 0x0

    return p1
.end method

.method public final c()Lc/t/m/g/l6;
    .locals 2

    .line 71
    iget-object v0, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v0}, Lc/t/m/g/v5;->m()Z

    move-result v0

    if-nez v0, :cond_1

    .line 72
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "createCellProvider: failed"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    return-object v0

    .line 75
    :cond_1
    new-instance v0, Lc/t/m/g/l6;

    iget-object v1, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-direct {v0, v1}, Lc/t/m/g/l6;-><init>(Lc/t/m/g/v5;)V

    return-object v0
.end method

.method public c(I)V
    .locals 2

    .line 60
    iget v0, p0, Lc/t/m/g/p6;->b:I

    if-ne v0, p1, :cond_0

    return-void

    .line 63
    :cond_0
    iget-object v0, p0, Lc/t/m/g/p6;->I:Ljava/lang/Object;

    monitor-enter v0

    .line 64
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    invoke-static {v1}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    .line 65
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v1, "removeUpdates MUST called before set coordinate type!"

    invoke-direct {p1, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 68
    :cond_2
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    iput p1, p0, Lc/t/m/g/p6;->b:I

    return-void

    :catchall_0
    move-exception p1

    .line 70
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public c(Lcom/tencent/map/geolocation/TencentLocationListener;)V
    .locals 5

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "removeUpdates,"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-nez p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    .line 6
    :cond_1
    invoke-static {}, Lc/t/m/g/o8;->a()Lc/t/m/g/o8;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/o8;->d()V

    .line 7
    iget-object v0, p0, Lc/t/m/g/p6;->I:Ljava/lang/Object;

    monitor-enter v0

    .line 8
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    if-eqz v2, :cond_3

    if-eqz p1, :cond_2

    .line 10
    invoke-interface {v2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    .line 12
    :cond_2
    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 15
    :cond_3
    :goto_1
    iget-object v2, p0, Lc/t/m/g/p6;->B:Ljava/util/List;

    if-eqz v2, :cond_5

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    if-eqz p1, :cond_4

    .line 17
    iget-object v2, p0, Lc/t/m/g/p6;->B:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_2

    .line 19
    :cond_4
    iget-object v2, p0, Lc/t/m/g/p6;->B:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 22
    :cond_5
    :goto_2
    iget-object v2, p0, Lc/t/m/g/p6;->C:Ljava/util/List;

    if-eqz v2, :cond_8

    if-eqz p1, :cond_7

    .line 24
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lc/t/m/g/p6$e;

    .line 25
    invoke-static {v3}, Lc/t/m/g/p6$e;->a(Lc/t/m/g/p6$e;)Lcom/tencent/map/geolocation/TencentLocationListener;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    .line 26
    iget-object p1, p0, Lc/t/m/g/p6;->C:Ljava/util/List;

    invoke-interface {p1, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    goto :goto_3

    .line 31
    :cond_7
    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 34
    :cond_8
    :goto_3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 36
    iget-object p1, p0, Lc/t/m/g/p6;->B:Ljava/util/List;

    if-eqz p1, :cond_e

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_e

    iget-object p1, p0, Lc/t/m/g/p6;->A:Ljava/util/List;

    if-eqz p1, :cond_e

    .line 37
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_e

    .line 38
    iget-object p1, p0, Lc/t/m/g/p6;->d0:[B

    monitor-enter p1

    .line 39
    :try_start_1
    invoke-virtual {p0, v1}, Lc/t/m/g/p6;->a(Z)V

    .line 40
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "shutdown all providers"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 42
    :cond_9
    :try_start_2
    iget-object v0, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    .line 43
    invoke-virtual {v0}, Lc/t/m/g/p6$c;->c()V

    .line 44
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "TxLocationManagerImpl"

    const-string v2, "mHandler set null"

    invoke-static {v0, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 45
    :cond_a
    iput-object v1, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    .line 47
    :cond_b
    iget-object v0, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    if-eqz v0, :cond_d

    .line 48
    invoke-virtual {v0}, Lc/t/m/g/p6$f;->a()V

    .line 49
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "TxLocationManagerImpl"

    const-string v2, "mUserHandler set null"

    invoke-static {v0, v2}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    :cond_c
    iput-object v1, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    .line 53
    :try_start_3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_d

    const-string v1, "TxLocationManagerImpl"

    const-string v2, "handler thread quit error!"

    invoke-static {v1, v2, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 55
    :cond_d
    :goto_4
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 57
    invoke-virtual {p0}, Lc/t/m/g/p6;->n()V

    return-void

    :catchall_1
    move-exception v0

    .line 58
    :try_start_4
    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v0

    :cond_e
    return-void

    :catchall_2
    move-exception p1

    .line 59
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    throw p1
.end method

.method public final d()Lc/t/m/g/o6;
    .locals 3

    .line 3
    iget-object v0, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v0}, Lc/t/m/g/v5;->l()Z

    move-result v0

    if-nez v0, :cond_1

    .line 4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "createGpsProvider: failed"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    return-object v0

    .line 7
    :cond_1
    new-instance v0, Lc/t/m/g/o6;

    iget-object v1, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    iget-boolean v2, p0, Lc/t/m/g/p6;->s:Z

    invoke-direct {v0, v1, v2}, Lc/t/m/g/o6;-><init>(Lc/t/m/g/v5;Z)V

    return-object v0
.end method

.method public final e()Lc/t/m/g/r6;
    .locals 2

    .line 2
    iget-object v0, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v0}, Lc/t/m/g/v5;->m()Z

    move-result v0

    if-nez v0, :cond_1

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "createNewCellProvider: failed"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    return-object v0

    .line 6
    :cond_1
    new-instance v0, Lc/t/m/g/r6;

    iget-object v1, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-direct {v0, v1}, Lc/t/m/g/r6;-><init>(Lc/t/m/g/v5;)V

    return-object v0
.end method

.method public final f()Lc/t/m/g/t6;
    .locals 2

    .line 2
    iget-object v0, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v0}, Lc/t/m/g/v5;->l()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lc/t/m/g/m7;->a:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 6
    :cond_0
    new-instance v0, Lc/t/m/g/t6;

    iget-object v1, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-direct {v0, v1}, Lc/t/m/g/t6;-><init>(Lc/t/m/g/v5;)V

    return-object v0

    .line 7
    :cond_1
    :goto_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "createNlpProvider: failed"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 v0, 0x0

    return-object v0
.end method

.method public final g()Lc/t/m/g/a7;
    .locals 2

    .line 2
    iget-object v0, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v0}, Lc/t/m/g/v5;->n()Z

    move-result v0

    if-nez v0, :cond_1

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "createWifiProvider: failed"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    return-object v0

    .line 6
    :cond_1
    new-instance v0, Lc/t/m/g/a7;

    iget-object v1, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-direct {v0, v1}, Lc/t/m/g/a7;-><init>(Lc/t/m/g/v5;)V

    return-object v0
.end method

.method public final h()Lc/t/m/g/c;
    .locals 4

    .line 2
    :try_start_0
    iget-object v0, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v0}, Lc/t/m/g/v5;->a()Lc/t/m/g/w5;

    move-result-object v0

    .line 3
    new-instance v1, Lc/t/m/g/c;

    invoke-virtual {v0}, Lc/t/m/g/w5;->c()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v3, "7.6.1.3.official_1"

    :try_start_1
    invoke-virtual {v0}, Lc/t/m/g/w5;->a()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v3, v0}, Lc/t/m/g/c;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v1

    :catchall_0
    move-exception v0

    .line 6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "TxLocationManagerImpl"

    const-string v2, "getAppInfo error."

    invoke-static {v1, v2, v0}, Lc/t/m/g/f8;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 7
    :cond_0
    new-instance v0, Lc/t/m/g/c;

    const-string v1, "unknown"

    invoke-direct {v0, v1, v1, v1}, Lc/t/m/g/c;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public i()I
    .locals 1

    .line 2
    iget v0, p0, Lc/t/m/g/p6;->b:I

    return v0
.end method

.method public final j()Lc/t/m/g/g7;
    .locals 21

    move-object/from16 v0, p0

    .line 2
    iget-object v1, v0, Lc/t/m/g/p6;->v:Lc/t/m/g/k7;

    .line 3
    iget-object v2, v0, Lc/t/m/g/p6;->u:Lc/t/m/g/e7;

    .line 4
    iget-object v3, v0, Lc/t/m/g/p6;->x:Lc/t/m/g/f7;

    .line 5
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    const-string v5, "TxLocationManagerImpl"

    if-eqz v4, :cond_0

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "getFromLastKnownInfo, mLastWifiInfo: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v0, Lc/t/m/g/p6;->v:Lc/t/m/g/k7;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "getFromLastKnownInfo, mLastCellInfo: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v0, Lc/t/m/g/p6;->u:Lc/t/m/g/e7;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    :cond_1
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "getFromLastKnownInfo, mLastGpsInfo: "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v6, v0, Lc/t/m/g/p6;->x:Lc/t/m/g/f7;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v5, v4}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    const/4 v4, 0x1

    const/4 v6, 0x0

    if-eqz v1, :cond_6

    .line 13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/32 v9, 0xea60

    invoke-virtual {v1, v7, v8, v9, v10}, Lc/t/m/g/k7;->a(JJ)Z

    move-result v7

    .line 14
    iget-object v8, v0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-static {v8}, Lc/t/m/g/p8;->a(Lc/t/m/g/v5;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8, v1}, Lc/t/m/g/p6;->a(Ljava/lang/String;Lc/t/m/g/k7;)Z

    move-result v8

    .line 15
    sget-boolean v9, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->isForeground:Z

    if-nez v9, :cond_3

    invoke-virtual {v0, v1, v2}, Lc/t/m/g/p6;->a(Lc/t/m/g/k7;Lc/t/m/g/e7;)Z

    move-result v9

    if-eqz v9, :cond_3

    const/4 v9, 0x1

    goto :goto_0

    :cond_3
    const/4 v9, 0x0

    :goto_0
    if-nez v7, :cond_5

    if-nez v8, :cond_4

    if-eqz v9, :cond_5

    :cond_4
    const/4 v10, 0x1

    goto :goto_1

    :cond_5
    const/4 v10, 0x0

    .line 16
    :goto_1
    invoke-virtual {v1, v10}, Lc/t/m/g/k7;->a(Z)V

    goto :goto_2

    :cond_6
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    :goto_2
    if-nez v3, :cond_7

    .line 21
    invoke-virtual {v0}, Lc/t/m/g/p6;->t()Lc/t/m/g/f7;

    move-result-object v10

    if-eqz v10, :cond_7

    move-object v3, v10

    const/4 v10, 0x1

    goto :goto_3

    :cond_7
    const/4 v10, 0x0

    :goto_3
    if-eqz v3, :cond_8

    .line 27
    invoke-virtual {v0}, Lc/t/m/g/p6;->l()Z

    move-result v11

    if-nez v11, :cond_8

    if-nez v10, :cond_8

    const/4 v11, 0x1

    goto :goto_4

    :cond_8
    const/4 v11, 0x0

    :goto_4
    if-nez v2, :cond_9

    const/4 v12, 0x1

    goto :goto_5

    :cond_9
    const/4 v12, 0x0

    :goto_5
    if-eqz v1, :cond_a

    if-nez v7, :cond_a

    if-nez v8, :cond_a

    if-nez v9, :cond_a

    goto :goto_6

    :cond_a
    const/4 v4, 0x0

    .line 30
    :goto_6
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    const-string v13, "getFromLastKnownInfo"

    const-string v14, ","

    if-eqz v6, :cond_b

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v15, "checkwifi:"

    invoke-direct {v6, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1, v2}, Lc/t/m/g/p6;->a(Lc/t/m/g/k7;Lc/t/m/g/e7;)Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v13, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 31
    :cond_b
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_c

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "isForeground:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-boolean v7, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->isForeground:Z

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v13, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 32
    :cond_c
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_d

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "isGpsValid:"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Lc/t/m/g/p6;->l()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, ",isUseGpsCach:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v13, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    :cond_d
    invoke-static {}, Lc/t/m/g/f8;->c()Z

    move-result v6

    if-eqz v6, :cond_e

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "combine,"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lc/t/m/g/b8;->a(Ljava/lang/String;)V

    :cond_e
    const/4 v6, 0x0

    if-eqz v11, :cond_10

    .line 36
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v3

    if-eqz v3, :cond_f

    const-string v3, "getFromLastKnownInfo, gps is invalid!"

    invoke-static {v5, v3}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    move-object v3, v6

    :cond_10
    if-eqz v12, :cond_12

    .line 40
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v7

    if-eqz v7, :cond_11

    const-string v7, "getFromLastKnownInfo, cellInfo is invalid! start to renew again"

    invoke-static {v5, v7}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    :cond_11
    iget-object v7, v0, Lc/t/m/g/p6;->h:Lc/t/m/g/r6;

    if-eqz v7, :cond_12

    .line 42
    iget-object v2, v0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v7, v2}, Lc/t/m/g/r6;->a(Lc/t/m/g/v5;)Lc/t/m/g/e7;

    move-result-object v2

    :cond_12
    if-eqz v4, :cond_14

    .line 47
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_13

    const-string v1, "getFromLastKnownInfo, wifiInfo is invalid! wifi is null or not fresh "

    invoke-static {v5, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_13
    move-object/from16 v16, v6

    goto :goto_7

    :cond_14
    move-object/from16 v16, v1

    :goto_7
    if-eqz v2, :cond_16

    if-eqz v3, :cond_16

    .line 51
    iget v1, v2, Lc/t/m/g/e7;->d:I

    .line 52
    iget-wide v7, v2, Lc/t/m/g/e7;->f:J

    .line 53
    iget-object v4, v3, Lc/t/m/g/f7;->a:Landroid/location/Location;

    .line 55
    new-instance v9, Landroid/os/Bundle;

    invoke-direct {v9}, Landroid/os/Bundle;-><init>()V

    .line 56
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ""

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v11, "cellkey"

    invoke-virtual {v9, v11, v10}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v10, "location"

    .line 57
    invoke-virtual {v9, v10, v4}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 60
    iget-object v4, v0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    const-string v10, "cell"

    invoke-virtual {v4, v10}, Lc/t/m/g/v5;->a(Ljava/lang/String;)Lc/t/m/g/x5;

    move-result-object v4

    if-eqz v4, :cond_16

    .line 62
    invoke-virtual {v4, v9}, Lc/t/m/g/x5;->a(Landroid/os/Bundle;)Z

    move-result v4

    if-nez v4, :cond_16

    .line 64
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v2

    if-eqz v2, :cond_15

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "getFromLastKnownInfo: discard bad cell("

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    move-object/from16 v17, v6

    goto :goto_8

    :cond_16
    move-object/from16 v17, v2

    .line 69
    :goto_8
    new-instance v15, Lc/t/m/g/g7;

    iget-object v1, v0, Lc/t/m/g/p6;->n:Lc/t/m/g/j6;

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Lc/t/m/g/j6;->a()Ljava/util/List;

    move-result-object v6

    :cond_17
    move-object/from16 v19, v6

    iget-object v1, v0, Lc/t/m/g/p6;->g0:Ljava/util/concurrent/CopyOnWriteArrayList;

    move-object/from16 v20, v1

    move-object/from16 v18, v3

    invoke-direct/range {v15 .. v20}, Lc/t/m/g/g7;-><init>(Lc/t/m/g/k7;Lc/t/m/g/e7;Lc/t/m/g/f7;Ljava/util/List;Ljava/util/List;)V

    return-object v15
.end method

.method public k()Lcom/tencent/map/geolocation/TencentLocation;
    .locals 1

    .line 2
    iget v0, p0, Lc/t/m/g/p6;->Q:I

    if-nez v0, :cond_0

    .line 3
    iget-object v0, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    invoke-virtual {p0, v0}, Lc/t/m/g/p6;->a(Lc/t/m/g/v7;)V

    .line 4
    iget-object v0, p0, Lc/t/m/g/p6;->M:Lc/t/m/g/v7;

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public final l()Z
    .locals 4

    .line 2
    iget-object v0, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    const-string v1, "TxLocationManagerImpl"

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 3
    invoke-virtual {v0}, Lc/t/m/g/o6;->g()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    invoke-virtual {v0}, Lc/t/m/g/o6;->f()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    const/4 v2, 0x1

    .line 4
    :cond_0
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "gps enable and isavailable: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-nez v2, :cond_2

    .line 9
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "isGpsValid: provider="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return v2
.end method

.method public final m()Z
    .locals 3

    .line 2
    iget-object v0, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "no_wifi_freq_limit"

    .line 4
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    :cond_0
    return v1
.end method

.method public final n()V
    .locals 5

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lc/t/m/g/p6;->G:I

    const/4 v1, 0x0

    .line 3
    iput-object v1, p0, Lc/t/m/g/p6;->v:Lc/t/m/g/k7;

    .line 4
    iput-object v1, p0, Lc/t/m/g/p6;->u:Lc/t/m/g/e7;

    .line 5
    iput-object v1, p0, Lc/t/m/g/p6;->x:Lc/t/m/g/f7;

    .line 6
    iput-object v1, p0, Lc/t/m/g/p6;->P:Lc/t/m/g/v7;

    const-wide/16 v2, 0x0

    .line 7
    iput-wide v2, p0, Lc/t/m/g/p6;->H:J

    .line 8
    iput-object v1, p0, Lc/t/m/g/p6;->a0:Ljava/lang/String;

    .line 9
    sput-wide v2, Lc/t/m/g/g7;->f:J

    .line 10
    iput-boolean v0, p0, Lc/t/m/g/p6;->X:Z

    .line 11
    iput-boolean v0, p0, Lc/t/m/g/p6;->Y:Z

    const/4 v1, -0x1

    .line 12
    iput v1, p0, Lc/t/m/g/p6;->a:I

    .line 13
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "mRunningStatus(Normal, Daemon, Single, Stop): "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "TxLocManagerImpl#reset"

    invoke-static {v4, v1}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    :cond_0
    sget-object v1, Lc/t/m/g/p6$d;->d:Lc/t/m/g/p6$d;

    iput-object v1, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    .line 15
    iput-wide v2, p0, Lc/t/m/g/p6;->L:J

    .line 16
    iput v0, p0, Lc/t/m/g/p6;->Z:I

    .line 17
    iput-wide v2, p0, Lc/t/m/g/p6;->b0:J

    .line 22
    iget-object v0, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    const-string v1, "cell"

    invoke-virtual {v0, v1}, Lc/t/m/g/v5;->a(Ljava/lang/String;)Lc/t/m/g/x5;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 24
    invoke-virtual {v0}, Lc/t/m/g/x5;->a()V

    .line 27
    :cond_1
    iget-object v0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    if-eqz v0, :cond_2

    .line 28
    const-string v1, ""

    invoke-virtual {v0, v1}, Lc/t/m/g/w5;->c(Ljava/lang/String;)V

    .line 29
    iget-object v0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v0, v2, v3}, Lc/t/m/g/w5;->a(J)V

    .line 30
    iget-object v0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v0, v2, v3}, Lc/t/m/g/w5;->b(J)V

    .line 31
    iget-object v0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v0, v2, v3}, Lc/t/m/g/w5;->d(J)V

    .line 32
    iget-object v0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v0, v2, v3}, Lc/t/m/g/w5;->c(J)V

    .line 33
    iget-object v0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v0, v1}, Lc/t/m/g/w5;->e(Ljava/lang/String;)V

    .line 34
    iget-object v0, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    iget-object v1, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    invoke-virtual {v0, v1}, Lc/t/m/g/w5;->a(Lc/t/m/g/p6$d;)V

    .line 36
    :cond_2
    invoke-static {}, Lc/t/m/g/e6;->c()V

    return-void
.end method

.method public final o()V
    .locals 2

    .line 2
    iget-object v0, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    sget-object v1, Lc/t/m/g/p6$d;->c:Lc/t/m/g/p6$d;

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    .line 3
    invoke-virtual {p0, v0}, Lc/t/m/g/p6;->c(Lcom/tencent/map/geolocation/TencentLocationListener;)V

    .line 4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "singleLocReset remove update!"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void

    .line 7
    :cond_1
    invoke-static {}, Lcom/tencent/map/geolocation/TencentLocationRequest;->create()Lcom/tencent/map/geolocation/TencentLocationRequest;

    move-result-object v0

    .line 8
    iget-object v1, p0, Lc/t/m/g/p6;->K:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-static {v1, v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->copy(Lcom/tencent/map/geolocation/TencentLocationRequest;Lcom/tencent/map/geolocation/TencentLocationRequest;)V

    return-void
.end method

.method public p()Z
    .locals 3

    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lc/t/m/g/p6;->G:I

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "LOC"

    const-string v2, "start indoor"

    invoke-static {v1, v2}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return v0
.end method

.method public final q()V
    .locals 5

    .line 2
    iget-object v0, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    .line 3
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "send msg MSG_ID_TIMED_CALLBACK, startTimedCallback, interval is "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v1}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TxLocationManagerImpl"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    :cond_0
    iget-object v0, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide v0

    const/16 v2, 0x2edf

    invoke-virtual {p0, v2, v0, v1}, Lc/t/m/g/p6;->a(IJ)V

    :cond_1
    return-void
.end method

.method public final r()V
    .locals 11

    .line 2
    iget-object v0, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    const-string v1, "TxLocManagerImpl#startupProviders"

    if-nez v0, :cond_0

    .line 3
    new-instance v0, Lc/t/m/g/p6$c;

    iget-object v2, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    invoke-virtual {v2}, Lc/t/m/g/v5;->k()Landroid/os/HandlerThread;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, p0, v2}, Lc/t/m/g/p6$c;-><init>(Lc/t/m/g/p6;Landroid/os/Looper;)V

    iput-object v0, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    .line 4
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "new mHandler"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {v0}, Lc/t/m/g/p6$c;->c()V

    .line 7
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "mHandler != null"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    :cond_1
    :goto_0
    invoke-static {}, Lc/t/m/g/l8;->a()Ljava/util/HashMap;

    move-result-object v0

    const-string v2, "deny_secret_info"

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    .line 11
    invoke-static {v2}, Lc/t/m/g/g5;->a(Z)V

    .line 14
    :cond_2
    invoke-virtual {p0}, Lc/t/m/g/p6;->u()Z

    move-result v0

    .line 15
    sget-object v3, Lc/t/m/g/p6$d;->b:Lc/t/m/g/p6$d;

    iget-object v4, p0, Lc/t/m/g/p6;->S:Lc/t/m/g/p6$d;

    const/4 v5, 0x0

    if-ne v3, v4, :cond_3

    const/4 v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    .line 16
    :goto_1
    iget-object v4, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    .line 18
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "startupProviders start mHandler is null? "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    if-nez v7, :cond_4

    const/4 v7, 0x1

    goto :goto_2

    :cond_4
    const/4 v7, 0x0

    :goto_2
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v1, v6}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    :cond_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget-wide v8, p0, Lc/t/m/g/p6;->c0:J

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x7530

    cmp-long v10, v6, v8

    if-lez v10, :cond_6

    .line 21
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iput-wide v6, p0, Lc/t/m/g/p6;->c0:J

    .line 22
    invoke-static {}, Lc/t/m/g/r5;->k()Lc/t/m/g/r5;

    move-result-object v6

    invoke-virtual {v6}, Lc/t/m/g/y1;->e()I

    .line 23
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_6

    const-string v6, "ReflowStatisticsLogProvider startup"

    invoke-static {v1, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    :cond_6
    invoke-static {}, Lc/t/m/g/l5;->k()Lc/t/m/g/l5;

    move-result-object v6

    invoke-virtual {v6}, Lc/t/m/g/y1;->e()I

    .line 26
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v6

    if-eqz v6, :cond_7

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "request {interval: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v7}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide v7

    invoke-virtual {v6, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, ", level: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    .line 27
    invoke-virtual {v7}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getRequestLevel()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", gps: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v7}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isAllowGPS()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, ", direct: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    .line 28
    invoke-virtual {v7}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isAllowDirection()Z

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v7, "}"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "LOC"

    .line 29
    invoke-static {v7, v6}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 33
    :cond_7
    iget-object v6, p0, Lc/t/m/g/p6;->q:Lc/t/m/g/u6;

    invoke-virtual {v6, v4, v3}, Lc/t/m/g/u6;->a(Landroid/os/Handler;Z)V

    .line 34
    iget-boolean v6, p0, Lc/t/m/g/p6;->i:Z

    if-eqz v6, :cond_8

    if-eqz v0, :cond_9

    .line 35
    iget-object v6, p0, Lc/t/m/g/p6;->h:Lc/t/m/g/r6;

    invoke-static {v6}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-static {v4}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 36
    iget-object v6, p0, Lc/t/m/g/p6;->h:Lc/t/m/g/r6;

    invoke-virtual {v6, v4, v3}, Lc/t/m/g/r6;->a(Landroid/os/Handler;Z)V

    goto :goto_3

    :cond_8
    if-eqz v0, :cond_9

    .line 39
    iget-object v6, p0, Lc/t/m/g/p6;->g:Lc/t/m/g/l6;

    invoke-static {v6}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    invoke-static {v4}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    .line 40
    iget-object v6, p0, Lc/t/m/g/p6;->g:Lc/t/m/g/l6;

    invoke-virtual {v6, v4}, Lc/t/m/g/l6;->a(Landroid/os/Handler;)V

    :cond_9
    :goto_3
    if-eqz v0, :cond_a

    .line 43
    iget-object v0, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    invoke-static {v0}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-static {v4}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 44
    iget-object v0, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    iget-object v6, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v6}, Lc/t/m/g/w5;->w()J

    move-result-wide v6

    invoke-virtual {v0, v6, v7}, Lc/t/m/g/a7;->b(J)V

    .line 45
    iget-object v0, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    iget-object v6, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    iget-object v7, p0, Lc/t/m/g/p6;->e:Landroid/os/Handler;

    invoke-virtual {v0, v4, v6, v7, v3}, Lc/t/m/g/a7;->a(Landroid/os/Handler;Landroid/os/Handler;Landroid/os/Handler;Z)V

    .line 47
    :cond_a
    iget-object v0, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    invoke-static {v0}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isAllowGPS()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {v4}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 48
    iget-object v0, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    iget v6, p0, Lc/t/m/g/p6;->b:I

    if-ne v6, v2, :cond_b

    const/4 v6, 0x1

    goto :goto_4

    :cond_b
    const/4 v6, 0x0

    :goto_4
    invoke-virtual {v0, v6}, Lc/t/m/g/o6;->c(Z)V

    .line 49
    iget-object v0, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    iget v6, p0, Lc/t/m/g/p6;->F:I

    invoke-virtual {v0, v6}, Lc/t/m/g/o6;->b(I)V

    .line 50
    iget-object v0, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    iget-boolean v6, p0, Lc/t/m/g/p6;->s:Z

    invoke-virtual {v0, v6}, Lc/t/m/g/o6;->b(Z)V

    .line 51
    iget-object v0, p0, Lc/t/m/g/p6;->j:Lc/t/m/g/o6;

    iget-object v6, p0, Lc/t/m/g/p6;->d:Lc/t/m/g/p6$f;

    iget-object v7, p0, Lc/t/m/g/p6;->e:Landroid/os/Handler;

    invoke-virtual {v0, v4, v6, v7, v3}, Lc/t/m/g/o6;->a(Landroid/os/Handler;Landroid/os/Handler;Landroid/os/Handler;Z)V

    :cond_c
    const/4 v0, 0x0

    if-eqz v3, :cond_d

    goto/16 :goto_7

    .line 61
    :cond_d
    iget-object v6, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isAllowBLE()Z

    move-result v6

    if-eqz v6, :cond_f

    invoke-static {}, Lc/t/m/g/l8;->a()Ljava/util/HashMap;

    move-result-object v6

    const-string v7, "collect_bles"

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_e

    goto :goto_5

    .line 64
    :cond_e
    new-instance v6, Lc/t/m/g/j6;

    iget-object v7, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    iget-object v7, v7, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-direct {v6, v7}, Lc/t/m/g/j6;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lc/t/m/g/p6;->n:Lc/t/m/g/j6;

    goto :goto_6

    .line 65
    :cond_f
    :goto_5
    iput-object v0, p0, Lc/t/m/g/p6;->n:Lc/t/m/g/j6;

    .line 69
    :goto_6
    iget-object v6, p0, Lc/t/m/g/p6;->n:Lc/t/m/g/j6;

    invoke-static {v6}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_11

    invoke-static {v4}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_11

    .line 70
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_10

    const-string v6, "blue.startup()"

    invoke-static {v1, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    :cond_10
    iget-object v6, p0, Lc/t/m/g/p6;->n:Lc/t/m/g/j6;

    invoke-virtual {v6, v4}, Lc/t/m/g/j6;->a(Landroid/os/Handler;)V

    .line 73
    :cond_11
    invoke-static {v4}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_13

    .line 74
    iget-object v6, p0, Lc/t/m/g/p6;->o:Lc/t/m/g/q6;

    invoke-virtual {v6, v4}, Lc/t/m/g/q6;->b(Landroid/os/Handler;)V

    .line 75
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_12

    const-string v6, "NetworkMonitor.startup()"

    invoke-static {v1, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    :cond_12
    iget-object v6, p0, Lc/t/m/g/p6;->p:Lc/t/m/g/w6;

    invoke-virtual {v6}, Lc/t/m/g/i3;->f()I

    .line 77
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_13

    const-string v6, "ThreadPoolManger.startup()"

    invoke-static {v1, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    :cond_13
    iget-object v6, p0, Lc/t/m/g/p6;->m:Lc/t/m/g/n6;

    invoke-static {v6}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15

    iget-object v6, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v6}, Lcom/tencent/map/geolocation/TencentLocationRequest;->isAllowDirection()Z

    move-result v6

    if-eqz v6, :cond_15

    invoke-static {v4}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_15

    .line 80
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v6

    if-eqz v6, :cond_14

    const-string v6, "direct.startup()"

    invoke-static {v1, v6}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    :cond_14
    iget-object v6, p0, Lc/t/m/g/p6;->m:Lc/t/m/g/n6;

    invoke-virtual {v6, v4}, Lc/t/m/g/n6;->a(Landroid/os/Handler;)V

    :cond_15
    :goto_7
    if-eqz v4, :cond_16

    const/16 v6, 0xf97

    const-wide/16 v7, 0x2710

    .line 86
    invoke-virtual {v4, v6, v7, v8}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 88
    :cond_16
    invoke-static {v4}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1b

    .line 89
    invoke-static {}, Lc/t/m/g/l8;->a()Ljava/util/HashMap;

    move-result-object v6

    const-string v7, "f_coll_item"

    invoke-virtual {v6, v7}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x2

    if-eq v6, v2, :cond_17

    if-ne v6, v7, :cond_18

    .line 90
    :cond_17
    iget-object v8, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    if-nez v8, :cond_18

    .line 91
    new-instance v0, Lc/t/m/g/b;

    iget-object v8, p0, Lc/t/m/g/p6;->y:Lc/t/m/g/v5;

    iget-object v8, v8, Lc/t/m/g/v5;->a:Landroid/content/Context;

    invoke-direct {v0, v8}, Lc/t/m/g/b;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    goto :goto_8

    .line 93
    :cond_18
    iput-object v0, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    .line 95
    :goto_8
    iget-object v0, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    if-eqz v0, :cond_1b

    if-eqz v4, :cond_1b

    .line 96
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_19

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v8, "fc,set:"

    invoke-direct {v0, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ",daemon:"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, ",version:"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 97
    invoke-static {}, Lc/t/m/g/b;->b()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 98
    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    :cond_19
    if-eq v6, v7, :cond_1a

    if-ne v6, v2, :cond_1b

    if-nez v3, :cond_1b

    .line 105
    :cond_1a
    iget-object v0, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    invoke-virtual {p0}, Lc/t/m/g/p6;->h()Lc/t/m/g/c;

    move-result-object v3

    invoke-virtual {v0, v3}, Lc/t/m/g/b;->a(Lc/t/m/g/c;)V

    .line 106
    iget-object v0, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    .line 107
    invoke-static {}, Lc/t/m/g/l8;->a()Ljava/util/HashMap;

    move-result-object v3

    const-string v6, "f_coll_up_net"

    invoke-virtual {v3, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v6, "D_UP_NET"

    .line 108
    invoke-virtual {v0, v6, v3}, Lc/t/m/g/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    iget-object v0, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    const-string v3, "D_SDK_VER"

    const-string v6, "7.6.1.3.official_1"

    invoke-virtual {v0, v3, v6}, Lc/t/m/g/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 112
    invoke-static {}, Lc/t/m/g/r0;->b()Lc/t/m/g/r0;

    move-result-object v0

    const-string v3, "start_gps_for_navi"

    invoke-virtual {v0, v3}, Lc/t/m/g/r0;->b(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->setUploadGpsForNavi(Z)V

    .line 113
    iget-object v0, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    invoke-static {}, Lcom/tencent/map/geolocation/TencentLocationManagerOptions;->isUploadGpsForNavi()Z

    move-result v3

    invoke-static {v3}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v3

    const-string v6, "D_UP_GPS_FOR_NAVI"

    invoke-virtual {v0, v6, v3}, Lc/t/m/g/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    iget-object v0, p0, Lc/t/m/g/p6;->U:Lc/t/m/g/b;

    invoke-virtual {v4}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-virtual {v0, v3}, Lc/t/m/g/b;->a(Landroid/os/Looper;)V

    .line 118
    :cond_1b
    invoke-static {}, Lc/t/m/g/p5;->j()Lc/t/m/g/p5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/y1;->e()I

    .line 119
    invoke-static {}, Lc/t/m/g/t5;->j()Lc/t/m/g/t5;

    move-result-object v0

    invoke-virtual {v0}, Lc/t/m/g/y1;->e()I

    .line 121
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-static {}, Lc/t/m/g/g5;->g()Ljava/lang/String;

    move-result-object v0

    const-string v3, "m"

    invoke-static {v3, v0}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 122
    :cond_1c
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1e

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "------ startupProviders end mHandler is null? "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lc/t/m/g/p6;->c:Lc/t/m/g/p6$c;

    if-nez v3, :cond_1d

    goto :goto_9

    :cond_1d
    const/4 v2, 0x0

    :goto_9
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1e
    return-void
.end method

.method public s()Z
    .locals 3

    .line 2
    iget v0, p0, Lc/t/m/g/p6;->G:I

    if-lez v0, :cond_2

    .line 3
    iget-object v0, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    invoke-static {v0}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4
    iget-object v0, p0, Lc/t/m/g/p6;->l:Lc/t/m/g/a7;

    iget-object v1, p0, Lc/t/m/g/p6;->z:Lc/t/m/g/w5;

    invoke-virtual {v1}, Lc/t/m/g/w5;->w()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lc/t/m/g/a7;->b(J)V

    .line 6
    :cond_0
    iget-wide v0, p0, Lc/t/m/g/p6;->E:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v0}, Lc/t/m/g/i8;->b(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7
    iget-object v0, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getInterval()J

    move-result-wide v0

    iput-wide v0, p0, Lc/t/m/g/p6;->E:J

    :cond_1
    const/4 v0, 0x0

    .line 9
    iput v0, p0, Lc/t/m/g/p6;->G:I

    .line 11
    :cond_2
    invoke-static {}, Lc/t/m/g/f8;->e()Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "LOC"

    const-string v1, "stop indoor"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const/4 v0, 0x1

    return v0
.end method

.method public final t()Lc/t/m/g/f7;
    .locals 9

    .line 2
    :try_start_0
    iget v0, p0, Lc/t/m/g/p6;->b:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-static {v0, v1}, Lc/t/m/g/p6;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;Z)Landroid/location/Location;

    move-result-object v0

    :goto_0
    move-object v2, v0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lc/t/m/g/p6;->a(Lcom/tencent/map/geolocation/TencentLocationRequest;Z)Landroid/location/Location;

    move-result-object v0

    goto :goto_0

    :goto_1
    if-eqz v2, :cond_1

    .line 3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {v2}, Landroid/location/Location;->getTime()J

    move-result-wide v3

    sub-long/2addr v0, v3

    const-wide/16 v3, 0x4e20

    cmp-long v5, v0, v3

    if-gez v5, :cond_1

    .line 4
    new-instance v1, Lc/t/m/g/f7;

    invoke-virtual {v2}, Landroid/location/Location;->getTime()J

    move-result-wide v3

    sget-object v8, Lc/t/m/g/f7$a;->a:Lc/t/m/g/f7$a;

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/16 v7, 0x400

    invoke-direct/range {v1 .. v8}, Lc/t/m/g/f7;-><init>(Landroid/location/Location;JIIILc/t/m/g/f7$a;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    nop

    .line 7
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "TxLocationManagerImpl"

    const-string v1, "useGpsCashConstructInfo error"

    invoke-static {v0, v1}, Lc/t/m/g/f8;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public final u()Z
    .locals 3

    .line 2
    iget-object v0, p0, Lc/t/m/g/p6;->J:Lcom/tencent/map/geolocation/TencentLocationRequest;

    invoke-virtual {v0}, Lcom/tencent/map/geolocation/TencentLocationRequest;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const-string v2, "use_network"

    .line 4
    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    :cond_0
    return v1
.end method

.method public final v()Z
    .locals 2

    .line 2
    invoke-static {}, Lc/t/m/g/f8;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "nationcode, lastRegeostatus="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lc/t/m/g/p6;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "TxLocationManagerImpl"

    invoke-static {v1, v0}, Lc/t/m/g/f8;->c(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    :cond_0
    iget v0, p0, Lc/t/m/g/p6;->a:I

    const/16 v1, 0x6e

    if-lt v0, v1, :cond_1

    const/16 v1, 0xc7

    if-le v0, v1, :cond_2

    :cond_1
    const/16 v1, 0x137

    if-ne v0, v1, :cond_3

    :cond_2
    const/4 v0, 0x0

    return v0

    :cond_3
    const/4 v0, 0x1

    return v0
.end method

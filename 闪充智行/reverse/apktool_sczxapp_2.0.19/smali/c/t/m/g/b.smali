.class public Lc/t/m/g/b;
.super Ljava/lang/Object;
.source "TML"


# static fields
.field public static volatile o:Lc/t/m/g/b;


# instance fields
.field public a:[B

.field public b:Landroid/content/Context;

.field public c:Lc/t/m/g/g;

.field public d:Landroid/os/HandlerThread;

.field public volatile e:Landroid/location/Location;

.field public volatile f:Landroid/location/Location;

.field public volatile g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lc/t/m/g/d;",
            ">;"
        }
    .end annotation
.end field

.field public volatile h:Lc/t/m/g/d;

.field public volatile i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;"
        }
    .end annotation
.end field

.field public j:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/util/Pair<",
            "Ljava/lang/Double;",
            "Ljava/lang/Double;",
            ">;>;"
        }
    .end annotation
.end field

.field public k:J

.field public l:J

.field public m:J

.field public n:J


# direct methods
.method public static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    const-string v0, "/data/"

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x0

    .line 2
    new-array v1, v1, [B

    iput-object v1, p0, Lc/t/m/g/b;->a:[B

    const-wide/32 v1, 0x2bf20

    .line 23
    iput-wide v1, p0, Lc/t/m/g/b;->k:J

    const-wide/16 v1, 0x0

    .line 25
    iput-wide v1, p0, Lc/t/m/g/b;->l:J

    .line 26
    iput-wide v1, p0, Lc/t/m/g/b;->m:J

    .line 27
    iput-wide v1, p0, Lc/t/m/g/b;->n:J

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move-object v2, v1

    goto :goto_0

    .line 61
    :cond_0
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    :goto_0
    iput-object v2, p0, Lc/t/m/g/b;->b:Landroid/content/Context;

    if-eqz v2, :cond_4

    .line 65
    invoke-static {p1}, Lc/t/m/g/x3;->a(Landroid/content/Context;)V

    .line 66
    new-instance p1, Landroid/util/LruCache;

    const/16 v2, 0x64

    invoke-direct {p1, v2}, Landroid/util/LruCache;-><init>(I)V

    iput-object p1, p0, Lc/t/m/g/b;->j:Landroid/util/LruCache;

    const-string p1, ""

    .line 71
    :try_start_0
    sget-boolean v2, Lc/t/m/g/l;->c:Z

    if-nez v2, :cond_1

    sget-boolean v2, Lc/t/m/g/l;->d:Z

    if-nez v2, :cond_1

    .line 76
    iget-object v2, p0, Lc/t/m/g/b;->b:Landroid/content/Context;

    const-string v3, "data"

    invoke-static {v2, v3}, Lc/t/m/g/k4;->b(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    :cond_1
    :try_start_1
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 85
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lc/t/m/g/b;->b:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 86
    :catchall_0
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 90
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lc/t/m/g/b;->b:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    :goto_1
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 94
    :cond_2
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 95
    new-instance v0, Lc/t/m/g/g;

    iget-object v2, p0, Lc/t/m/g/b;->b:Landroid/content/Context;

    invoke-direct {v0, v2, p1}, Lc/t/m/g/g;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    .line 96
    invoke-virtual {p0}, Lc/t/m/g/b;->e()V

    .line 98
    :cond_3
    sput-object p0, Lc/t/m/g/b;->o:Lc/t/m/g/b;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    .line 100
    :catchall_1
    iput-object v1, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    :goto_2
    return-void

    .line 101
    :cond_4
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "context cannot be null!"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static a()Lc/t/m/g/b;
    .locals 1

    .line 1
    sget-object v0, Lc/t/m/g/b;->o:Lc/t/m/g/b;

    return-object v0
.end method

.method public static b()Ljava/lang/String;
    .locals 1

    const-string v0, "1.7.6_220414"

    return-object v0
.end method


# virtual methods
.method public final a(Landroid/location/Location;Landroid/location/Location;)Landroid/location/Location;
    .locals 1

    if-nez p1, :cond_0

    .line 243
    new-instance p1, Landroid/location/Location;

    const-string v0, "gps"

    invoke-direct {p1, v0}, Landroid/location/Location;-><init>(Ljava/lang/String;)V

    :cond_0
    if-eqz p2, :cond_1

    .line 245
    invoke-virtual {p1, p2}, Landroid/location/Location;->set(Landroid/location/Location;)V

    :cond_1
    return-object p1
.end method

.method public a(IJLjava/lang/Object;)V
    .locals 3

    const-string v0, "setExtraData error."

    .line 235
    iget-object v1, p0, Lc/t/m/g/b;->a:[B

    monitor-enter v1

    .line 237
    :try_start_0
    iget-object v2, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    invoke-virtual {v2, p1, p2, p3, p4}, Lc/t/m/g/g;->a(IJLjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p2

    .line 239
    :try_start_1
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p3, :cond_0

    const-string p3, "TxCoreDC"

    .line 240
    :try_start_2
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p3, p1, p2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 242
    :cond_0
    :goto_0
    monitor-exit v1

    return-void

    :catchall_1
    move-exception p1

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1
.end method

.method public a(ILandroid/location/Location;)V
    .locals 5

    .line 24
    iget-object v0, p0, Lc/t/m/g/b;->a:[B

    monitor-enter v0

    .line 25
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/b;->c()Z

    move-result v1

    if-nez v1, :cond_0

    .line 26
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :cond_0
    if-eqz p2, :cond_7

    const-string v1, "gps"

    .line 28
    :try_start_1
    invoke-virtual {p2}, Landroid/location/Location;->getProvider()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 31
    :cond_1
    sget-boolean v1, Lc/t/m/g/l;->k:Z

    if-nez v1, :cond_2

    invoke-virtual {p2}, Landroid/location/Location;->isFromMockProvider()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 33
    monitor-exit v0

    return-void

    :cond_2
    const-string v1, "TxCoreDC"

    const-string v2, "setGpsLocation"

    .line 35
    invoke-static {v1, v2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 37
    iget-object v1, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    if-eqz v1, :cond_3

    .line 38
    invoke-virtual {v1, p1, p2}, Lc/t/m/g/g;->a(ILandroid/location/Location;)V

    .line 42
    :cond_3
    invoke-virtual {p2}, Landroid/location/Location;->getAltitude()D

    move-result-wide v1

    const-wide/16 v3, 0x0

    invoke-static {v1, v2, v3, v4}, Lc/t/m/g/z4;->a(DD)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 43
    invoke-virtual {p2}, Landroid/location/Location;->getSpeed()F

    move-result p1

    float-to-double v1, p1

    invoke-static {v1, v2, v3, v4}, Lc/t/m/g/z4;->a(DD)Z

    move-result p1

    if-nez p1, :cond_6

    .line 44
    :cond_4
    iget-object p1, p0, Lc/t/m/g/b;->e:Landroid/location/Location;

    invoke-virtual {p0, p1, p2}, Lc/t/m/g/b;->a(Landroid/location/Location;Landroid/location/Location;)Landroid/location/Location;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/b;->e:Landroid/location/Location;

    .line 46
    iget-object p1, p0, Lc/t/m/g/b;->f:Landroid/location/Location;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lc/t/m/g/b;->e:Landroid/location/Location;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lc/t/m/g/b;->e:Landroid/location/Location;

    iget-object p2, p0, Lc/t/m/g/b;->f:Landroid/location/Location;

    .line 47
    invoke-virtual {p1, p2}, Landroid/location/Location;->distanceTo(Landroid/location/Location;)F

    move-result p1

    const/high16 p2, 0x42480000    # 50.0f

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_6

    .line 48
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iget-wide v1, p0, Lc/t/m/g/b;->n:J

    sub-long/2addr p1, v1

    const-wide/16 v1, 0x1388

    cmp-long v3, p1, v1

    if-ltz v3, :cond_6

    .line 49
    :cond_5
    invoke-virtual {p0}, Lc/t/m/g/b;->g()V

    .line 52
    :cond_6
    monitor-exit v0

    return-void

    .line 53
    :cond_7
    :goto_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    .line 76
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public a(JIDDD)V
    .locals 12

    .line 77
    iget-object v1, p0, Lc/t/m/g/b;->a:[B

    monitor-enter v1

    .line 78
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/b;->c()Z

    move-result v0

    if-nez v0, :cond_0

    .line 79
    monitor-exit v1

    return-void

    .line 81
    :cond_0
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "TxCoreDC"

    const-string v2, "setNetLoc"

    .line 82
    invoke-static {v0, v2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 83
    :cond_1
    iget-object v2, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    if-eqz v2, :cond_2

    move-wide v3, p1

    move v5, p3

    move-wide/from16 v6, p4

    move-wide/from16 v8, p6

    move-wide/from16 v10, p8

    .line 84
    invoke-virtual/range {v2 .. v11}, Lc/t/m/g/g;->a(JIDDD)V

    .line 85
    :cond_2
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a(Landroid/location/Location;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x0

    .line 23
    invoke-virtual {p0, v0, p1}, Lc/t/m/g/b;->a(ILandroid/location/Location;)V

    return-void
.end method

.method public a(Landroid/os/Looper;)V
    .locals 3

    .line 2
    iget-object v0, p0, Lc/t/m/g/b;->a:[B

    monitor-enter v0

    :try_start_0
    const-string v1, "TxCoreDC"

    const-string v2, "startup"

    .line 3
    invoke-static {v1, v2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    invoke-virtual {p0}, Lc/t/m/g/b;->d()V

    .line 5
    iget-object v1, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    if-eqz v1, :cond_1

    if-nez p1, :cond_0

    const-string p1, "th_loc_extra"

    .line 7
    invoke-static {p1}, Lc/t/m/g/l4;->c(Ljava/lang/String;)Landroid/os/HandlerThread;

    move-result-object p1

    iput-object p1, p0, Lc/t/m/g/b;->d:Landroid/os/HandlerThread;

    .line 8
    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    .line 10
    :cond_0
    iget-object v1, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    invoke-virtual {v1, p1}, Lc/t/m/g/j3;->a(Landroid/os/Looper;)I

    .line 12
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

.method public a(Lc/t/m/g/c;)V
    .locals 4

    const-string v0, "appInfo:"

    .line 13
    iget-object v1, p0, Lc/t/m/g/b;->a:[B

    monitor-enter v1

    .line 14
    :try_start_0
    sput-object p1, Lc/t/m/g/l;->l:Lc/t/m/g/c;

    .line 15
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_0

    const-string v2, "TxCoreDC"

    .line 16
    :try_start_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lc/t/m/g/c;->f()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 17
    invoke-virtual {p1}, Lc/t/m/g/c;->b()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lc/t/m/g/c;->c()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    invoke-virtual {p1}, Lc/t/m/g/c;->d()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lc/t/m/g/c;->e()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 19
    invoke-static {v2, p1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    :cond_0
    monitor-exit v1

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public a(Lc/t/m/g/d;Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/t/m/g/d;",
            "Ljava/util/List<",
            "Lc/t/m/g/d;",
            ">;)V"
        }
    .end annotation

    .line 132
    iget-object v1, p0, Lc/t/m/g/b;->a:[B

    monitor-enter v1

    .line 133
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/b;->c()Z

    move-result v0

    if-nez v0, :cond_0

    .line 134
    monitor-exit v1

    return-void

    .line 137
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 138
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_1
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lc/t/m/g/d;

    .line 139
    iget v3, v2, Lc/t/m/g/d;->f:I

    iget v4, v2, Lc/t/m/g/d;->a:I

    iget v5, v2, Lc/t/m/g/d;->b:I

    iget v6, v2, Lc/t/m/g/d;->c:I

    iget-wide v7, v2, Lc/t/m/g/d;->e:J

    invoke-static/range {v3 .. v8}, Lc/t/m/g/k;->a(IIIIJ)Z

    move-result v3

    if-eqz v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, v2, Lc/t/m/g/d;->c:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v4, v2, Lc/t/m/g/d;->e:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lc/t/m/g/b;->e:Landroid/location/Location;

    .line 140
    invoke-virtual {p0, v3, v4}, Lc/t/m/g/b;->a(Ljava/lang/String;Landroid/location/Location;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 141
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 144
    :cond_2
    iput-object v0, p0, Lc/t/m/g/b;->g:Ljava/util/List;

    .line 145
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lc/t/m/g/b;->l:J

    if-eqz p1, :cond_3

    .line 146
    iget-object p2, p0, Lc/t/m/g/b;->h:Lc/t/m/g/d;

    invoke-virtual {p1, p2}, Lc/t/m/g/d;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    .line 147
    iput-object p1, p0, Lc/t/m/g/b;->h:Lc/t/m/g/d;

    .line 148
    invoke-virtual {p0}, Lc/t/m/g/b;->g()V

    .line 150
    :cond_3
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    const-string v0, "set setting data["

    const-string v1, "setSetting("

    .line 151
    iget-object v2, p0, Lc/t/m/g/b;->a:[B

    monitor-enter v2

    .line 152
    :try_start_0
    iget-object v3, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    if-eqz v3, :cond_11

    invoke-static {p2}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v3, :cond_0

    goto/16 :goto_4

    .line 156
    :cond_0
    :try_start_1
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    const-string v3, "TxCoreDC"

    .line 157
    :try_start_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v1, "D_CH_ID"

    .line 158
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 159
    invoke-static {p2}, Lc/t/m/g/m;->a(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_2
    const-string v1, "D_FC_SRC"

    .line 160
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 161
    invoke-static {p2}, Lc/t/m/g/m;->b(Ljava/lang/String;)V

    goto/16 :goto_3

    :cond_3
    const-string v1, "D_POS_COLL"

    .line 162
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 163
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lc/t/m/g/l;->e:Z

    goto/16 :goto_3

    :cond_4
    const-string v1, "D_WRITE_MAC"

    .line 164
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 165
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lc/t/m/g/l;->f:Z

    goto/16 :goto_3

    :cond_5
    const-string v1, "D_UP_NET"

    .line 166
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v1, :cond_9

    const-string v1, "m"

    .line 168
    :try_start_3
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_6

    .line 169
    sput-boolean v3, Lc/t/m/g/l;->h:Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_3

    :cond_6
    const-string v1, "w"

    .line 170
    :try_start_4
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v4, 0x0

    if-eqz v1, :cond_7

    .line 171
    sput-boolean v4, Lc/t/m/g/l;->h:Z

    .line 172
    sput-boolean v4, Lc/t/m/g/l;->j:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto/16 :goto_3

    :cond_7
    const-string v1, "w_m1"

    .line 173
    :try_start_5
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 174
    sput-boolean v4, Lc/t/m/g/l;->h:Z

    .line 175
    sput-boolean v3, Lc/t/m/g/l;->j:Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_3

    :cond_8
    const-string v1, "allways"

    .line 176
    :try_start_6
    invoke-virtual {p2}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 177
    sput-boolean v3, Lc/t/m/g/l;->i:Z

    goto/16 :goto_3

    :cond_9
    const-string v1, "D_EXTRA_SET_SN"

    .line 179
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 180
    invoke-static {p2}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz v1, :cond_a

    const-string v1, ""

    goto :goto_0

    :cond_a
    move-object v1, p2

    :goto_0
    :try_start_7
    sput-object v1, Lc/t/m/g/o;->a:Ljava/lang/String;

    goto :goto_3

    :cond_b
    const-string v1, "D_SDK_VER"

    .line 181
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 182
    invoke-static {p2}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-eqz v1, :cond_c

    const-string v1, "1.0.0"

    goto :goto_1

    :cond_c
    move-object v1, p2

    :goto_1
    :try_start_8
    sput-object v1, Lc/t/m/g/l;->a:Ljava/lang/String;

    goto :goto_3

    :cond_d
    const-string v1, "D_SETING_OAID"

    .line 183
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 184
    invoke-static {p2}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    if-eqz v1, :cond_e

    const-string v1, ""

    goto :goto_2

    :cond_e
    move-object v1, p2

    :goto_2
    :try_start_9
    sput-object v1, Lc/t/m/g/l;->b:Ljava/lang/String;

    goto :goto_3

    .line 187
    :cond_f
    iget-object v1, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    invoke-virtual {v1, p1, p2}, Lc/t/m/g/g;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v1

    .line 190
    :try_start_a
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    if-eqz v3, :cond_10

    const-string v3, "TxCoreDC"

    .line 191
    :try_start_b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "] error."

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1, v1}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 193
    :cond_10
    :goto_3
    monitor-exit v2

    return-void

    .line 194
    :cond_11
    :goto_4
    monitor-exit v2

    return-void

    :catchall_1
    move-exception p1

    .line 234
    monitor-exit v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    throw p1
.end method

.method public a(Ljava/util/List;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/net/wifi/ScanResult;",
            ">;)V"
        }
    .end annotation

    const-string v0, "setWifiResults, same pre:"

    .line 86
    iget-object v1, p0, Lc/t/m/g/b;->a:[B

    monitor-enter v1

    .line 87
    :try_start_0
    invoke-virtual {p0}, Lc/t/m/g/b;->c()Z

    move-result v2

    if-nez v2, :cond_0

    .line 88
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    return-void

    .line 91
    :cond_0
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 93
    iget-object v4, p0, Lc/t/m/g/b;->i:Ljava/util/List;

    invoke-static {v4, p1}, Lc/t/m/g/p;->a(Ljava/util/List;Ljava/util/List;)Z

    move-result v4

    .line 95
    invoke-static {}, Lc/t/m/g/u4;->a()Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v5, :cond_1

    const-string v5, "TxCoreDC"

    .line 96
    :try_start_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz v4, :cond_2

    .line 98
    iget-wide v5, p0, Lc/t/m/g/b;->m:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    sub-long v5, v2, v5

    const-wide/16 v7, 0x7530

    cmp-long v0, v5, v7

    if-lez v0, :cond_2

    .line 99
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-void

    .line 101
    :cond_2
    :try_start_4
    iget-object v0, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    if-eqz v0, :cond_3

    .line 102
    invoke-virtual {v0, p1}, Lc/t/m/g/g;->a(Ljava/util/List;)V

    .line 105
    :cond_3
    iget-object v0, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lc/t/m/g/b;->e:Landroid/location/Location;

    if-eqz v0, :cond_9

    invoke-static {p1}, Lc/t/m/g/b5;->a(Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_9

    .line 106
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    const/4 v5, 0x1

    if-ne v0, v5, :cond_4

    const-string v0, "123456789abc"

    const/4 v5, 0x0

    .line 107
    :try_start_5
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/wifi/ScanResult;

    iget-object v5, v5, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    if-eqz v0, :cond_5

    .line 108
    :try_start_6
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    return-void

    .line 110
    :cond_4
    :try_start_7
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, v5, :cond_5

    invoke-static {p1}, Lc/t/m/g/p;->a(Ljava/util/List;)Z

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-eqz v0, :cond_5

    .line 111
    :try_start_8
    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    return-void

    .line 113
    :cond_5
    :try_start_9
    sget-boolean v0, Lc/t/m/g/l;->h:Z

    if-eqz v0, :cond_6

    iget-wide v5, p0, Lc/t/m/g/b;->m:J
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    sub-long v5, v2, v5

    const-wide/16 v7, 0x1388

    cmp-long v0, v5, v7

    if-gez v0, :cond_6

    .line 117
    :try_start_a
    monitor-exit v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    return-void

    :cond_6
    if-nez v4, :cond_7

    .line 121
    :try_start_b
    iput-wide v2, p0, Lc/t/m/g/b;->m:J

    .line 122
    iput-object p1, p0, Lc/t/m/g/b;->i:Ljava/util/List;

    .line 124
    :cond_7
    iget-wide v4, p0, Lc/t/m/g/b;->l:J

    sub-long/2addr v2, v4

    iget-wide v4, p0, Lc/t/m/g/b;->k:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_8

    iget-object v0, p0, Lc/t/m/g/b;->g:Ljava/util/List;

    goto :goto_0

    :cond_8
    const/4 v0, 0x0

    .line 126
    :goto_0
    iget-object v2, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    iget-object v3, p0, Lc/t/m/g/b;->e:Landroid/location/Location;

    invoke-virtual {v2, v3, p1, v0}, Lc/t/m/g/g;->a(Landroid/location/Location;Ljava/util/List;Ljava/util/List;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 131
    :catchall_0
    :cond_9
    :try_start_c
    monitor-exit v1

    return-void

    :catchall_1
    move-exception p1

    monitor-exit v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    throw p1
.end method

.method public final a(Ljava/lang/String;Landroid/location/Location;)Z
    .locals 11

    .line 246
    invoke-static {p1}, Lc/t/m/g/b5;->a(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2

    if-eqz p2, :cond_2

    .line 247
    invoke-virtual {p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmpl-double v0, v2, v4

    if-eqz v0, :cond_2

    invoke-virtual {p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    cmpl-double v0, v2, v4

    if-nez v0, :cond_0

    goto :goto_0

    .line 250
    :cond_0
    iget-object v0, p0, Lc/t/m/g/b;->j:Landroid/util/LruCache;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    const/4 v2, 0x1

    if-nez v0, :cond_1

    .line 252
    invoke-virtual {p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-virtual {p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p2

    .line 253
    iget-object v0, p0, Lc/t/m/g/b;->j:Landroid/util/LruCache;

    invoke-virtual {v0, p1, p2}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v2

    .line 256
    :cond_1
    invoke-virtual {p2}, Landroid/location/Location;->getLatitude()D

    move-result-wide v3

    invoke-virtual {p2}, Landroid/location/Location;->getLongitude()D

    move-result-wide v5

    iget-object p1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Double;

    .line 257
    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v7

    iget-object p1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Double;

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v9

    .line 258
    invoke-static/range {v3 .. v10}, Lc/t/m/g/t4;->a(DDDD)D

    move-result-wide p1

    const-wide v3, 0x40b7700000000000L    # 6000.0

    cmpg-double v0, p1, v3

    if-gez v0, :cond_2

    return v2

    :cond_2
    :goto_0
    return v1
.end method

.method public c()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    invoke-virtual {v0}, Lc/t/m/g/k3;->b()Z

    move-result v0

    return v0
.end method

.method public final d()V
    .locals 2

    const/4 v0, 0x0

    .line 1
    iput-object v0, p0, Lc/t/m/g/b;->e:Landroid/location/Location;

    .line 2
    iput-object v0, p0, Lc/t/m/g/b;->f:Landroid/location/Location;

    .line 3
    iput-object v0, p0, Lc/t/m/g/b;->g:Ljava/util/List;

    .line 4
    iput-object v0, p0, Lc/t/m/g/b;->h:Lc/t/m/g/d;

    .line 5
    iput-object v0, p0, Lc/t/m/g/b;->i:Ljava/util/List;

    const-wide/16 v0, 0x0

    .line 7
    iput-wide v0, p0, Lc/t/m/g/b;->l:J

    .line 8
    iput-wide v0, p0, Lc/t/m/g/b;->m:J

    .line 9
    iput-wide v0, p0, Lc/t/m/g/b;->n:J

    .line 11
    iget-object v0, p0, Lc/t/m/g/b;->j:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    return-void
.end method

.method public final e()V
    .locals 3

    .line 1
    invoke-static {}, Lc/t/m/g/l;->a()Ljava/util/HashMap;

    move-result-object v0

    .line 2
    invoke-virtual {v0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 3
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 4
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 5
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0, v2, v1}, Lc/t/m/g/b;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method public f()V
    .locals 4

    .line 1
    iget-object v0, p0, Lc/t/m/g/b;->a:[B

    monitor-enter v0

    .line 2
    :try_start_0
    iget-object v1, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lc/t/m/g/k3;->b()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3
    iget-object v1, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    invoke-virtual {v1}, Lc/t/m/g/k3;->c()V

    .line 5
    :cond_0
    iget-object v1, p0, Lc/t/m/g/b;->d:Landroid/os/HandlerThread;

    if-eqz v1, :cond_1

    const-string v1, "th_loc_extra"

    const-wide/16 v2, 0x12c

    .line 6
    invoke-static {v1, v2, v3}, Lc/t/m/g/l4;->a(Ljava/lang/String;J)V

    const/4 v1, 0x0

    .line 7
    iput-object v1, p0, Lc/t/m/g/b;->d:Landroid/os/HandlerThread;

    .line 9
    :cond_1
    invoke-virtual {p0}, Lc/t/m/g/b;->d()V

    const-string v1, "TxCoreDC"

    const-string v2, "shutdown"

    .line 10
    invoke-static {v1, v2}, Lc/t/m/g/u4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public final g()V
    .locals 7

    .line 1
    iget-object v0, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    iget-object v1, p0, Lc/t/m/g/b;->e:Landroid/location/Location;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    invoke-static {v2}, Lc/t/m/g/b5;->b([Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/t/m/g/b;->g:Ljava/util/List;

    invoke-static {v0}, Lc/t/m/g/b5;->a(Ljava/util/Collection;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 4
    :cond_0
    sget-boolean v0, Lc/t/m/g/l;->h:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/t/m/g/b;->b:Landroid/content/Context;

    invoke-static {v0}, Lc/t/m/g/p;->a(Landroid/content/Context;)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    goto :goto_0

    .line 8
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 10
    iget-wide v2, p0, Lc/t/m/g/b;->l:J

    sub-long v2, v0, v2

    iget-wide v4, p0, Lc/t/m/g/b;->k:J

    cmp-long v6, v2, v4

    if-gez v6, :cond_2

    .line 11
    iput-wide v0, p0, Lc/t/m/g/b;->n:J

    .line 12
    iget-object v0, p0, Lc/t/m/g/b;->f:Landroid/location/Location;

    iget-object v1, p0, Lc/t/m/g/b;->e:Landroid/location/Location;

    invoke-virtual {p0, v0, v1}, Lc/t/m/g/b;->a(Landroid/location/Location;Landroid/location/Location;)Landroid/location/Location;

    move-result-object v0

    iput-object v0, p0, Lc/t/m/g/b;->f:Landroid/location/Location;

    .line 13
    iget-object v0, p0, Lc/t/m/g/b;->c:Lc/t/m/g/g;

    iget-object v1, p0, Lc/t/m/g/b;->e:Landroid/location/Location;

    iget-object v2, p0, Lc/t/m/g/b;->g:Ljava/util/List;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Lc/t/m/g/g;->a(Landroid/location/Location;Ljava/util/List;Ljava/util/List;)V

    :cond_2
    :goto_0
    return-void
.end method
